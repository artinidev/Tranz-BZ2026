# How to Run the App on Emulator

## Prerequisites
- Flutter SDK installed
- Android emulator running OR physical device connected

## Steps

### 1. Check Connected Devices
```bash
flutter devices
```

### 2. Run the App
```bash
cd "/Users/ayoub_designs/Advanced projects /newletter builder/truck-app-flutter"
flutter run
```

### 3. Hot Reload During Development
- Press `r` in the terminal to hot reload
- Press `R` to hot restart
- Press `q` to quit

## Build APK for Testing
```bash
flutter build apk --release
```
APK will be located at: `build/app/outputs/flutter-apk/app-release.apk`

## Troubleshooting

### If flutter command not found:
Add Flutter to your PATH in `~/.zshrc`:
```bash
export PATH="$PATH:/path/to/flutter/bin"
```

Then reload:
```bash
source ~/.zshrc
```

### If no devices found:
- Start Android emulator from Android Studio
- Or connect physical device with USB debugging enabled
