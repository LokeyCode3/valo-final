# MinHook Library for Windows (x64)

Pre-built MinHook library files for the Valorant Stealth Cheat Windows daemon.

## Files

- **MinHook.dll** - Dynamic link library (29KB)
- **MinHook.lib** - Import library for linking (8.6KB)
- **MinHook.h** - Header file for compilation

## Usage

Copy these files to your `win_daemon/` folder:

```cmd
copy windows_minhook\MinHook.dll win_daemon\
copy windows_minhook\MinHook.lib win_daemon\
copy windows_minhook\MinHook.h win_daemon\
```

## Build Info

- **Version**: 1.3.4
- **Architecture**: x64
- **Compiler**: MinGW-w64 (GCC)
- **Source**: https://github.com/TsudaKageyu/minhook

## License

BSD 2-Clause License