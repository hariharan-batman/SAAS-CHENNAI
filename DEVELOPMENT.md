# SysInd Flutter App - Development Guide

## Quick Start

To run this Flutter app:

1. **Install Flutter**
   - Download Flutter SDK from https://flutter.dev
   - Add Flutter to your PATH
   - Run `flutter doctor` to verify installation

2. **Get Dependencies**
   ```bash
   cd "d:\notes\NEW SYS"
   flutter pub get
   ```

3. **Run the App**
   ```bash
   # For development
   flutter run
   
   # For specific device
   flutter run -d device_id
   
   # List available devices
   flutter devices
   ```

4. **Build the App**
   ```bash
   # Android APK
   flutter build apk
   
   # iOS (requires Mac)
   flutter build ios
   
   # Web
   flutter build web
   ```

## Project Structure

```
lib/
├── main.dart              # App entry point
├── home_page.dart         # Main home screen
├── auth_pages.dart        # Login & signup screens
├── features_page.dart     # Features listing
├── security_page.dart     # Security information
├── help_page.dart         # Help & support
├── about_page.dart        # About app
└── service_detail_page.dart # Service details

test/
└── widget_test.dart       # Unit tests

android/                   # Android configuration
ios/                       # iOS configuration
```

## Features Implemented

### Home Screen
- Hero section with animated shield icon
- Feature highlights with bullet points
- Services grid with 15+ service cards
- Bottom navigation bar
- Search functionality

### Authentication
- Login page with form validation
- Create account page with terms acceptance
- Social login options (Google, Apple)
- Password visibility toggle
- Form validation

### Service Pages
- Dynamic service detail pages
- Feature lists
- How it works section
- Call-to-action buttons

### Navigation Pages
- Features page with cards
- Security page with security features
- Help page with FAQs
- About page with app information

## Design Highlights

- **Color Scheme**: Blue (#0066FF) primary with cyan accents
- **Typography**: SF Pro font family
- **Components**: Material Design widgets
- **Animations**: Smooth transitions and custom painters
- **Responsive**: Adapts to different screen sizes

## Testing

Run tests:
```bash
flutter test
```

## Building for Production

### Android
```bash
flutter build apk --release
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## Customization

To customize the app:

1. **Colors**: Edit color values in theme configuration
2. **Services**: Add/remove services in `_buildServicesGrid()` method
3. **Features**: Modify feature lists in respective pages
4. **Content**: Update text and descriptions throughout

## Troubleshooting

- If you encounter build errors, run `flutter clean` then `flutter pub get`
- For Android issues, check Android Studio and SDK installation
- For iOS issues, ensure Xcode is properly installed (Mac only)
- Run `flutter doctor` to diagnose setup issues

## Support

For issues or questions:
- Check the README.md
- Review Flutter documentation: https://flutter.dev/docs
- Contact support@sysind.com
