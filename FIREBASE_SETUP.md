# Firebase Backend Setup - Trans BZ App

## Overview
The Trans BZ app now has a complete Firebase backend integration with authentication, database, and real-time features.

## Firebase Project Details
- **Project ID**: `trans-bz-app-2025`
- **Project Number**: `75694960474`
- **Android Package**: `com.example.truck_app`
- **App ID**: `1:75694960474:android:b9ed10a2e197a782f1cd63`

## Features Implemented

### 1. Authentication Service (`lib/services/auth_service.dart`)
- **Phone Number Verification**: Firebase Authentication with SMS OTP
- **User Profile Management**: Create and update user profiles in Firestore
- **User Types**: Support for both 'driver' and 'client' user types
- **Sign Out**: Secure logout functionality

### 2. Database Service (`lib/services/database_service.dart`)
Comprehensive Firestore operations for:

#### Offers Management
- Create shipping offers (by clients)
- Get available offers for drivers
- Accept offers (by drivers)
- Update offer status (pending, accepted, in_progress, completed, cancelled)

#### Deliveries Management
- Create delivery from accepted offer
- Update delivery status (navigating_to_pickup, loading, in_transit, delivered)
- Get active deliveries for drivers
- Get delivery history

#### Real-time Location Tracking
- Update driver location in real-time
- Stream driver location for live tracking

#### Driver Verification
- Submit verification documents
- Track verification status

#### Ratings & Reviews
- Add driver ratings
- Calculate and update average ratings
- Track total ratings count

#### Notifications
- Create notifications for users
- Get user notifications stream
- Mark notifications as read

### 3. Location Service (`lib/services/location_service.dart`)
- Check and request location permissions
- Get current GPS location
- Real-time location streaming
- Calculate distance between coordinates
- Estimate travel time

## Firestore Database Structure

```
users/
  {userId}/
    - uid: string
    - phoneNumber: string
    - userType: 'driver' | 'client'
    - isVerified: boolean
    - isActive: boolean
    - averageRating: number (for drivers)
    - totalRatings: number (for drivers)
    - verificationDocuments: map (for drivers)
    - verificationStatus: string
    - createdAt: timestamp
    - updatedAt: timestamp

offers/
  {offerId}/
    - clientId: string
    - driverId: string (when accepted)
    - pickupLocation: string
    - dropoffLocation: string
    - pickupCoordinates: {lat: number, lng: number}
    - dropoffCoordinates: {lat: number, lng: number}
    - truckType: string
    - price: number
    - description: string
    - scheduledTime: timestamp
    - status: 'pending' | 'accepted' | 'in_progress' | 'completed' | 'cancelled'
    - createdAt: timestamp
    - updatedAt: timestamp
    - acceptedAt: timestamp

deliveries/
  {deliveryId}/
    - offerId: string
    - driverId: string
    - clientId: string
    - status: 'navigating_to_pickup' | 'loading' | 'in_transit' | 'delivered'
    - createdAt: timestamp
    - updatedAt: timestamp

driver_locations/
  {driverId}/
    - driverId: string
    - latitude: number
    - longitude: number
    - updatedAt: timestamp

ratings/
  {ratingId}/
    - deliveryId: string
    - driverId: string
    - clientId: string
    - rating: number (1-5)
    - review: string
    - createdAt: timestamp

notifications/
  {notificationId}/
    - userId: string
    - title: string
    - message: string
    - type: string
    - data: map
    - isRead: boolean
    - createdAt: timestamp
```

## Security Rules (To be configured in Firebase Console)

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
      allow update: if request.auth != null && 
        (resource.data.clientId == request.auth.uid || 
         resource.data.driverId == request.auth.uid);
    }
    
    // Deliveries collection
    match /deliveries/{deliveryId} {
      allow read: if request.auth != null && 
        (resource.data.driverId == request.auth.uid || 
         resource.data.clientId == request.auth.uid);
      allow write: if request.auth != null && 
        (resource.data.driverId == request.auth.uid || 
         resource.data.clientId == request.auth.uid);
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
      allow write: if request.auth != null && resource.data.userId == request.auth.uid;
    }
  }
}
```

## Next Steps

### 1. Configure Firebase Console
- Set up Firestore security rules (see above)
- Enable Firebase Storage for document uploads
- Configure Firebase Cloud Messaging for push notifications

### 2. Integrate Services into UI
- Update UserSelectionScreen to save user type to Firestore
- Integrate OffersScreen with DatabaseService
- Add real-time location tracking in ActiveDeliveryScreen
- Implement notifications UI

### 3. Add Storage for Documents
```bash
flutter pub add firebase_storage
```

### 4. Add Push Notifications
```bash
flutter pub add firebase_messaging
```

### 5. Testing
- Test phone authentication flow
- Test offer creation and acceptance
- Test real-time location updates
- Test notifications

## Usage Examples

### Creating an Offer
```dart
final dbService = DatabaseService();
String offerId = await dbService.createOffer(
  clientId: currentUser.uid,
  pickupLocation: "Algiers Port",
  dropoffLocation: "Oran City Center",
  truckType: "Fourgon | 2T",
  price: 15000,
  pickupCoordinates: {'lat': 36.7538, 'lng': 3.0588},
  dropoffCoordinates: {'lat': 35.6969, 'lng': -0.6331},
);
```

### Accepting an Offer
```dart
await dbService.acceptOffer(
  offerId: offerId,
  driverId: currentUser.uid,
);
```

### Updating Location
```dart
final locationService = LocationService();
locationService.getLocationStream().listen((position) {
  dbService.updateDriverLocation(
    driverId: currentUser.uid,
    latitude: position.latitude,
    longitude: position.longitude,
  );
});
```

## Firebase Configuration Files
- `android/app/google-services.json` - Android configuration (✓ Added)
- `android/app/build.gradle.kts` - Google services plugin applied (✓ Added)
- `android/settings.gradle.kts` - Google services plugin configured (✓ Added)
- `lib/main.dart` - Firebase initialized (✓ Added)

## Dependencies Added
- `firebase_core: ^4.2.1`
- `firebase_auth: ^6.4.0`
- `cloud_firestore: ^6.1.1`

All backend infrastructure is now ready for full integration with the UI!
