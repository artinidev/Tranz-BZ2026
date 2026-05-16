# Launch Readiness Checklist

## 🔴 Critical Blockers (Must Do First)

### 1. Backend Integration (Currently Mocked)
The app is currently a "UI Prototype". The services are commented out.
- [ ] **Authentication**: Uncomment `AuthService` and connect `FirebaseAuth`.
    - Fix `PhoneSignupScreen` to use real OTP verification.
    - Implement persistent login state (auto-login on app restart).
- [ ] **Database**: Uncomment `DatabaseService` and connect `FirebaseFirestore`.
    - Create Firestore Security Rules (essential for security).
    - Replace "dummy" data in `ClientSearchingDriversScreen` with real listener to Firestore "requests" collection.
    - Implement `createOffer`, `acceptOffer`, `updateLocation` methods.
- [ ] **Storage**: Implement `FirebaseStorage` for uploading:
    - User Avatars.
    - Truck Photos (Vehicle Details).
    - Verification Documents (ID, License).

### 2. Permissions & Platform Configuration
- [ ] **Android Manifest**: Add permissions for:
    - `ACCESS_FINE_LOCATION` / `ACCESS_COARSE_LOCATION`
    - `CAMERA`
    - `READ_EXTERNAL_STORAGE` / `READ_MEDIA_IMAGES`
    - `INTERNET` (Usually auto-added, but verify).
- [ ] **iOS Info.plist**: Add usage descriptions strings:
    - `NSLocationWhenInUseUsageDescription`
    - `NSCameraUsageDescription`
    - `NSPhotoLibraryUsageDescription`
- [ ] **Firebase Config**:
    - Add `google-services.json` to `android/app/`.
    - Add `GoogleService-Info.plist` to `ios/Runner/`.

### 3. Maps & Location
- [ ] **Tile Provider**: You are using `flutter_map` with OpenStreetMap.
    - **Warning**: The default `openstreetmap.org` tile server is for testing only. You **must** switch to a paid/freemium provider like Mapbox, Stadia Maps, or Thunderforest for a production app, or you will be blocked.
- [ ] **Location Tracking**:
    - Implement background location updates if you need to track drivers when the app is minimized (requiers `flutter_background_geolocation` or similar).

### 4. Branding & Assets
- [ ] **App Launcher Icon**:
    - Add `flutter_launcher_icons` package.
    - Generate icons for Android and iOS.
- [ ] **Splash Screen**:
    - Configure `flutter_native_splash` to match your "Dark/Blue" theme.
- [ ] **App Name**:
    - Update `android:label` and `CFBundleDisplayName`.

## 🟡 Store Requirements (Compliance)

### 1. Legal
- [ ] **Privacy Policy**: Create a hosted URL (GitHub Pages or website).
- [ ] **Terms of Service**: Create a hosted URL.
- [ ] **Account Deletion**: iOS **requires** a button inside the app to delete the user account and data.

### 2. Testing
- [ ] **Release Build**: Run `flutter build apk --release` and `flutter build ipa` to verify no compilation errors in release mode (proguarding issues often appear here).
- [ ] **Walkthrough**: specialized testing of the "Happy Path" (Sign up -> Book -> Deliver -> Pay) with a real device.

## 🟢 Polishing (Recommended)
- [ ] **Empty States**: What happens if "My Deliveries" is empty? (Currently might show blank screen).
- [ ] **Error Handling**: Replace `print('Error')` with user-friendly `Snackbars` or Dialogs.
- [ ] **Connectivity**: Handle "No Internet" state gracefully.
