# KaiClaw

KaiClaw is a Flutter mobile control pad for the **Kaiowa** AI assistant. The app sends JSON payloads to an HTTP webhook so you can chat, trigger operator commands, and notify the backend about file picks and recorded audio from your phone.

## What it does

- **Chat**: Send text messages and show user/bot bubbles in a simple conversation UI (responses are parsed from webhook JSON when available).
- **Commands**: From the home screen app bar, send `redeploy` and `restart` commands, or start a new local chat session.
- **File upload**: Pick a file and POST metadata (name, size, type) to the webhook.
- **Audio**: Record microphone audio, then POST metadata (and optional byte payload hooks in the data layer) to the webhook.
- **Chat history**: Save and reload named chat sessions locally in memory via Riverpod (not persisted to disk across app restarts).
- **Settings**: View webhook configuration status and open the configured URL in the system browser when it was supplied at build time.

The repository contains the shared `lib/` Dart code only. **Android and iOS platform folders are not checked in**; generate them before building (see below).

## Stack

- **Flutter** / **Dart** (SDK `>=3.0.0 <4.0.0`)
- **flutter_riverpod** — state management
- **http** — webhook HTTP client
- **file_picker**, **record**, **path_provider**, **permission_handler** — files and microphone
- **url_launcher** — open the webhook URL from settings
- **uuid**, **equatable**, **intl** — IDs, equality, formatting
- Layered layout: domain entities/use cases, data sources/repositories, presentation (screens/providers)

## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) matching `pubspec.yaml`
- A Kaiowa (or compatible) **inbound webhook URL** for your environment

## Setup

1. Clone the repository and open it in your editor.

2. Regenerate platform projects (required — this repo ships without `android/` and `ios/`):

   ```bash
   flutter create .
   ```

   Re-run after upgrading Flutter if platform templates drift.

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Configure the webhook at **build/run time** with a Dart define (do not commit real URLs):

   ```bash
   flutter run --dart-define=KAIOWA_WEBHOOK_URL=https://your-webhook.example/path
   ```

   ```bash
   flutter build apk --dart-define=KAIOWA_WEBHOOK_URL=https://your-webhook.example/path
   ```

   If `KAIOWA_WEBHOOK_URL` is missing or empty, the app still launches; chat, commands, uploads, and recordings fail with a clear error until you rebuild with the define set.

5. Add platform permissions after `flutter create .` (the templates may not include everything this app requests at runtime).

### Android (`android/app/src/main/AndroidManifest.xml`)

| Permission | Why |
|------------|-----|
| `INTERNET` | Webhook HTTP requests |
| `RECORD_AUDIO` | Microphone recording (`record`, `permission_handler`) |
| `READ_EXTERNAL_STORAGE` / `WRITE_EXTERNAL_STORAGE` (`maxSdkVersion="28"` where applicable) | Legacy storage access for file picking on older Android (`permission_handler` requests `storage` on Android in `HomeScreen`) |

On Android 13+, file access may use the system picker without broad storage permissions; tune manifests to match your `file_picker` / target SDK versions.

### iOS (`ios/Runner/Info.plist`)

| Key | Why |
|-----|-----|
| `NSMicrophoneUsageDescription` | Microphone recording |
| `NSPhotoLibraryUsageDescription` (recommended) | If users pick photos/media via the system picker (`file_picker`) |

## Development

```bash
flutter analyze
flutter test
```

## Security note

Webhook URLs are secrets. Pass them only via `--dart-define` or CI secrets, not source control. If a URL was ever committed to git history, rotate it on the server side.