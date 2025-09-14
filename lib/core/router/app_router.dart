import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/student/presentation/pages/student_dashboard.dart';
import '../../features/faculty/presentation/pages/faculty_dashboard.dart';
import '../../features/admin/presentation/pages/admin_dashboard.dart';
import '../../features/common/presentation/pages/splash_page.dart';
import '../../features/common/presentation/pages/error_page.dart';
import '../../services/auth_service.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      // Add authentication logic here if needed
      return null;
    },
    routes: [
      // Splash Screen
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),

      // Authentication Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),

      // Student Routes
      GoRoute(
        path: '/student',
        name: 'student',
        builder: (context, state) => const StudentDashboard(),
        routes: [
          GoRoute(
            path: 'courses',
            name: 'student-courses',
            builder: (context, state) => const StudentCoursesPage(),
          ),
          GoRoute(
            path: 'profile',
            name: 'student-profile',
            builder: (context, state) => const StudentProfilePage(),
          ),
          GoRoute(
            path: 'certificates',
            name: 'student-certificates',
            builder: (context, state) => const StudentCertificatesPage(),
          ),
          GoRoute(
            path: 'messages',
            name: 'student-messages',
            builder: (context, state) => const StudentMessagesPage(),
          ),
        ],
      ),

      // Faculty Routes
      GoRoute(
        path: '/faculty',
        name: 'faculty',
        builder: (context, state) => const FacultyDashboard(),
        routes: [
          GoRoute(
            path: 'courses',
            name: 'faculty-courses',
            builder: (context, state) => const FacultyCoursesPage(),
          ),
          GoRoute(
            path: 'students',
            name: 'faculty-students',
            builder: (context, state) => const FacultyStudentsPage(),
          ),
          GoRoute(
            path: 'profile',
            name: 'faculty-profile',
            builder: (context, state) => const FacultyProfilePage(),
          ),
          GoRoute(
            path: 'messages',
            name: 'faculty-messages',
            builder: (context, state) => const FacultyMessagesPage(),
          ),
        ],
      ),

      // Admin Routes
      GoRoute(
        path: '/admin',
        name: 'admin',
        builder: (context, state) => const AdminDashboard(),
        routes: [
          GoRoute(
            path: 'users',
            name: 'admin-users',
            builder: (context, state) => const AdminUsersPage(),
          ),
          GoRoute(
            path: 'courses',
            name: 'admin-courses',
            builder: (context, state) => const AdminCoursesPage(),
          ),
          GoRoute(
            path: 'certificates',
            name: 'admin-certificates',
            builder: (context, state) => const AdminCertificatesPage(),
          ),
          GoRoute(
            path: 'analytics',
            name: 'admin-analytics',
            builder: (context, state) => const AdminAnalyticsPage(),
          ),
        ],
      ),

      // Common Routes
      GoRoute(
        path: '/error',
        name: 'error',
        builder: (context, state) => const ErrorPage(),
      ),
    ],
    errorBuilder: (context, state) => const ErrorPage(),
  );
}

// Placeholder pages - these will be implemented in their respective feature modules
class StudentCoursesPage extends StatelessWidget {
  const StudentCoursesPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Student Courses')));
}

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Student Profile')));
}

class StudentCertificatesPage extends StatelessWidget {
  const StudentCertificatesPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Student Certificates')));
}

class StudentMessagesPage extends StatelessWidget {
  const StudentMessagesPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Student Messages')));
}

class FacultyCoursesPage extends StatelessWidget {
  const FacultyCoursesPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Faculty Courses')));
}

class FacultyStudentsPage extends StatelessWidget {
  const FacultyStudentsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Faculty Students')));
}

class FacultyProfilePage extends StatelessWidget {
  const FacultyProfilePage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Faculty Profile')));
}

class FacultyMessagesPage extends StatelessWidget {
  const FacultyMessagesPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Faculty Messages')));
}

class AdminUsersPage extends StatelessWidget {
  const AdminUsersPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Admin Users')));
}

class AdminCoursesPage extends StatelessWidget {
  const AdminCoursesPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Admin Courses')));
}

class AdminCertificatesPage extends StatelessWidget {
  const AdminCertificatesPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Admin Certificates')));
}

class AdminAnalyticsPage extends StatelessWidget {
  const AdminAnalyticsPage({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Admin Analytics')));
}




