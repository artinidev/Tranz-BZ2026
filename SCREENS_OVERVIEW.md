# Trans BZ - Complete App Overview

## ✅ All Screens Implemented & Linked

### Authentication Flow
1. **OnboardingScreen** → SignupScreen
2. **SignupScreen** → UserSelectionScreen (via Location Dialog)
3. **UserSelectionScreen** → VerificationScreen
4. **VerificationScreen** → MainScreen

### Main App (Bottom Navigation)
5. **MainScreen** - Container with bottom navigation
   - Tab 1: HomeScreen
   - Tab 2: MyDeliveriesScreen
   - Tab 3: NotificationsScreen

### Home & Offers
6. **HomeScreen** 
   - Links to: ProfileScreen, OffersScreen, OfferDetailScreen
7. **OffersScreen** - Browse available/active/completed offers
   - Links to: OfferDetailScreen
8. **OfferDetailScreen** - View offer details & accept
   - Links to: MyDeliveriesScreen (after accepting)

### Deliveries & Tracking
9. **MyDeliveriesScreen** - View accepted deliveries
   - Links to: DeliveryTrackingScreen
10. **DeliveryTrackingScreen** - Live tracking with map

### Profile & Settings
11. **ProfileScreen** - Main profile hub
    - Links to: PersonalInfoScreen, VehicleDetailsScreen, DocumentsScreen, MyDeliveriesScreen, OnboardingScreen (logout)
12. **PersonalInfoScreen** - Edit user details ✨ NEW
13. **VehicleDetailsScreen** - Edit truck info ✨ NEW
14. **DocumentsScreen** - View document status ✨ NEW

### Notifications
15. **NotificationsScreen** - View all notifications

## 🎯 Complete User Journey

1. **Launch** → Onboarding slides
2. **Sign Up** → Phone + Location + Role selection
3. **Verify** → Upload documents (simulated)
4. **Dashboard** → View offers on map
5. **Browse** → Check available cargo offers
6. **Accept** → Accept an offer
7. **Track** → Monitor delivery progress
8. **Profile** → Manage personal info, vehicle, documents
9. **Logout** → Return to onboarding

## 🚀 Ready to Test!

All screens are fully linked and functional. The app provides a complete end-to-end experience for truck drivers.
