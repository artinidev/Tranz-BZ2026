# 🚚 Truck App - Developer Handoff Guide

## Project Overview
This project is a high-fidelity **Flutter Mobile Application** for a trucking/logistics platform.
The **User Interface (UI)** is 100% complete, including complex animations, custom components, and navigation flows.
The **Backend Logic** is currently **mocked** to allow for UI testing and demonstration without a live database.

**Your Goal:** Connect this application to a real Firebase backend.

## 🛠 Tech Stack
- **Framework:** Flutter (Dart)
- **Maps:** `flutter_map` (OpenStreetMap) - *Note: Consider switching to Mapbox/Google Maps for production.*
- **State Management:** `setState` & `StatefulWidget` (Clean and simple for this scope).
- **Backend (Intended):** Firebase (Auth, Firestore, Storage).

## 🚀 Integration Steps (How to activate the backend)

### 1. Firebase Setup
The project is ready for Firebase but missing the configuration files.
1. Create a new project in the [Firebase Console](https://console.firebase.google.com/).
2. Enable **Authentication** (Phone Number).
3. Enable **Firestore Database**.
4. Enable **Storage**.
5. Download `google-services.json` and place it in `android/app/`.
6. Download `GoogleService-Info.plist` and place it in `ios/Runner/`.

### 2. Services Configuration
The service files contain "Mock" code and "Real" code (commented out).
- **Authentication**: Go to `lib/services/auth_service.dart`.
    - Uncomment the `FirebaseAuth` lines.
    - Remove the temporary "Mock implementation".
- **Database**: Go to `lib/services/database_service.dart`.
    - Uncomment `FirebaseFirestore` lines.
    - Implement the CRUD operations for `createOffer`, `updateDriverLocation`, etc.

### 3. Screen logic updates
Some screens currently bypass logic for demo purposes. You need to hook them up to the services.
- **Sign Up (`phone_signup_screen.dart`)**:
    - Currently calls `Navigator.push` directly.
    - Update to call `AuthService.verifyPhoneNumber(...)`.
- **Driver Map (`client_searching_drivers_screen.dart`)**:
    - Currently uses `Future.delayed` to show fake drivers.
    - Update to listen to a `GeoFlutterFire` stream or Firestore query.

## 📂 Project Structure
- `lib/screens/`: All page layouts.
- `lib/widgets/`: Reusable UI components (Buttons, Inputs, Cards).
- `lib/services/`: The API layer (Auth, DB, Location).
- `lib/theme/`: Colors (`AppTheme`) and Typography.
- `lib/utils/`: Helpers for currency, dates, and dummy data.

## ✅ Completed & Verified Permissions
The following permissions are already configured in `AndroidManifest.xml` and `Info.plist`:
- Camera (for ID scanning/Selfie).
- Location (Fine & Coarse).
- Storage/Media Images.

## ⚠️ Known Todos
- **Maps**: The app uses a free OSM tile server. For a commercial release, replace the `TileLayer` `urlTemplate` in `client_reservation_screen.dart` with a paid provider key.
- **Validation**: Input validation (form fields) is basic. Enhanced server-side validation is recommended.
