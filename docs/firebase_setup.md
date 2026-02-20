# Firebase Setup Guide

## 1. Create Firebase Project
- Go to Firebase Console → Create project.
- Enable Authentication (Email/Google/Phone).
- Enable Cloud Firestore in production mode.
- Enable Cloud Messaging (FCM).

## 2. Flutter App Registration
- Register Android app package (e.g., `com.example.mobile_ai_assistant`).
- Download `google-services.json` and place in `flutter_app/android/app/`.
- Add Firebase Gradle plugin entries in Android build files.

## 3. Backend Admin SDK
- Create a service account key from Project Settings → Service Accounts.
- Map credentials to backend `.env`:
  - `FIREBASE_PROJECT_ID`
  - `FIREBASE_CLIENT_EMAIL`
  - `FIREBASE_PRIVATE_KEY` (escaped newlines)

## 4. Firestore Suggested Collections
- `users/{uid}/chats/{threadId}`
- `users/{uid}/notes/{noteId}`
- `users/{uid}/todos/{todoId}`
- `users/{uid}/reminders/{reminderId}`

## 5. Security Rules (Example)
```text
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 6. Push Notifications
- Configure FCM in Flutter with `firebase_messaging`.
- Store per-device FCM tokens under `users/{uid}/devices/{tokenId}`.
- Trigger notifications from backend Cloud Functions or Express worker.
