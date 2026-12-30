<p align="center">
  <img src="docs/assets/sakinah_logo_512.png" width="160" alt="Sakinah Logo" />
</p>

<h1 align="center">Sakinah — Daily Duas, Quranic Supplications & Tasbeeh</h1>

A calm, handcrafted Flutter app for Muslims to learn, read, and practice daily duas — designed with a warm parchment & forest emerald palette (no generic templates or cluttered cards), offline-first storage, multi-language support, a tactile Tasbeeh counter, and a native Android home screen widget.

## Features

- **Handcrafted Splash Screen** — deep emerald launch theme (`#0E3123`) featuring the gold Sakinah calligraphy logo fading smoothly into Home.
- **14 Dua Sections** — Morning, Evening, Night & Sleep, Quranic (Rabbana) Duas, Eating & Drinking, Study & Writing, Home & Daily Routine, Masjid & Prayer, Travel, Parents & Family, Forgiveness (Sayyidul Istighfar & Yunus AS), Protection & Anxiety, Weather & Nature, and Gratitude & Manners.
- **5 Built-in Languages** — English, Roman Urdu (Hinglish), Urdu (`RTL`), Hindi, and Arabic (`RTL`).
- **Immersive Dua Reader** — adjustable Arabic font size, transliteration & translation toggles, authentic Quran/Hadith references, interactive tap-to-count repetition pill, copy, share, and bookmarks.
- **Search & Favorites** — search across Arabic, transliteration, English, Roman Urdu, Urdu, Hindi, and references.
- **Digital Tasbeeh** — 8 authentic presets, concentric progress ring, haptic feedback, targets (`33`, `99`, `100`, `∞`), cycle counter, daily total, and persistent state.
- **Native Android Home Screen Widget** — Kotlin `AppWidgetProvider` displaying the Dua of the Day, synced directly from Flutter via `MethodChannel`.
- **Two Refined Themes** — Warm Parchment (Light), Emerald Night (Dark), or System.

## Project Structure

```text
lib/
  main.dart                     # App entry, localization, RTL, theme
  models/dua.dart               # Language, category, dua, tasbeeh models
  data/categories_data.dart     # 14 dua sections in 5 languages
  data/duas_data.dart           # Authentic duas with citations
  data/tasbeeh_data.dart        # 8 dhikr presets
  l10n/strings.dart             # UI localization strings (5 languages)
  theme/sakinah_theme.dart      # Parchment & Emerald color palettes + typography
  state/app_state.dart          # SharedPreferences persistence & widget sync
  services/widget_sync_service.dart
  widgets/geometric_motif.dart  # CustomPainter 8-point star & Tasbeeh ring
  screens/
    splash_screen.dart
    main_shell.dart
    home_screen.dart
    library_screen.dart
    category_duas_screen.dart
    dua_detail_screen.dart
    tasbeeh_screen.dart
    settings_screen.dart
android/app/src/main/
  kotlin/com/bootscreen/sakinah/
    MainActivity.kt             # MethodChannel bridge for widget updates
    SakinahWidgetProvider.kt    # Native Android Home Screen Widget
  res/
    layout/sakinah_widget.xml
    drawable/widget_background.xml
    xml/sakinah_widget_info.xml
    values/{strings,colors,styles}.xml
  AndroidManifest.xml
```

## How to Run on Your Mac

1. **Install Flutter & Android Studio** (neither is currently on `PATH`):
   - Download Flutter SDK from https://docs.flutter.dev/get-started/install/macos
   - Install Android Studio from https://developer.android.com/studio and install the **Android SDK** & **Command-line Tools** inside SDK Manager.
   - Verify with:
     ```bash
     flutter doctor
     ```

2. **Bootstrap missing Gradle wrapper & launcher icon assets** (safe — does not overwrite your `lib/` or widget files):
   ```bash
   cd /Users/abdussamad/.gemini/antigravity/scratch/sakinah
   flutter create --platforms=android --org com.bootscreen .
   flutter pub get
   ```

3. **Run on an Android emulator or device**:
   ```bash
   flutter run
   ```

4. **Test the Home Screen Widget**:
   - After launching Sakinah once, go to your Android home screen.
   - Long-press an empty spot → **Widgets** → **Sakinah** → drag onto your screen.
   - You can also trigger a manual refresh inside **Settings → Home Screen Widget → Sync widget now**.

## Publishing to Google Play Store

1. **Generate a release keystore** (keep it safe & backed up — never commit it to Git):
   ```bash
   keytool -genkey -v -keystore ~/sakinah-release.jks -keyalg RSA -keysize 2048 -validity 10000 -alias sakinah
   ```
2. **Create `android/key.properties`** from `android/key.properties.example` with your real passwords and keystore path.
3. **Add a custom 512×512 app icon** (use `flutter_launcher_icons` or Android Studio → Image Asset Studio) and generate adaptive icons.
4. **Build the Play Store App Bundle (`.aab`)**:
   ```bash
   flutter build appbundle --release
   ```
   Output: `build/app/outputs/bundle/release/app-release.aab`
5. **Upload to Google Play Console**:
   - Create an app (`Sakinah`), package ID `com.bootscreen.sakinah`.
   - Complete the Data Safety form (no ads, no tracking, no accounts — data stays locally on device).
   - Add screenshots, feature graphic (1024×500), and a simple privacy policy URL.
   - Upload `app-release.aab` to Internal Testing first, then Production.
