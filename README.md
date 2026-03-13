# SmartPDF - Premium PDF Management App

A production-ready Flutter application for Android built with Clean Architecture, Riverpod, and Material 3.

## Features

- **Home Screen**: View recent PDFs, scan device storage, and monitor usage.
- **Tools**: Merge, Split, Compress PDFs (UI Integrated).
- **PDF Viewer**: Deep integration with Syncfusion PDF Viewer for zooming, searching, and bookmarks.
- **Annotations**: Highlight text, draw freehand, and add notes.
- **File Management**: Rename, delete, and share PDFs directly from the app.
- **Favorites**: Mark important files for quick access.
- **Dark Mode**: Full Material 3 dark/light theme support.

## Architecture

- **Clean Architecture**: Separation of concerns into Data, Domain, and Presentation layers.
- **MVVM Pattern**: ViewModels (Providers) handling business logic.
- **Riverpod**: Robust state management.
- **GoRouter**: Modern declarative navigation.
- **Hive**: Fast local storage for preferences and favorites.

## Getting Started

### Prerequisites

- Flutter SDK (>= 3.0.0)
- Android Studio / VS Code
- Android Device/Emulator (API 24+)

### Installation

1. Clone the repository (or navigate to the project folder).
2. Run `flutter pub get` to install dependencies.
3. Run `flutter pub run build_runner build --delete-conflicting-outputs` to generate code.
4. Connect your Android device.
5. Run `flutter run`.

### Android Permissions

The app requires the following permissions (handled automatically):
- `READ_EXTERNAL_STORAGE`
- `WRITE_EXTERNAL_STORAGE`
- `MANAGE_EXTERNAL_STORAGE` (for comprehensive file scanning)

## Build Instructions (Release)

To build a production APK:
```bash
flutter build apk --release
```

To build an App Bundle for Play Store:
```bash
flutter build appbundle
```

## Credits

- **PDF Engine**: [Syncfusion Flutter PDF Viewer](https://pub.dev/packages/syncfusion_flutter_pdfviewer)
- **Icons**: FontAwesome & Material Symbols
- **Fonts**: Outfit (Google Fonts)
