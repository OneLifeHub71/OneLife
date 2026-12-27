# OneLife Android starter

A Flutter starter for OneLife: a clean, bilingual (English/German) everyday-life organiser.

## Included
- Flutter app shell with Home, Letters, Tasks, Money and Family sections
- English/German interface toggle
- Local task checklist and simple budget demo
- Document workflow placeholder with privacy-first design notes

## Not included yet
- Real document upload, OCR, translation or AI analysis
- Supabase credentials/backend
- Push notifications, billing, authentication or production security rules

Those require backend setup, credentials, testing and privacy review. The document screen is intentionally a non-uploading placeholder.

## Run
1. Install Flutter SDK and Android Studio.
2. From this folder run:
   ```bash
   flutter create --platforms=android .
   flutter pub get
   flutter run
   ```
   If `flutter create` asks to overwrite files, preserve `lib/main.dart` and `pubspec.yaml`.
3. Create an Android emulator or connect an Android device with USB debugging enabled.

## Next implementation milestones
1. Create Supabase project in an EU region and configure authentication.
2. Add private document storage bucket and strict per-user access policies.
3. Implement upload to a private temporary area, server-side processing, then automatic deletion.
4. Add OCR and AI explanation through a server-side function. Never put AI/API secrets in the Android app.
5. Add consent, deletion status, retention limits, audit logging and GDPR documentation.
6. Add reminders, secure family sharing (opt-in), and Google Play Billing only after core testing.

See `docs/SECURITY_AND_BACKEND.md` and `docs/ROADMAP.md`.
