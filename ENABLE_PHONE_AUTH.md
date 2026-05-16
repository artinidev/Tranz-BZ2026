# URGENT: Enable Phone Authentication in Firebase Console

## The "configuration not found" error occurs because Phone Authentication is not enabled in Firebase.

### Steps to Fix:

1. **Go to Firebase Console:**
   - Open: https://console.firebase.google.com
   - Select project: `trans-bz-app-2025`

2. **Enable Phone Authentication:**
   - Click on "Authentication" in the left sidebar
   - Click on "Get Started" (if first time)
   - Go to "Sign-in method" tab
   - Find "Phone" in the list
   - Click on "Phone"
   - Toggle "Enable" to ON
   - Click "Save"

3. **Verify Test Phone Numbers (Optional for Testing):**
   - Still in "Sign-in method" tab
   - Scroll down to "Phone numbers for testing"
   - Click "Add phone number"
   - Add your test number: +213XXXXXXXXX
   - Add a test code: 123456
   - Click "Add"
   
   This allows you to test without using real SMS (saves quota)

4. **Check Firestore Database:**
   - Click on "Firestore Database" in left sidebar
   - If not created, click "Create database"
   - Choose "Start in test mode" (for now)
   - Select location: "eur3 (europe-west)"
   - Click "Enable"

5. **Update Security Rules (Important!):**
   - In Firestore Database, go to "Rules" tab
   - Replace with these rules:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users collection
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    // Offers collection
    match /offers/{offerId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update: if request.auth != null;
    }
    
    // Deliveries collection
    match /deliveries/{deliveryId} {
      allow read: if request.auth != null;
      allow write: if request.auth != null;
    }
    
    // Driver locations
    match /driver_locations/{driverId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == driverId;
    }
    
    // Ratings
    match /ratings/{ratingId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
    }
    
    // Notifications
    match /notifications/{notificationId} {
      allow read: if request.auth != null && resource.data.userId == request.auth.uid;
      allow write: if request.auth != null;
    }
  }
}
```

   - Click "Publish"

## After Enabling Phone Auth:

Rebuild the APK:
```bash
cd "/Users/ayoub_designs/Advanced projects /newletter builder/truck-app-flutter"
flutter build apk --release
```

The new APK will be at:
`build/app/outputs/flutter-apk/app-release.apk`

## Testing:

1. **With Real Phone Number:**
   - Enter your Algerian number: +213XXXXXXXXX
   - You'll receive a real SMS with 6-digit code
   - Enter the code to verify

2. **With Test Phone Number (if configured):**
   - Enter the test number you added
   - Use the test code (e.g., 123456)
   - No SMS will be sent

## Troubleshooting:

If you still get errors:

1. **Check Firebase Console > Authentication:**
   - Make sure "Phone" is enabled (green toggle)

2. **Check Firestore:**
   - Make sure database is created
   - Rules are published

3. **Check SHA Certificates:**
   - In Firebase Console > Project Settings
   - Scroll to "Your apps" > Android app
   - Check if SHA certificates are added
   - We already added them, but verify they're there

4. **Rebuild the app:**
   - Always rebuild after Firebase configuration changes
   - `flutter clean` then `flutter build apk --release`

## Current Status:

✅ google-services.json - Configured
✅ firebase_options.dart - Created
✅ SHA certificates - Added
⚠️ Phone Authentication - NEEDS TO BE ENABLED IN CONSOLE
⚠️ Firestore Database - NEEDS TO BE CREATED

**Complete steps 2 and 4 above, then rebuild the APK!**
