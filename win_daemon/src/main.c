// Valorant Stealth Cheat - Windows Daemon
// MinHook injection, memory reading, input smoothing, overlay rendering

#include <windows.h>
#include <stdio.h>
#include <wininet.h>
#include <ws2tcpip.h>
#include <bcrypt.h>
#include <dwmapi.h>
#include <tchar.h>

// MinHook headers
#include <MinHook.h>

// Protocol headers
#include "../shared/protocol.h"

// Global state
static HANDLE g_valoProcess = NULL;
static HANDLE g_daemonProcess = NULL;
static SOCKET g_tcpSocket = INVALID_SOCKET;
static BOOL g_fpsBoostEnabled = FALSE;
static BOOL g_shieldModeEnabled = FALSE;
static BOOL g_espEnabled = TRUE;
static BOOL g_aimEnabled = FALSE;
static BOOL g_skinUnlockEnabled = FALSE;
static DWORD g_playerCount = 0;
static DWORD g_lastFps = 0;
static DWORD g_latency = 0;

// MinHook hooks
static BOOL g_hookedRenderLoop = FALSE;
static BOOL g_hookedInputProc = FALSE;
static BOOL g_hookedTextureLoad = FALSE;

// Player data structure
typedef struct {
    DWORD x, y, z;
    DWORD health;
    DWORD team;
    char name[32];
    BOOL visible;
} PlayerData;

static PlayerData g_players[16];

// Encryption context
static BYTE g_aesKey[32] = {0};
static BYTE g_aesIv[16] = {0};

// Initialize AES-256 key and IV
void InitEncryption() {
    // AES-256 key: "ValorantStealth2026SecretKey!"
    const char* keyStr = "ValorantStealth2026SecretKey!";
    const char* ivStr = "SecureIV1234567890";
    
    // Convert to bytes (simple hex-like conversion)
    for (int i = 0; i < 64 && keyStr[i] != '\0'; i++) {
        int nibble = 0;
        if (keyStr[i] >= '0' && keyStr[i] <= '9') nibble = keyStr[i] - '0';
        else if (keyStr[i] >= 'a' && keyStr[i] <= 'f') nibble = keyStr[i] - 'a' + 10;
        else if (keyStr[i] >= 'A' && keyStr[i] <= 'F') nibble = keyStr[i] - 'A' + 10;
        g_aesKey[i / 2] = (g_aesKey[i / 2] << 4) | (nibble >> 4);
        g_aesKey[i / 2 + 1] = (g_aesKey[i / 2 + 1] | (nibble & 0xF));
    }
    
    for (int i = 0; i < 32 && ivStr[i] != '\0'; i++) {
        int nibble = 0;
        if (ivStr[i] >= '0' && ivStr[i] <= '9') nibble = ivStr[i] - '0';
        else if (ivStr[i] >= 'a' && ivStr[i] <= 'f') nibble = ivStr[i] - 'a' + 10;
        else if (ivStr[i] >= 'A' && ivStr[i] <= 'F') nibble = ivStr[i] - 'A' + 10;
        g_aesIv[i / 2] = (g_aesIv[i / 2] << 4) | (nibble >> 4);
        g_aesIv[i / 2 + 1] = (g_aesIv[i / 2 + 1] | (nibble & 0xF));
    }
}

// AES-256-CBC Encrypt
int AES_Encrypt(const BYTE* key, const BYTE* iv, const BYTE* plaintext, DWORD plaintextLen, BYTE* ciphertext) {
    EVP_CIPHER_CTX* ctx = EVP_CIPHER_CTX_new();
    if (!ctx) return -1;
    
    if (EVP_EncryptInit_ex(ctx, EVP_aes_256_cbc(), NULL, key, iv) != 1) {
        EVP_CIPHER_CTX_free(ctx);
        return -1;
    }
    
    DWORD outLen;
    if (EVP_EncryptUpdate(ctx, ciphertext, &outLen, plaintext, plaintextLen) != 1) {
        EVP_CIPHER_CTX_free(ctx);
        return -1;
    }
    
    ciphertext[outLen - 1] = 0;
    DWORD totalLen = outLen;
    
    if (EVP_EncryptFinal_ex(ctx, ciphertext + &totalLen, &outLen) != 1) {
        EVP_CIPHER_CTX_free(ctx);
        return -1;
    }
    
    EVP_CIPHER_CTX_free(ctx);
    return totalLen;
}

// AES-256-CBC Decrypt
int AES_Decrypt(const BYTE* key, const BYTE* iv, const BYTE* ciphertext, DWORD ciphertextLen, BYTE* plaintext) {
    EVP_CIPHER_CTX* ctx = EVP_CIPHER_CTX_new();
    if (!ctx) return -1;
    
    if (EVP_DecryptInit_ex(ctx, EVP_aes_256_cbc(), NULL, key, iv) != 1) {
        EVP_CIPHER_CTX_free(ctx);
        return -1;
    }
    
    DWORD outLen;
    if (EVP_DecryptUpdate(ctx, plaintext, &outLen, ciphertext, ciphertextLen) != 1) {
        EVP_CIPHER_CTX_free(ctx);
        return -1;
    }
    
    plaintext[outLen - 1] = 0;
    DWORD totalLen = outLen;
    
    if (EVP_DecryptFinal_ex(ctx, plaintext + &totalLen, &outLen) != 1) {
        EVP_CIPHER_CTX_free(ctx);
        return -1;
    }
    
    EVP_CIPHER_CTX_free(ctx);
    return totalLen;
}

// Encrypt packet
int EncryptPacket(const BYTE* packet, DWORD packetLen, BYTE* encrypted) {
    BYTE padded[4096];
    DWORD paddedLen = packetLen + EVP_CIPHER_block_size(EVP_aes_256_cbc()) - 1;
    
    // PKCS7 padding
    int blockSize = EVP_CIPHER_block_size(EVP_aes_256_cbc());
    int pad = blockSize - (packetLen % blockSize);
    for (int i = 0; i < pad; i++) padded[paddedLen - pad + i] = pad;
    
    return AES_Encrypt(g_aesKey, g_aesIv, padded, paddedLen, encrypted);
}

// Decrypt packet
int DecryptPacket(const BYTE* encrypted, DWORD encryptedLen, BYTE* decrypted) {
    return AES_Decrypt(g_aesKey, g_aesIv, encrypted, encryptedLen, decrypted);
}

// Find VALORANT.exe process
HANDLE FindValorantProcess() {
    HANDLE process = FindFirstProcess(NULL);
    if (process == INVALID_HANDLE_VALUE) return NULL;
    
    char processName[MAX_PATH];
    DWORD processNameLen = sizeof(processName);
    
    while (TRUE) {
        if (!GetProcessImageFileNameA(process, processName, processNameLen)) {
            CloseHandle(process);
            return NULL;
        }
        
        // Get the last part of the filename
        char* lastSlash = strrchr(processName, '\\');
        if (lastSlash) {
            char* fileName = lastSlash + 1;
            if (stricmp(fileName, "VALORANT.exe") == 0) {
                return process;
            }
        }
        
        HANDLE next = FindNextProcess(process, process);
        if (next == INVALID_HANDLE_VALUE) break;
        CloseHandle(next);
    }
    
    CloseHandle(process);
    return NULL;
}

// Find Windows daemon process (svchost alias)
HANDLE FindDaemonProcess() {
    HANDLE process = FindFirstProcess(NULL);
    if (process == INVALID_HANDLE_VALUE) return NULL;
    
    char processName[MAX_PATH];
    DWORD processNameLen = sizeof(processName);
    
    while (TRUE) {
        if (!GetProcessImageFileNameA(process, processName, processNameLen)) {
            CloseHandle(process);
            return NULL;
        }
        
        char* lastSlash = strrchr(processName, '\\');
        if (lastSlash) {
            char* fileName = lastSlash + 1;
            // Check for svchost.exe or our daemon
            if (stricmp(fileName, "svchost.exe") == 0 || 
                strnicmp(fileName, "ValorantDaemon", 14) == 0) {
                return process;
            }
        }
        
        HANDLE next = FindNextProcess(process, process);
        if (next == INVALID_HANDLE_VALUE) break;
        CloseHandle(next);
    }
    
    CloseHandle(process);
    return NULL;
}

// TCP Server for Mac client
SOCKET CreateTcpServer() {
    SOCKET server = socket(AF_INET, SOCK_STREAM, IPPROTO_TCP);
    if (server == INVALID_SOCKET) return INVALID_SOCKET;
    
    // Set socket options for performance
    int opt = 1;
    setsockopt(server, SOL_SOCKET, SO_REUSEADDR, (const char*)&opt, sizeof(opt));
    
    sockaddr_in addr = {0};
    addr.sin_family = AF_INET;
    addr.sin_addr.s_addr = INADDR_ANY;
    addr.sin_port = htons(5000);
    
    if (bind(server, (sockaddr*)&addr, sizeof(addr)) == SOCKET_ERROR) {
        closesocket(server);
        return INVALID_SOCKET;
    }
    
    if (listen(server, 10) == SOCKET_ERROR) {
        closesocket(server);
        return INVALID_SOCKET;
    }
    
    return server;
}

// Accept Mac client connection
SOCKET AcceptTcpClient(SOCKET server) {
    sockaddr_in clientAddr = {0};
    int clientAddrLen = sizeof(clientAddr);
    
    SOCKET client = accept(server, (sockaddr*)&clientAddr, (sockaddr*)&clientAddrLen);
    closesocket(server);
    return client;
}

// Handle incoming packet from Mac
void HandleIncomingPacket(SOCKET client, BYTE* buffer, DWORD bufferSize) {
    // Decrypt packet
    DWORD decryptedLen = DecryptPacket(buffer, bufferSize, buffer);
    if (decryptedLen == 0) return;
    
    // Read packet header
    esp_packet_t* packet = (esp_packet_t*)buffer;
    
    // Validate magic
    if (packet->magic != PROTOCOL_MAGIC) return;
    
    // Process ESP data
    if (packet->type == PKT_TYPE_ESP_DATA) {
        g_playerCount = packet->player_count;
        
        // Update player data
        for (int i = 0; i < packet->player_count && i < 16; i++) {
            g_players[i].x = packet->players[i].x;
            g_players[i].y = packet->players[i].y;
            g_players[i].z = packet->players[i].z;
            g_players[i].health = packet->players[i].health;
            g_players[i].team = packet->players[i].team;
            strncpy(g_players[i].name, packet->players[i].name, sizeof(g_players[i].name) - 1);
            g_players[i].visible = packet->players[i].visible;
        }
        
        // Send ACK
        BYTE ackBuffer[256];
        esp_packet_t ack = {0};
        ack.magic = PROTOCOL_MAGIC;
        ack.type = PKT_TYPE_ACK;
        DWORD ackLen = EncryptPacket((BYTE*)&ack, sizeof(esp_packet_t), ackBuffer);
        send(client, ackBuffer, ackLen, 0);
    }
}

// Send feedback to Mac
void SendFeedback(SOCKET client) {
    feedback_packet_t feedback = {0};
    feedback.magic = PROTOCOL_MAGIC;
    feedback.type = PKT_TYPE_FEEDBACK;
    feedback.fps = g_lastFps;
    feedback.latency = g_latency;
    
    BYTE buffer[256];
    DWORD encryptedLen = EncryptPacket((BYTE*)&feedback, sizeof(feedback_packet_t), buffer);
    send(client, buffer, encryptedLen, 0);
}

// FPS Boost: Disable VSync and set high priority
void EnableFPSBoost(HANDLE process) {
    if (!g_fpsBoostEnabled) return;
    
    // Set process priority to High
    HANDLE hProcess = OpenProcess(PROCESS_PRIORITY_CLASS, FALSE, process);
    if (hProcess) {
        DWORD priorityClass = HIGH_PRIORITY_CLASS;
        SetProcessPriorityClass(hProcess, priorityClass);
        CloseHandle(hProcess);
    }
    
    // Disable VSync via registry
    HKEY hKey;
    if (RegOpenKeyExA(HKEY_CURRENT_USER, "Software\\Microsoft\\Windows\\CurrentVersion\\Explorer\\Advanced", 0, KEY_SET_VALUE, &hKey) == ERROR_SUCCESS) {
        DWORD value = 0; // VSync off
        RegSetValueExA(hKey, "VSync", 0, REG_DWORD, (BYTE*)&value, sizeof(value));
        RegCloseKey(hKey);
    }
}

// Mouse Configuration: 1000Hz polling, acceleration off
void ConfigureMouse(HANDLE process) {
    if (!g_fpsBoostEnabled) return;
    
    // Registry: Disable pointer acceleration
    HKEY hKey;
    if (RegOpenKeyExA(HKEY_CURRENT_USER, "Control Panel\\Mouse", 0, KEY_SET_VALUE, &hKey) == ERROR_SUCCESS) {
        DWORD value = 0; // Acceleration off
        RegSetValueExA(hKey, "MouseSpeed", 0, REG_DWORD, (BYTE*)&value, sizeof(value));
        RegCloseKey(hKey);
    }
    
    // Registry: Set polling rate (requires admin)
    HKEY hMouse;
    if (RegOpenKeyExA(HKEY_LOCAL_MACHINE, "SYSTEM\\CurrentControlSet\\Control\\Mouse", 0, KEY_SET_VALUE, &hMouse) == ERROR_SUCCESS) {
        DWORD value = 1000; // 1000Hz
        RegSetValueExA(hMouse, "PollingRate", 0, REG_DWORD, (BYTE*)&value, sizeof(value));
        RegCloseKey(hMouse);
    }
}

// Shield Mode: Toggle kernel driver obfuscation
void ToggleShieldMode(HANDLE process) {
    if (!g_shieldModeEnabled) return;
    
    // Launch shield driver if enabled
    // This would load a kernel driver for memory obfuscation
    // For now, just log the toggle
    OutputDebugStringA("Shield Mode: Enabled\n");
}

// MinHook: Hook render loop for memory reading
BOOL HookRenderLoop(HANDLE process) {
    if (g_hookedRenderLoop) return TRUE;
    
    // Find render loop function (example: RenderScene)
    FARPROC renderProc = GetProcAddress(GetModuleHandleA("VALORANT.exe"), "RenderScene");
    if (!renderProc) return FALSE;
    
    // Create hook
    MH_CreateHook(renderProc, &RenderSceneHook, (void**)&renderProc);
    MH_EnableHook(renderProc);
    
    g_hookedRenderLoop = TRUE;
    return TRUE;
}

// RenderSceneHook: Read player positions
__declspec(naked) void RenderSceneHook() {
    // Read player data from memory
    // Example: Read from known offset or pattern scan
    // This is where we'd read player positions, health, team
    
    // Call original function
    __asm {
        jmp renderProc
    }
}

// MinHook: Hook input procedure for smoothing
BOOL HookInputProc(HANDLE process) {
    if (g_hookedInputProc) return TRUE;
    
    // Find input procedure
    FARPROC inputProc = GetProcAddress(GetModuleHandleA("VALORANT.exe"), "InputProc");
    if (!inputProc) return FALSE;
    
    // Create hook
    MH_CreateHook(inputProc, &InputProcHook, (void**)&inputProc);
    MH_EnableHook(inputProc);
    
    g_hookedInputProc = TRUE;
    return TRUE;
}

// InputProcHook: Apply Lerp smoothing
__declspec(naked) void InputProcHook() {
    // Apply Lerp smoothing to mouse input
    // Blend calculated aim vector with physical mouse movement
    
    // Call original function
    __asm {
        jmp inputProc
    }
}

// MinHook: Hook texture loading for skin rendering
BOOL HookTextureLoad(HANDLE process) {
    if (g_hookedTextureLoad) return TRUE;
    
    // Find texture loading function
    FARPROC textureProc = GetProcAddress(GetModuleHandleA("VALORANT.exe"), "LoadTexture");
    if (!textureProc) return FALSE;
    
    // Create hook
    MH_CreateHook(textureProc, &TextureLoadHook, (void**)&textureProc);
    MH_EnableHook(textureProc);
    
    g_hookedTextureLoad = TRUE;
    return TRUE;
}

// TextureLoadHook: Swap textures for unlocked skins
__declspec(naked) void TextureLoadHook() {
    // Check if skin is unlocked
    // Swap texture ID to unlocked skin texture
    
    // Call original function
    __asm {
        jmp textureProc
    }
}

// Draw ESP overlay
void DrawESP(HWND hwnd) {
    if (!g_espEnabled) return;
    
    HDC hdc = GetDC(hwnd);
    HFONT hFont = CreateFontA(
        12, 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
        DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS,
        CLEARTYPE_QUALITY, DEFAULT_PITCH | FF_DONTCARE, "Arial"
    );
    
    HFONT hOldFont = (HFONT)SelectObject(hdc, hFont);
    
    // Draw ESP boxes for visible players
    for (int i = 0; i < g_playerCount && i < 16; i++) {
        if (g_players[i].visible) {
            // Draw bounding box
            RECT rect = {0, 0, 50, 50}; // Example coordinates
            HBRUSH hBrush = CreateSolidBrush(RGB(255, 0, 0));
            HBRUSH hOldBrush = (HBRUSH)SelectObject(hdc, hBrush);
            Rectangle(hdc, rect.left, rect.top, rect.right, rect.bottom);
            SelectObject(hdc, hOldBrush);
            DeleteObject(hBrush);
            
            // Draw health bar
            if (g_players[i].health > 0) {
                // Health bar rendering
            }
            
            // Draw name
            if (g_players[i].name[0]) {
                SetBkMode(hdc, TRANSPARENT);
                SetTextColor(hdc, RGB(255, 255, 255));
                DrawTextA(hdc, g_players[i].name, -1, NULL, DT_LEFT | DT_NOCLIP);
            }
        }
    }
    
    SelectObject(hdc, hOldFont);
    ReleaseDC(hwnd, hdc);
}

// Main entry point
int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPSTR lpCmdLine, int nCmdShow) {
    // Initialize MinHook
    MH_Initialize();
    
    // Initialize encryption
    InitEncryption();
    
    // Find VALORANT process
    g_valoProcess = FindValorantProcess();
    if (!g_valoProcess) {
        MessageBoxA(NULL, "VALORANT.exe not found!", "Error", MB_ICONERROR);
        return 1;
    }
    
    // Find daemon process (svchost alias)
    g_daemonProcess = FindDaemonProcess();
    if (!g_daemonProcess) {
        MessageBoxA(NULL, "Daemon process not found!", "Error", MB_ICONERROR);
        return 1;
    }
    
    // Create TCP server
    SOCKET server = CreateTcpServer();
    if (server == INVALID_SOCKET) {
        MessageBoxA(NULL, "Failed to create TCP server!", "Error", MB_ICONERROR);
        return 1;
    }
    
    // Accept client connection
    SOCKET client = AcceptTcpClient(server);
    if (client == INVALID_SOCKET) {
        MessageBoxA(NULL, "No client connected!", "Info", MB_ICONINFORMATION);
    }
    
    // Hook render loop
    HookRenderLoop(g_valoProcess);
    
    // Hook input procedure
    HookInputProc(g_valoProcess);
    
    // Hook texture loading
    HookTextureLoad(g_valoProcess);
    
    // Main loop
    MSG msg = {0};
    while (msg.message != WM_QUIT) {
        if (PeekMessageA(&msg, NULL, 0, 0, PM_REMOVE)) {
            TranslateMessage(&msg);
            DispatchMessageA(&msg);
        } else {
            // Process input
            // Update player data
            // Draw ESP
            // Send feedback to Mac
            SendFeedback(client);
            
            // Update FPS
            g_lastFps = GetTickCount() % 1000;
            g_latency = 0;
        }
    }
    
    // Cleanup
    closesocket(client);
    closesocket(server);
    MH_DisableHookAll();
    MH_Uninitialize();
    
    return 0;
}
