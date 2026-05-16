# Driver-Side Flow - Complete Integration

## Overview
This document outlines the complete driver-side user flow from sign-up through verification to the main application screens.

## Flow Diagram

```
Language Selection Screen
    ↓
Onboarding Screen
    ↓
Phone Signup Screen
    ↓
Phone Verification Screen
    ↓
User Selection Screen (Driver/Client/Enterprise)
    ↓
Main Screen (isVerified: false)
    ├── Home Screen (shows "Verify Account" banner)
    ├── Payments Screen (placeholder)
    └── History Screen (placeholder)
```

## Home Screen Actions

### When NOT Verified (isVerified: false)
- **Verify Account Banner**: Taps navigate to → Verification Screen (full flow)
- **Settings Icon**: Opens Settings Screen → Identity Verification → Verification Screen (full flow)

### When Verified (isVerified: true)
- **No Verify Account Banner**: Banner is hidden
- **Settings Icon**: Opens Settings Screen → Identity Verification → Identity Verification Status Screen

## Verification Flow

```
Verification Screen (Step 1 Introduction)
    ↓
Verification Step 1: Identity
    ↓
Verification Step 1: Scan Front
    ↓
Verification Step 1: Scan Back
    ↓
Verification Step 2: Vehicle
    ↓
Verification Step 2: Scan Documents
    ↓
Verification Step 3: Selfie
    ↓
Verification Success Screen
    ↓
Main Screen (isVerified: true) ← Returns here with verified state
```

## Settings Screen Menu Items

1. **Personal Information** → PersonalInfoScreen
2. **Identity Verification** → 
   - If NOT verified: VerificationScreen
   - If verified: IdentityVerificationStatusScreen
3. **Langue** → LanguageSettingsScreen
4. **Phone Number** → PhoneNumberSettingsScreen
5. **Terms and Conditions** → TermsConditionsScreen
6. **Contact Support** → ContactSupportScreen
7. **Déconnexion** → LanguageSelectionScreen (clears navigation stack)

## Key State Management

### isVerified Parameter Flow
- **MainScreen**: Accepts `isVerified` parameter (default: false)
- **HomeScreen**: Receives `isVerified` from MainScreen
- **SettingsScreen**: Receives `isVerified` from HomeScreen

### Navigation with State
- **UserSelectionScreen** → `MainScreen(isVerified: false)`
- **VerificationSuccessScreen** → `MainScreen(isVerified: true)`

## Files Modified

### Core Flow Files
- `lib/screens/language_selection_screen.dart` → Onboarding
- `lib/screens/onboarding_screen.dart` → Phone Signup
- `lib/screens/phone_signup_screen.dart` → Phone Verification
- `lib/screens/phone_verification_screen.dart` → User Selection
- `lib/screens/user_selection_screen.dart` → Main Screen (unverified)

### Main Application Files
- `lib/screens/main_screen.dart` - Updated to accept and pass `isVerified`
- `lib/screens/home_screen.dart` - Shows/hides banner based on `isVerified`
- `lib/screens/settings_screen.dart` - Routes verification based on `isVerified`

### Verification Flow Files
- `lib/screens/verification_screen.dart`
- `lib/screens/verification_step1_identity.dart`
- `lib/screens/verification_step1_scan_front.dart`
- `lib/screens/verification_step1_scan_back.dart`
- `lib/screens/verification_step2_vehicle.dart`
- `lib/screens/verification_step2_scan_documents.dart`
- `lib/screens/verification_step3_selfie.dart`
- `lib/screens/verification_success_screen.dart`

### Settings Sub-Screens
- `lib/screens/personal_info_screen.dart`
- `lib/screens/identity_verification_status_screen.dart`
- `lib/screens/language_settings_screen.dart`
- `lib/screens/phone_number_settings_screen.dart`
- `lib/screens/terms_conditions_screen.dart`
- `lib/screens/contact_support_screen.dart`

### Placeholder Screens
- `lib/screens/payments_screen.dart`
- `lib/screens/history_screen.dart`

## Client-Side (Unchanged)
All client-side screens remain as they were and are not affected by these changes.

## Testing Checklist

### Initial Flow
- [ ] Language selection navigates to onboarding
- [ ] Onboarding navigates to phone signup
- [ ] Phone signup validates 9 digits and navigates to verification
- [ ] Phone verification auto-submits with 4 digits
- [ ] User selection navigates to Main Screen

### Unverified State
- [ ] Home screen shows "Verify Account" banner
- [ ] Banner tap opens verification flow
- [ ] Settings → Identity Verification opens verification flow
- [ ] Bottom navigation works (Paiements, History, Home)

### Verification Flow
- [ ] All 7 verification steps navigate correctly
- [ ] Success screen navigates to Main Screen with verified state

### Verified State
- [ ] Home screen hides "Verify Account" banner
- [ ] Settings → Identity Verification shows status screen
- [ ] All other settings options work correctly

### Settings
- [ ] All menu items navigate to correct screens
- [ ] Logout clears stack and returns to language selection
- [ ] Back navigation works from all sub-screens
