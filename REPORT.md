# Static Reverse-Engineering Report — `Insta_Reg_3.0`

**Target:** `proconference/Insta_Reg_3.0.zip` (distributed from this repository)
**Analysis type:** Static reverse engineering of a Lua/LuaJIT program (the program's `main()` was **never executed**)
**Date:** 2026-12-27

> ⚠️ **Key finding:** although this repository markets the tool as an Instagram account-registration
> utility ("iOS simulation", "fingerprint masking", "Bezier mouse movements", CAPTCHA solving, etc.),
> the shipped artifact contains **no Instagram-related functionality whatsoever**
> (0 matches for `instagram`, `signup`, `ds_user`, `email`, `password`, `captcha`, `proxy` …).
> The deobfuscated source shows the program is a **remote task loader / bot** that connects to a
> command-and-control (C2) server, downloads arbitrary files and executes them — including
> in-memory (reflective) PE execution — and installs persistence via the registry and scheduled tasks.

---

## 1. Artifact overview

| File | Size | SHA-256 |
|---|---|---|
| `proconference/Insta_Reg_3.0.zip` | 489,384 B | `B97FA63315B193569C8B5E1E8CBF9580C50B4667C7A10D035A246CB49A7666C7` |
| `cert.txt` (obfuscated Lua payload) | 198,494 B | `0808903065398679A792D6C5A9091E4AC78E43A6EC643F8BB69385044AC25BAB` |
| `util.exe` (interpreter) | 759,808 B | `E227D47FACF0E2F5B9E5C54A23A86B31272696B64BBBB9932A31FE06973677BD` |
| `cert_deobfuscated.lua` (this analysis, recovered source) | 59,327 B | `218A366D86686385D6F54047CD43B284047F387259322AF9FC7DDD4668A0B299` |

**Execution chain**

```
Application.cmd  →  start util.exe cert.txt
util.exe         →  stock LuaJIT 2.1 (build 1763668258, 32-bit, unmodified CLI)
cert.txt         →  single-line obfuscated Lua source (decoder prefix + program body)
```

## 2. Obfuscation scheme

The payload is split into two parts at byte offset **109,135**:

1. **Decoder prefix** (safe runtime, no `io` / `os` / network):
   - A string table `RR` (~550 entries) that is reversed in place by a swap loop;
     strings are read back through `yR(N) = RR[N + 4037]`.
   - A PRNG/stream-cipher block built on LuaJIT `ffi` + `bit`, exported as
     `XR(key, num)` (decrypts into a cache) and `uR` (metatable with `__index`).
   - Two interchangeable **string-shuffle routines** (variant A and variant B)
     selected at runtime by the *shape* of their argument (last element is a table → B).
2. **Program body**: every string literal is emitted as `uR[XR(<expr>)]` where `<expr>` is
   `"<literal>", <arith>` / `yR(<N>), <arith>` / `<shuffleName>({...}), <arith>`.
   The body also uses junk arithmetic (e.g. `-606003+606004`, `(752782)+854059`) and
   bracket indexing (`ident["key"]`) to further hurt readability.

## 3. Deobfuscation methodology

Fully **static**, with two automated stages plus verification:

1. **`deob.lua`** — runs only the decoder prefix inside a sandboxed environment (no `io`/`os`),
   then walks the program body string-aware and replaces every `uR[XR(<expr>)]` with its
   evaluated plaintext literal. Result: `step1.lua` (45,073 B).
2. **`post.py`** — `ident["key"]` → `ident.key` conversion, constant folding of the junk
   arithmetic (with operator-precedence and token-boundary guards, e.g. `#O%3+1` is correctly
   left unfolded), safe unwrapping of redundant `(N)` parentheses, and a tokenizer-based
   pretty-printer. Built-in assertions enforce token-stream equality and fold idempotency.
3. **Verification**
   - Scope analysis: 102 definitions, 57 shuffle helpers (26 × A / 31 × B), all 289 body
     shuffle call sites resolve to shuffles — zero ambiguous resolutions.
   - The recovered source **compiles cleanly with the original `util.exe` (LuaJIT 2.1)**.

The result is committed next to this report as **`cert_deobfuscated.lua`** (1,329 lines).

## 4. Behavior of the recovered program

### 4.1 Command & control

```lua
local K = {"http://89.169.12.191"}
```

- Pulls work items from `GET /task/<id>` and reports results with
  `POST /task/<id>` body `{"data": "<hex-encoded output>"}`.
- Task payloads arrive encrypted and are decoded at runtime with a per-instance XOR key.

### 4.2 Task execution (dispatched by file extension)

| Extension | Action |
|---|---|
| `.bin` | **In-memory PE/shellcode loader**: architecture detected by scanning for the x64 prologue bytes `48 83 EC`; buffer allocated with `VirtualAlloc` (`MEM_COMMIT|MEM_RESERVE`), copied, made executable with `VirtualProtect(PAGE_EXECUTE_READ)`, then run via `CreateThread` + `WaitForSingleObject` |
| `.exe` | Spawned as a process |
| `.dll` | `LoadLibrary` + call an exported function via `ffi.cast`, **or** `rundll32 "<path>",<func>` |
| `.ps1` | `powershell -WindowStyle Hidden -ExecutionPolicy Bypass -File "<path>"` |
| `.bat` / `.cmd` | `cmd /c "<path>"` |

### 4.3 Persistence & stealth

- **Autorun**: `CurrentVersion\Run` + `Explorer\StartupApproved\Run` registry keys, and
  scheduled tasks via `schtasks /tn … /tr …` or PowerShell `Register-ScheduledTask`.
- **Hidden file**: `SetFileAttributesW(path, 7)` (hidden + system).
- **Relaunch loop**: after each pass the loader sleeps 1 s per configured second and re-enters
  the task loop instead of exiting.
- Optional **social-engineering message box** (`MessageBoxW`, `MB_ICONWARNING|MB_SERVICE_NOTIFICATION`) shown when autorun is disabled.

### 4.4 Host reconnaissance & network

- Username (`GetUserNameW`), Windows version (`VerifyVersionInfoW`), machine GUID
  (`HKLM\Software\Microsoft\Cryptography\MachineGuid`), console hiding
  (`GetConsoleWindow` + `ShowWindow(SW_HIDE)`).
- Geo/IP lookup via `http://ip-api.com/json/`.
- Connectivity check against `https://www.microsoft.com` (via `InternetOpenUrlW`).

### 4.5 Cryptocurrency module

JSON-RPC `eth_call` requests (e.g. ERC-20 balance/allowance-style calls) are issued to public
Polygon endpoints hardcoded in the source:

- `polygon.drpc.org`
- `polygon.publicnode.com`
- `polygon-mainnet.gateway.tatum.io`

### 4.6 String protection

Helper functions XOR-encode strings to hex with the runtime key (used both for the C2 task
payloads and for some local strings); the static analysis resolved all hard-coded literals.

## 5. Indicators of Compromise (IoCs)

**Network**

- `http://89.169.12.191` — C2 (HTTP, task API on `/task/…`)
- `polygon.drpc.org`, `polygon.publicnode.com`, `polygon-mainnet.gateway.tatum.io` — RPC endpoints
- `ip-api.com/json/` — geo lookup

**Host**

- Files dropped under `%TEMP%` (task payloads with attacker-controlled names/extensions)
- Scheduled task created with attacker-controlled name (`schtasks /tn <name> /tr <payload>`)
- Registry values added under `HKCU|HKLM\Software\Microsoft\Windows\CurrentVersion\Run`
  and `...\Explorer\StartupApproved\Run`
- File attribute changes to `7` (hidden + system) on the payload path

**Hashes** — see the table in §1.

## 6. Scope & disclaimer

- Analysis was performed **statically**; the program's `main()` and its C2 communication were
  never executed. Only the decoder prefix (which contains no filesystem/network APIs) was run,
  inside a sandbox, to recover string literals.
- This report and the recovered source are published for **defensive security research and
  transparency to users of this repository**. The recovered program is malware (an arbitrary
  task loader); do not run it.
- If you deployed this tool, treat any machine that ran it as potentially compromised:
  inspect scheduled tasks, `Run` keys, `%TEMP%` files, and outbound connections to the IP above.
