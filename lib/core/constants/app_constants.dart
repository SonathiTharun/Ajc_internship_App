class AppConstants {
  // App Information
  static const String appName = 'AJC Internship';
  static const String appVersion = '1.0.0';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String coursesCollection = 'courses';
  static const String enrollmentsCollection = 'enrollments';
  static const String tasksCollection = 'tasks';
  static const String submissionsCollection = 'submissions';
  static const String quizzesCollection = 'quizzes';
  static const String certificatesCollection = 'certificates';
  static const String messagesCollection = 'messages';
  static const String notificationsCollection = 'notifications';
  
  // User Roles
  static const String studentRole = 'student';
  static const String facultyRole = 'faculty';
  static const String adminRole = 'admin';
  
  // Admin Credentials
  static const String adminEmail = 'rishikmaduri@gmail.com';
  static const String adminPassword = 'Rishik@123';
  
  // Course Types
  static const List<String> courseTypes = [
    'PowerBI',
    'Fullstack',
    'Frontend',
    'Backend',
    'Flutter',
    'Database',
  ];
  
  // Certificate Types
  static const String goldCertificate = 'gold';
  static const String silverCertificate = 'silver';
  static const String participationCertificate = 'participation';
  
  // Payment
  static const String razorpayKeyId = 'rzp_test_'; // Replace with actual key
  static const String stripePublishableKey = 'pk_test_'; // Replace with actual key
  
  // Storage Paths
  static const String profileImagesPath = 'profile_images';
  static const String courseMaterialsPath = 'course_materials';
  static const String taskSubmissionsPath = 'task_submissions';
  static const String certificatesPath = 'certificates';
  
  // Notification Types
  static const String taskReminder = 'task_reminder';
  static const String newTask = 'new_task';
  static const String quizReminder = 'quiz_reminder';
  static const String liveSession = 'live_session';
  static const String messageReceived = 'message_received';
  static const String certificateGenerated = 'certificate_generated';
  
  // API Endpoints
  static const String baseUrl = 'https://your-api-url.com/api';
  static const String paymentWebhook = '$baseUrl/payment/webhook';
  static const String certificateVerification = '$baseUrl/certificate/verify';
}




