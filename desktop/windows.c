#define UNICODE
#include <windows.h>
#include <shellapi.h>
#include <wchar.h>
#define APP_NAME L"Maidensoul"
#define SITE L"https://kino-access-production.up.railway.app/start"

int WINAPI WinMain(HINSTANCE app,HINSTANCE prev,LPSTR args,int show) {
    const wchar_t *paths[] = {
        L"%ProgramFiles(x86)%\\Microsoft\\Edge\\Application\\msedge.exe",
        L"%ProgramFiles%\\Microsoft\\Edge\\Application\\msedge.exe",
        L"%ProgramFiles%\\Google\\Chrome\\Application\\chrome.exe",
        L"%LOCALAPPDATA%\\Google\\Chrome\\Application\\chrome.exe",
        L"%ProgramFiles%\\BraveSoftware\\Brave-Browser\\Application\\brave.exe"
    };
    for (unsigned i=0; i<sizeof(paths)/sizeof(*paths); i++){
        wchar_t exe[MAX_PATH];
        DWORD n=ExpandEnvironmentStringsW(paths[i],exe,MAX_PATH);
        if (!n || n>MAX_PATH || GetFileAttributesW(exe)==INVALID_FILE_ATTRIBUTES) continue;
        if ((INT_PTR)ShellExecuteW(NULL,L"open",exe,L"--app=" SITE L" --window-size=1280,820",NULL,SW_SHOWNORMAL)>32) return 0;
    }
    if ((INT_PTR)ShellExecuteW(NULL,L"open",SITE,NULL,NULL,SW_SHOWNORMAL)>32) return 0;
    MessageBoxW(NULL,SITE,APP_NAME L": open in your browser",MB_ICONINFORMATION);
    return 1;
}
