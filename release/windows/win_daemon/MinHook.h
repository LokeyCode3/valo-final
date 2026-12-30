// MinHook - Lightweight Hook Library
// Simplified header for Windows daemon

#ifndef MINHOOK_H
#define MINHOOK_H

#include <windows.h>

#ifdef __cplusplus
extern "C" {
#endif

// Initialize MinHook
MH_STATUS WINAPI MH_Initialize(VOID);

// Uninitialize MinHook
MH_STATUS WINAPI MH_Uninitialize(VOID);

// Create hook
MH_STATUS WINAPI MH_CreateHook(
    _In_ LPVOID pTarget,
    _In_ LPVOID pDetour,
    _Out_opt_ LPVOID* ppOriginal
);

// Enable hook
MH_STATUS WINAPI MH_EnableHook(_In_ LPVOID pTarget);

// Disable hook
MH_STATUS WINAPI MH_DisableHook(_In_ LPVOID pTarget);

// Enable all hooks
MH_STATUS WINAPI MH_EnableHookAll(VOID);

// Disable all hooks
MH_STATUS WINAPI MH_DisableHookAll(VOID);

// Unhook (restore original)
MH_STATUS WINAPI MH_Unhook(_In_ LPVOID pTarget);

// Unhook all
MH_STATUS WINAPI MH_UnhookAll(VOID);

// Destroy hook
MH_STATUS WINAPI MH_DestroyHook(_In_ LPVOID pHook);

// Get hook pointer
LPVOID WINAPI MH_GetHookPointer(_In_ LPVOID pHook);

#ifdef __cplusplus
}
#endif

#endif // MINHOOK_H
