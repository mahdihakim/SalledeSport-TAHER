# Platform Configuration Guide

## Overview
GymFit Pro is configured to run on both iOS and Android platforms with proper app naming, permissions, and build settings.

## Android Configuration

### Application Details
- **Package Name**: `com.gymfitpro.salledesport`
- **App Name**: GymFit Pro
- **Minimum SDK**: 21 (Android 5.0 Lollipop)
- **Target SDK**: 34 (Android 14)
- **Compile SDK**: 34
- **Version**: 1.0.0 (Version Code: 1)

### Permissions
The following permissions are configured in `AndroidManifest.xml`:
- `INTERNET` - For API calls and data synchronization
- `ACCESS_NETWORK_STATE` - To check network connectivity

### Build Configuration
- **Location**: `android/app/build.gradle.kts`
- **Java Version**: 11
- **Kotlin Support**: Enabled
- **MultiDex**: Enabled for larger app size support

### Key Files
- `android/app/src/main/AndroidManifest.xml` - App permissions and configuration
- `android/app/build.gradle.kts` - Build settings and dependencies
- `android/app/src/main/kotlin/com/gymfitpro/salledesport/MainActivity.kt` - Main activity

## iOS Configuration

### Application Details
- **Bundle Identifier**: Set in Xcode (recommended: `com.gymfitpro.salledesport`)
- **Display Name**: GymFit Pro
- **Bundle Name**: GymFit Pro

### Privacy Descriptions
The following privacy descriptions are configured in `Info.plist`:
- **Camera Usage**: "We need camera access to take profile pictures and workout photos"
- **Photo Library Usage**: "We need photo library access to select profile pictures and workout images"
- **Photo Library Add Usage**: "We need permission to save workout photos to your library"

### Supported Orientations
- **iPhone**: Portrait, Landscape Left, Landscape Right
- **iPad**: All orientations (Portrait, Portrait Upside Down, Landscape Left, Landscape Right)

### Key Files
- `ios/Runner/Info.plist` - App configuration and privacy descriptions
- `ios/Runner.xcodeproj/` - Xcode project configuration

## Running the App

### Android
```bash
# Check connected devices
flutter devices

# Run on Android device/emulator
flutter run

# Build APK
flutter build apk

# Build App Bundle (for Play Store)
flutter build appbundle
```

### iOS
```bash
# Check connected devices
flutter devices

# Run on iOS device/simulator
flutter run

# Build for iOS
flutter build ios

# Note: iOS requires macOS with Xcode installed
```

## First-Time Setup

### Android
1. Open `android/app/build.gradle.kts` and verify the configuration
2. Ensure Android SDK is installed (SDK 34)
3. Connect a device or start an emulator
4. Run `flutter run`

### iOS
1. Open the iOS project in Xcode: `ios/Runner.xcworkspace`
2. Set the development team in Signing & Capabilities
3. Set the Bundle Identifier (recommended: `com.gymfitpro.salledesport`)
4. Connect an iOS device or start a simulator
5. Run `flutter run`

## Updating Package Names

### Android
Already updated to: `com.gymfitpro.salledesport`

### iOS
To change the bundle identifier:
1. Open `ios/Runner.xcworkspace` in Xcode
2. Select the Runner project
3. Go to Signing & Capabilities
4. Update the Bundle Identifier

## App Icons

### Android
Place app icons in:
- `android/app/src/main/res/mipmap-hdpi/`
- `android/app/src/main/res/mipmap-mdpi/`
- `android/app/src/main/res/mipmap-xhdpi/`
- `android/app/src/main/res/mipmap-xxhdpi/`
- `android/app/src/main/res/mipmap-xxxhdpi/`

### iOS
1. Open `ios/Runner.xcworkspace` in Xcode
2. Navigate to `Runner/Assets.xcassets/AppIcon.appiconset`
3. Drag and drop icon images for each size

### Using flutter_launcher_icons Package
Add to `pubspec.yaml`:
```yaml
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icon/app_icon.png"
```

Then run:
```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

## Testing

### Check for Issues
```bash
# Analyze code
flutter analyze

# Run tests
flutter test

# Check dependencies
flutter doctor
```

## Release Builds

### Android Release
1. Create a keystore (if not exists):
```bash
keytool -genkey -v -keystore ~/gymfitpro-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias gymfitpro
```

2. Create `android/key.properties`:
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=gymfitpro
storeFile=<path-to-keystore>
```

3. Build release APK:
```bash
flutter build apk --release
```

### iOS Release
1. Configure signing in Xcode
2. Archive the app
3. Upload to App Store Connect

## Network Configuration

### Development
The app is configured with `usesCleartextTraffic="true"` for Android to allow HTTP connections during development.

### Production
For production:
1. Remove `android:usesCleartextTraffic="true"` from AndroidManifest.xml
2. Use HTTPS only for all API endpoints
3. Configure network security in `android/app/src/main/res/xml/network_security_config.xml` if needed

## Troubleshooting

### Android Build Issues
- Clean build: `flutter clean && flutter pub get`
- Check Gradle version compatibility
- Verify Android SDK installation: `flutter doctor`

### iOS Build Issues
- Clean build: `flutter clean && flutter pub get`
- Update pods: `cd ios && pod install && cd ..`
- Check Xcode installation: `flutter doctor`
- Ensure development team is set in Xcode

## Next Steps
1. Test the app on both platforms
2. Customize app icons and splash screens
3. Set up signing certificates for release builds
4. Configure backend API endpoints in `lib/core/app_constants.dart`
