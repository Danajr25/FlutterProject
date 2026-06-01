# How GEMPenang Was Built

---

## 1. Technology Used

**Flutter** — the main framework used to build this app.  
Flutter is an open-source UI toolkit by Google that lets you write **one codebase** and run it on Android, iOS, Windows, Web, and more.

The programming language used inside Flutter is **Dart**.

---

## 2. Tools & Software

| Tool | Purpose |
|------|---------|
| **Visual Studio Code (VS Code)** | Code editor — where all the code was written |
| **Flutter SDK** | The Flutter framework itself (installed on the computer) |
| **Android SDK** | Needed to build and export the Android APK |
| **Git** (optional) | Version control |

---

## 3. VS Code Extensions Installed

These extensions were needed inside VS Code:

| Extension | Why |
|-----------|-----|
| **Flutter** (by Dart Code) | Gives Flutter support — run, debug, hot reload |
| **Dart** (by Dart Code) | Dart language support — auto-complete, error highlighting |

To install:
1. Open VS Code
2. Click the Extensions icon on the left sidebar (or press `Ctrl+Shift+X`)
3. Search "Flutter" → Install
4. Search "Dart" → Install (usually auto-installs with Flutter)

---

## 4. How the Project Was Set Up

### Step 1 — Install Flutter SDK
- Download from https://flutter.dev
- Extract and add to system PATH
- Run `flutter doctor` in terminal to verify everything is installed correctly

### Step 2 — Create the Project
```bash
flutter create gem_penang
cd gem_penang
```
This generates the base folder structure automatically.

### Step 3 — Open in VS Code
```bash
code .
```
Or: Open VS Code → File → Open Folder → select the `gem_penang` folder.

---

## 5. Project Folder Structure

```
gem_penang/
├── lib/                    ← All Dart code lives here
│   ├── main.dart           ← App entry point
│   ├── screens/            ← Each page of the app
│   │   ├── splash_screen.dart
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   ├── home_screen.dart
│   │   ├── place_list_screen.dart
│   │   ├── place_detail_screen.dart
│   │   ├── journal_screen.dart
│   │   ├── checklist_screen.dart
│   │   └── profile_screen.dart
│   ├── models/             ← Data structures (Place, JournalEntry, etc.)
│   ├── data/               ← All 79 places data (cuisine, scenic, lifestyle, nature)
│   ├── services/           ← Auth (login/signup) and Database logic
│   └── theme/              ← App colors and fonts
├── assets/                 ← All images
│   ├── bg/                 ← Logo, background, category icons
│   ├── cuisine/            ← 30 cuisine places, each with their own folder
│   ├── scenic/             ← 18 scenic spots
│   ├── lifestyle/          ← 14 lifestyle places
│   └── nature/             ← 17 nature places
├── android/                ← Android-specific settings
├── pubspec.yaml            ← Dependencies (packages) list
└── test/                   ← Automated tests
```

---

## 6. Packages / Dependencies Used

These are declared in `pubspec.yaml` and installed via `flutter pub get`:

| Package | Purpose |
|---------|---------|
| `shared_preferences` | Save login state locally on the device |
| `sqflite` | Local database for journal entries and checklist |
| `path` | File path handling for the database |
| `intl` | Date formatting (e.g. "13 May 2026, 18:09") |
| `image_picker` | Pick photos from gallery for journal entries |
| `url_launcher` | Open WhatsApp link from the Nature Community button |

To install all packages:
```bash
flutter pub get
```

---

## 7. How the Design Was Done

There was **no separate design tool** (like Figma or Adobe XD) used.  
The design was built **directly in Flutter code** based on:
- A design document provided (`design (redo!).docx`)
- Screenshots shared during development showing the desired layout
- Images/assets provided in the Google Drive folder

All UI components — colors, fonts, buttons, cards, layouts — were written as Flutter widgets in Dart code inside VS Code.

---

## 8. How the App Was Run During Development

To test on a **connected Android tablet** via USB:
```bash
flutter run
```

To test on **Windows desktop** (faster for development):
```bash
flutter run -d windows
```

While running, you can use:
- `r` → Hot Reload (apply code changes instantly without restarting)
- `R` → Hot Restart (full restart, needed for bigger changes)
- `q` → Quit

---

## 9. How to Export the APK (for Android)

### Debug APK (for testing):
```bash
flutter build apk --debug
```
Output file: `build\app\outputs\flutter-apk\app-debug.apk`

### Release APK (for final/production):
```bash
flutter build apk --release
```
Output file: `build\app\outputs\flutter-apk\app-release.apk`

Transfer the `.apk` file to the tablet via USB, WhatsApp, or Google Drive, then install it.

> **Note:** To install APKs manually, the tablet must have "Install from unknown sources" enabled in Settings.

---

## 10. Summary of Steps (End to End)

```
1. Install Flutter SDK + VS Code + Flutter/Dart extensions
2. Run: flutter create gem_penang
3. Open folder in VS Code
4. Add packages to pubspec.yaml → run: flutter pub get
5. Write all Dart code in lib/ folder (screens, models, data, services, theme)
6. Add all images to assets/ folder
7. Declare asset folders in pubspec.yaml
8. Run: flutter run (to test live on tablet or Windows)
9. Make UI changes → hot reload with r
10. When ready: flutter build apk --release
11. Transfer APK to tablet and install
```

---

## 11. How GitHub Copilot Helped

All the code in this project was written with the help of **GitHub Copilot** (AI assistant) inside VS Code.  
The process was conversational:
- Requirements and design references were described
- Copilot generated the full Dart code for each screen, model, service, and data file
- Bugs and UI issues were fixed by describing the problem (with screenshots) and Copilot updated the code accordingly

No code was manually copied from external sources — everything was generated and refined through the conversation.
