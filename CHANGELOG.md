# Valorant Stealth Cheat - Changelog

## Version 1.0.0 (Initial Release)

### Features

#### Mac App
- ImGui-based UI with 4 tabs (ESP, Aim, Skins, System)
- ESP wall hack with adjustable opacity
- Aim calculation with headshot % (0-100%)
- Lerp smoothing for humanized aim
- Client-side skin unlocker
- FPS boost toggle
- Mouse configuration (1000Hz polling, acceleration off)
- Shield mode toggle (kernel driver obfuscation)
- AES-256 encrypted TCP client

#### Windows Daemon
- MinHook injection on VALORANT.exe
- Memory reading via dynamic offsets
- Input hooking with Lerp smoothing
- Client-side overlay for ESP rendering
- Texture swapping for skin unlock
- AES-256 encrypted TCP server
- Process aliasing to svchost.exe
- Generic DLL name (System.dll)
- DWM hooks for performance
- Shield kernel driver toggle support

#### Communication
- Encrypted local TCP (AES-256-CBC)
- Handshake protocol
- ESP data packets
- Aim data packets
- Skin unlock packets
- System command packets
- Feedback packets (FPS, latency)

### Stealth Features
- User-mode hooks (Ring 3) by default
- Optional kernel driver (Shield Mode)
- Clean unload on game close
- Dynamic memory offsets
- Client-side overlay injection
- Process masking

### System Optimization
- VSync off
- High process priority
- 1000Hz mouse polling
- Acceleration disabled
- Registry-based configuration

### Configuration
- `config.json` for all settings
- Preset configurations
- Customizable ESP/aim/skin options

### Documentation
- `docs/ARCHITECTURE.md` - Technical architecture
- `docs/USAGE.md` - User guide
- `docs/STEALTH.md` - Stealth protocol

### Build System
- Cross-platform Makefiles
- Mac: Swift/Cocoa
- Windows: C/C++ with MinHook
- Shared protocol and encryption

## Planned Features (v1.1.0+)

- Configurable key bindings
- Custom ESP styles
- Aim prediction
- Recoil control
- Triggerbot
- More skin options
- Performance stats dashboard
- Auto-update system
