# AJC Internship - Cross-Platform Flutter App

A comprehensive cross-platform mobile application built with Flutter for the AJC Internship program. The app supports three distinct portals (Student, Faculty, Admin) with role-based authentication, real-time updates, payment integration, and certificate verification system.

## 🚀 Features

### 🔹 Student Portal
- **Authentication & Profile**: Sign up/login with Firebase Auth, complete profile management
- **Course Enrollment & Payment**: Browse and enroll in courses with integrated Razorpay/Stripe payments
- **Dashboard**: Track enrolled courses, progress indicators, daily tasks & MCQs
- **Learning Resources**: Downloadable notes (PDFs, Docs), recorded video playback, live session links
- **Tasks & MCQs**: Auto-scheduled tasks, submission system, auto-graded quizzes
- **Performance & Leaderboard**: Progress tracking, course-specific leaderboards
- **Certificates**: Auto-generated Gold/Silver/Participation certificates with unique verification
- **Messaging**: In-app real-time chat with faculty
- **Notifications**: Push notifications for deadlines, new tasks, live sessions

### 🔹 Faculty Portal
- **Authentication**: Admin-generated credentials with Firebase Auth
- **Dashboard**: View assigned courses, student statistics, submission tracking
- **Course Management**: Upload materials, recorded lectures, live session links
- **Student Tracking**: Monitor enrolled students, track submissions and results
- **Grading & Feedback**: Review and grade student tasks with comments
- **Messaging**: Faculty inbox for student queries, direct replies
- **Notifications**: Admin announcements, task reminders

### 🔹 Admin Portal
- **Authentication**: Fixed admin credentials (rishikmaduri@gmail.com / Rishik@123)
- **Faculty Management**: Create faculty credentials, assign courses, reset passwords
- **Student Management**: View all students, payment status, progress tracking
- **Course Management**: Create/edit courses, schedule tasks, create MCQs
- **Certificates**: Auto-generate certificates with unique IDs, verification system
- **Notifications**: Send push notifications to all users or specific groups
- **Message Oversight**: Read-only access to all student-faculty conversations

## 🛠 Tech Stack

### Frontend
- **Framework**: Flutter (Dart)
- **State Management**: Riverpod
- **Navigation**: GoRouter
- **UI**: Material Design 3

### Backend
- **Authentication**: Firebase Auth
- **Database**: Cloud Firestore (NoSQL)
- **Storage**: Firebase Storage
- **Functions**: Firebase Cloud Functions
- **Hosting**: Firebase Hosting

### Payment Integration
- **India**: Razorpay Flutter Plugin
- **International**: Stripe Flutter Plugin

### Additional Services
- **Push Notifications**: Firebase Cloud Messaging (FCM)
- **Video Integration**: Zoom SDK / Google Meet links
- **File Storage**: Firebase Storage for PDFs, notes, videos, certificates
- **Local Storage**: Hive for offline data

## 📱 Supported Platforms

- ✅ Android
- ✅ iOS
- ✅ Web (Optional)

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.7.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / Xcode (for mobile development)
- Firebase project setup
- Payment gateway accounts (Razorpay & Stripe)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd ajc_internship_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Firebase Setup**
   - Create a Firebase project
   - Enable Authentication, Firestore, Storage, and Cloud Messaging
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in the appropriate directories

5. **Configure Payment Gateways**
   - Update Razorpay key in `lib/core/constants/app_constants.dart`
   - Update Stripe key in `lib/core/constants/app_constants.dart`

6. **Run the app**
   ```bash
   flutter run
   ```

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/          # App constants and configuration
│   ├── theme/             # App theming and colors
│   ├── router/            # Navigation configuration
│   ├── errors/            # Error handling
│   └── network/           # Network configuration
├── features/
│   ├── auth/              # Authentication feature
│   ├── student/           # Student portal
│   ├── faculty/           # Faculty portal
│   ├── admin/             # Admin portal
│   └── common/            # Shared components
├── models/                # Data models
├── services/              # Business logic and API services
├── shared/                # Shared utilities and widgets
├── utils/                 # Helper functions
└── widgets/               # Reusable UI components
```

## 🔐 Authentication Flow

### Student Registration
1. User selects "Student" role
2. Fills registration form (name, email, phone, password)
3. Account created with Firebase Auth
4. Redirected to Student Dashboard

### Faculty Registration
1. Admin creates faculty account
2. Faculty receives credentials
3. Faculty logs in with provided credentials
4. Redirected to Faculty Dashboard

### Admin Login
1. Use fixed credentials: rishikmaduri@gmail.com / Rishik@123
2. Redirected to Admin Dashboard

## 💳 Payment Integration

### Razorpay (India)
- Integrated for Indian users
- Supports UPI, cards, net banking
- Webhook integration for payment verification

### Stripe (International)
- Integrated for international users
- Supports global payment methods
- Secure payment processing

## 📜 Certificate System

### Certificate Types
- **Gold**: 90%+ completion with excellent performance
- **Silver**: 75-89% completion with good performance
- **Participation**: 60-74% completion

### Verification Process
1. Each certificate has a unique verification code
2. Stored in Firestore with student and course details
3. External verification page for public access
4. QR code generation for easy verification

## 🔔 Notification System

### Push Notifications
- Task reminders and deadlines
- New course announcements
- Live session notifications
- Message notifications
- Certificate generation alerts

### Notification Types
- Task reminders
- Quiz notifications
- Live session alerts
- Admin announcements
- Message notifications

## 🎯 Usage Flow

### Student Journey
1. **Registration** → Create account with student role
2. **Browse Courses** → View available courses
3. **Enroll & Pay** → Select course and complete payment
4. **Learn** → Access course materials, videos, live sessions
5. **Complete Tasks** → Submit assignments and take quizzes
6. **Earn Certificates** → Receive certificates based on performance
7. **Track Progress** → Monitor learning progress and achievements

### Faculty Journey
1. **Login** → Use admin-provided credentials
2. **Manage Courses** → Upload materials and create content
3. **Track Students** → Monitor student progress and submissions
4. **Grade Work** → Review and grade student assignments
5. **Communicate** → Respond to student queries

### Admin Journey
1. **Login** → Use fixed admin credentials
2. **Manage Users** → Create faculty accounts, monitor students
3. **Manage Courses** → Create and configure courses
4. **Oversee Platform** → Monitor overall platform activity
5. **Generate Reports** → View analytics and insights

## 🔧 Configuration

### Environment Variables
Create a `.env` file in the root directory:
```
FIREBASE_PROJECT_ID=your-project-id
RAZORPAY_KEY_ID=your-razorpay-key
STRIPE_PUBLISHABLE_KEY=your-stripe-key
```

### Firebase Rules
Configure Firestore security rules for proper access control:
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Add your security rules here
  }
}
```

## 🚀 Deployment

### Android
1. Generate signed APK/AAB
2. Upload to Google Play Store
3. Configure Firebase for production

### iOS
1. Build for iOS
2. Upload to App Store Connect
3. Configure Firebase for production

### Web
1. Build for web: `flutter build web`
2. Deploy to Firebase Hosting
3. Configure custom domain (optional)

## 🔮 Future Scope

- **AI Integration**: AI-based doubt solver and personalized learning
- **Blockchain**: Blockchain-based certificate verification
- **Analytics**: Advanced analytics dashboard with insights
- **Offline Support**: Enhanced offline functionality
- **Multi-language**: Support for multiple languages
- **Advanced Video**: Integrated video conferencing
- **Gamification**: Points, badges, and achievement system

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support and questions:
- Email: rishikmaduri@gmail.com
- Create an issue in the repository

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Firebase for backend services
- Razorpay and Stripe for payment integration
- All contributors and testers

---

**Built with ❤️ for AJC Internship Program**