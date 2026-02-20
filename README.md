# Mobile AI Assistant (Flutter + Node.js + OpenAI + Firebase)

Production-focused starter for an Android AI assistant with clean architecture, secure backend, and Firebase-based identity/data.

## Project Structure

```text
.
├── flutter_app/
│   ├── android/app/src/main/AndroidManifest.xml
│   ├── lib/
│   │   ├── core/                    # theme, errors, network, constants
│   │   ├── features/
│   │   │   ├── chat/                # AI assistant chat feature
│   │   │   ├── auth/                # Firebase Auth module (scaffold)
│   │   │   ├── notes/               # notes module (scaffold)
│   │   │   ├── todos/               # todo module (scaffold)
│   │   │   ├── tools/               # smart tools dashboard
│   │   │   ├── settings/            # theme + app settings
│   │   │   └── profile/             # user profile module (scaffold)
│   │   ├── services/                # API/voice/device services
│   │   └── shared/widgets/          # reusable UI widgets
│   ├── pubspec.yaml
│   └── .env.example
├── backend/
│   ├── src/
│   │   ├── config/                  # environment + firebase admin
│   │   ├── controllers/             # request handlers
│   │   ├── middleware/              # rate limit + global errors
│   │   ├── routes/                  # api routes
│   │   └── services/                # openai + business logic
│   ├── package.json
│   └── .env.example
└── docs/
    └── firebase_setup.md
```

## Delivered Features

### 1) AI Chat Assistant
- ChatGPT-style threaded screen
- Markdown rendering in message bubbles
- Offline chat cache using Hive
- Backend OpenAI chat orchestration + Firestore persistence per user
- Extendable endpoint for SSE streaming (`/api/chat/stream`) (recommended next step)

### 2) Smart Phone Utilities (Architecture-ready)
- Voice service abstraction (speech-to-text + text-to-speech)
- Smart tools screen with dedicated feature boundaries for:
  - app launcher
  - reminders
  - notes
  - todo manager
  - file viewer
  - QR scanner

### 3) AI Smart Tools (Module-ready)
Feature folders prepared for:
- image analyzer
- PDF summarizer
- code generator
- homework helper
- resume builder
- daily planner

### 4) Advanced Features
- Dark/light theme support using Riverpod
- Offline message cache with Hive
- Firebase Messaging dependency wired for push notification integration
- Rate limiting + Helmet + CORS + centralized error handling
- Secrets managed via `.env` only (no hardcoded API keys)

## Setup Instructions

### Backend
1. `cd backend`
2. `cp .env.example .env` and fill values.
3. `npm install`
4. `npm run dev`

### Flutter
1. `cd flutter_app`
2. `cp .env.example .env`
3. `flutter pub get`
4. `flutter run`

## Security + Scalability Notes
- Keep OpenAI calls server-side only.
- Add Firebase Auth token verification middleware before `/api` routes.
- Replace simple chat endpoint with streaming + job queues for heavy tasks (PDF parsing, OCR).
- Add Redis for distributed rate-limits and cached context.
- Add Firestore TTL/archival policy for chat cost control.

For Firebase details, see `docs/firebase_setup.md`.
