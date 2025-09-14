# AJC Internship App - Setup Guide

## Prerequisites

1. **Flutter SDK** (3.7.0 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Add Flutter to your PATH

2. **Android Studio** (for Android development)
   - Download from: https://developer.android.com/studio

3. **Xcode** (for iOS development - macOS only)
   - Download from: https://developer.apple.com/xcode/

4. **Firebase Account**
   - Create account at: https://firebase.google.com/

## Setup Instructions

### 1. Clone and Install Dependencies

```bash
# Clone the repository
git clone <your-repo-url>
cd ajc_internship_app

# Install Flutter dependencies
flutter pub get
```

### 2. Firebase Setup

1. **Create Firebase Project**
   - Go to https://console.firebase.google.com/
   - Click "Create a project"
   - Enter project name: "AJC Internship"
   - Enable Google Analytics (optional)

2. **Enable Firebase Services**
   - Authentication: Enable Email/Password
   - Firestore Database: Create database in production mode
   - Storage: Enable Firebase Storage
   - Cloud Messaging: Enable FCM

3. **Add Android App**
   - Click "Add app" → Android
   - Package name: `com.example.ajc_internship_app`
   - Download `google-services.json`
   - Place in `android/app/` directory

4. **Add iOS App**
   - Click "Add app" → iOS
   - Bundle ID: `com.example.ajcInternshipApp`
   - Download `GoogleService-Info.plist`
   - Place in `ios/Runner/` directory

5. **Update Firebase Configuration**
   - Open `lib/firebase_options.dart`
   - Replace placeholder values with your actual Firebase config

### 3. Payment Gateway Setup

1. **Razorpay Setup**
   - Create account at: https://razorpay.com/
   - Get API keys from dashboard
   - Update `lib/core/constants/app_constants.dart`:
     ```dart
     static const String razorpayKeyId = 'rzp_test_your_key_here';
     ```

2. **Stripe Setup** (Optional)
   - Create account at: https://stripe.com/
   - Get publishable key from dashboard
   - Update `lib/core/constants/app_constants.dart`:
     ```dart
     static const String stripePublishableKey = 'pk_test_your_key_here';
     ```

### 4. Run the App

```bash
# For Android
flutter run

# For iOS (macOS only)
flutter run -d ios

# For Web
flutter run -d web
```

## Default Credentials

### Admin Login
- Email: `rishikmaduri@gmail.com`
- Password: `Rishik@123`

### Test Student Account
- Create through the registration flow

### Test Faculty Account
- Create through admin panel

## Project Structure

```
lib/
├── core/                 # Core functionality
│   ├── constants/        # App constants
│   ├── theme/           # App theming
│   └── router/          # Navigation
├── features/            # Feature modules
│   ├── auth/            # Authentication
│   ├── student/         # Student portal
│   ├── faculty/         # Faculty portal
│   ├── admin/           # Admin portal
│   └── common/          # Shared features
├── models/              # Data models
├── services/            # Business logic
├── shared/              # Shared utilities
└── widgets/             # Reusable components
```

## Troubleshooting

### Common Issues

1. **Firebase not initialized**
   - Check if `google-services.json` and `GoogleService-Info.plist` are in correct locations
   - Verify Firebase project configuration

2. **Payment not working**
   - Check Razorpay API keys
   - Ensure test mode is enabled for development

3. **Build errors**
   - Run `flutter clean`
   - Run `flutter pub get`
   - Check Flutter and Dart versions

4. **iOS build issues**
   - Open `ios/Runner.xcworkspace` in Xcode
   - Update signing and capabilities

### Getting Help

- Check Flutter documentation: https://flutter.dev/docs
- Firebase documentation: https://firebase.google.com/docs
- Razorpay documentation: https://razorpay.com/docs

## Next Steps

1. Customize the app branding and colors
2. Add your course content and materials
3. Configure push notifications
4. Set up certificate templates
5. Deploy to app stores

---

**Happy Coding! 🚀**
