# Backend API Specification for Truck App

## Overview
This document defines the API endpoints and data structures required for the Truck App backend. The app uses a separate backend for core logic and only relies on Firebase for Push Notifications.

## Base URL
`https://api.example.com/v1` (Placeholder)

## Authentication
All protected endpoints require a Bearer Token in the header:
`Authorization: Bearer <token>`

---

## 1. Authentication Endpoints

### 1.1 Verify Phone Number
**POST** `/auth/verify-phone`
*   **Request:**
    ```json
    {
      "phone": "+213555123456"
    }
    ```
*   **Response:**
    ```json
    {
      "verificationId": "12345",
      "message": "OTP sent successfully"
    }
    ```

### 1.2 Verify OTP & Login
**POST** `/auth/verify-otp`
*   **Request:**
    ```json
    {
      "verificationId": "12345",
      "otp": "123456"
    }
    ```
*   **Response:**
    ```json
    {
      "token": "eyJhbG...",
      "user": {
        "id": "u123",
        "phone": "+213555123456",
        "type": "client", // or "driver"
        "name": "Ahmed Benali"
      }
    }
    ```

---

## 2. User Management

### 2.1 Get User Profile
**GET** `/users/me`
*   **Response:**
    ```json
    {
      "id": "u123",
      "name": "Ahmed Benali",
      "phone": "+213555123456",
      "type": "client",
      "avatarUrl": "https://..."
    }
    ```

### 2.2 Update Profile
**PUT** `/users/me`
*   **Request:**
    ```json
    {
      "name": "New Name",
      "email": "new@example.com"
    }
    ```

---

## 3. Offers & Orders (Client Side)

### 3.1 Create Offer
**POST** `/offers`
*   **Request:**
    ```json
    {
      "pickupLocation": {
        "address": "Algiers Centre",
        "lat": 36.75,
        "lng": 3.05
      },
      "dropoffLocation": {
        "address": "Oran",
        "lat": 35.69,
        "lng": -0.63
      },
      "truckType": "CAMIO",
      "price": 5000.0,
      "description": "Furniture transport",
      "scheduledTime": "2023-12-25T14:00:00Z"
    }
    ```

### 3.2 Get My Offers
**GET** `/offers/my-offers`
*   **Response:** `[List of Offer Objects]`

### 3.3 Get Offer Details
**GET** `/offers/{offerId}`
*   **Description:** Get detailed information about a specific offer, including precise pickup/dropout coordinates and current status.
*   **Response:** `Offer Object`

---

## 4. Driver Operations

### 4.1 Update Use Location (Real-time)
**POST** `/drivers/location`
*   **Request:**
    ```json
    {
      "lat": 36.75,
      "lng": 3.05
    }
    ```
*   **Note:** This endpoint should be called periodically (e.g., every 10-30s) when the driver is online.

### 4.2 Get Available Offers (Nearby)
**GET** `/drivers/offers/nearby?lat=36.75&lng=3.05&radius=50`
*   **Response:** `[List of Offer Objects]`

### 4.3 Accept Offer
**POST** `/offers/{offerId}/accept`
*   **Response:**
    ```json
    {
      "status": "success",
      "deliveryId": "d789"
    }
    ```

### 4.4 History
**GET** `/drivers/history`
*   **Response:** `[List of Completed Offer Objects]`

---

## 5. Order Management

### 5.1 Cancel Offer
**POST** `/offers/{offerId}/cancel`
*   **Request:**
    ```json
    {
      "reason": "Driver took too long"
    }
    ```
*   **Response:** `200 OK`

### 5.2 Complete Delivery
**POST** `/offers/{offerId}/complete`
*   **Response:** `200 OK`

---

## 6. Ratings & Reviews

### 6.1 Rate User
**POST** `/ratings`
*   **Request:**
    ```json
    {
      "targetUserId": "u456",
      "offerId": "o789",
      "stars": 5,
      "comment": "Great driver!"
    }
    ```

---

## 7. File Uploads (Storage)

### 7.1 Upload Image
**POST** `/upload`
*   **Headers:** `Content-Type: multipart/form-data`
*   **Body:** `file` (Binary)
*   **Response:**
    ```json
    {
      "url": "https://storage.example.com/images/doc_123.jpg"
    }
    ```
*   **Usage:** Used for Profile Pictures, Vehicle Photos, and ID Documents.

---

---

## 8. Wallet & Earnings (Pro)

### 8.1 Get Balance
**GET** `/wallet/balance`
*   **Response:**
    ```json
    {
      "balance": 15000.0,
      "pending": 2000.0,
      "currency": "DZD"
    }
    ```

### 8.2 Withdrawal Request
**POST** `/wallet/withdraw`
*   **Request:** `{"amount": 5000}`

---

## 9. System Configuration

### 9.1 Get App Config
**GET** `/config/app`
*   **Response:**
    ```json
    {
      "min_version_android": "1.0.2",
      "maintenance_mode": false,
      "supported_vehicles": ["CAMIO", "FOURGON", "REFRIGERATED"],
      "pricing_rules": {
        "base_fare": 500,
        "per_km": 50
      }
    }
    ```

---

## 10. Support & Tickets

### 10.1 Report Issue
**POST** `/support/tickets`
*   **Request:**
    ```json
    {
      "subject": "Payment Issue",
      "message": "Client refused to pay full amount",
      "related_offer_id": "o789"
    }
    ```

---

## 11. Admin / Internal Tools (Private)

### 11.1 Verify Driver
**POST** `/admin/drivers/{driverId}/verify`
*   **Action:** Marks the driver as "Verified" (Green Checkmark).

### 11.2 Ban User
**POST** `/admin/users/{userId}/ban`
*   **Action:** Revokes access immediately.

---

## 12. Notifications (Firebase Integration)

The backend is responsible for triggering notifications via FCM (Firebase Cloud Messaging).

### 5.1 Register FCM Token
**POST** `/notifications/register-token`
*   **Request:**
    ```json
    {
      "fcmToken": "APA91b..."
    }
    ```

### Events that should trigger notifications:
1.  **Offer Accepted:** When a driver accepts an offer -> Notify Client.
2.  **Driver Arrived:** When driver reaches pickup -> Notify Client.
3.  **New Offer Nearby:** When a client posts an offer -> Notify nearby Drivers.
