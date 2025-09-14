import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/user_model.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_theme.dart';
import 'firebase_service.dart';

class AuthService {
  final FirebaseService _firebaseService = FirebaseService.instance;

  // Auth state provider
  static final authStateProvider = StreamProvider<User?>((ref) {
    return FirebaseService.instance.authStateChanges;
  });

  // Current user provider
  static final currentUserProvider = StreamProvider<UserModel?>((ref) {
    final authState = ref.watch(authStateProvider);
    return authState.when(
      data: (user) {
        if (user == null) return Stream.value(null);
        return _getUserStream(user.uid);
      },
      loading: () => Stream.value(null),
      error: (_, __) => Stream.value(null),
    );
  });

  // Get user stream from Firestore
  static Stream<UserModel?> _getUserStream(String userId) {
    return FirebaseService.instance.users.doc(userId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    });
  }

  // Sign in with email and password
  Future<UserModel?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final userCredential = await _firebaseService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        final userDoc = await _firebaseService.users.doc(userCredential.user!.uid).get();
        if (userDoc.exists) {
          return UserModel.fromFirestore(userDoc);
        }
      }
      return null;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Create user with email and password
  Future<UserModel?> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String role,
    String? profileImageUrl,
    Map<String, dynamic>? additionalData,
  }) async {
    try {
      final userCredential = await _firebaseService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        final user = UserModel(
          id: userCredential.user!.uid,
          email: email,
          name: name,
          phone: phone,
          role: role,
          profileImageUrl: profileImageUrl,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          isActive: true,
          additionalData: additionalData,
          enrolledCourses: role == AppConstants.studentRole ? [] : null,
          courseProgress: role == AppConstants.studentRole ? {} : null,
          certificates: role == AppConstants.studentRole ? [] : null,
          assignedCourses: role == AppConstants.facultyRole ? [] : null,
        );

        await _firebaseService.users.doc(user.id).set(user.toFirestore());
        return user;
      }
      return null;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Admin login
  Future<UserModel?> adminLogin({
    required String email,
    required String password,
  }) async {
    try {
      // Check if it's admin credentials
      if (email == AppConstants.adminEmail && password == AppConstants.adminPassword) {
        // Create admin user if doesn't exist
        final adminUser = await _getOrCreateAdminUser();
        return adminUser;
      }

      // Regular login for other users
      return await signInWithEmailAndPassword(email: email, password: password);
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Get or create admin user
  Future<UserModel?> _getOrCreateAdminUser() async {
    try {
      // Try to find existing admin user
      final adminQuery = await _firebaseService.users
          .where('email', isEqualTo: AppConstants.adminEmail)
          .where('role', isEqualTo: AppConstants.adminRole)
          .limit(1)
          .get();

      if (adminQuery.docs.isNotEmpty) {
        return UserModel.fromFirestore(adminQuery.docs.first);
      }

      // Create admin user
      final adminUser = UserModel(
        id: 'admin_${DateTime.now().millisecondsSinceEpoch}',
        email: AppConstants.adminEmail,
        name: 'Admin User',
        phone: '+1234567890',
        role: AppConstants.adminRole,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isActive: true,
      );

      await _firebaseService.users.doc(adminUser.id).set(adminUser.toFirestore());
      return adminUser;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Create faculty user (admin only)
  Future<UserModel?> createFacultyUser({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String department,
    required String qualification,
    List<String>? assignedCourses,
  }) async {
    try {
      final userCredential = await _firebaseService.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (userCredential.user != null) {
        final facultyUser = UserModel(
          id: userCredential.user!.uid,
          email: email,
          name: name,
          phone: phone,
          role: AppConstants.facultyRole,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          isActive: true,
          assignedCourses: assignedCourses ?? [],
          department: department,
          qualification: qualification,
        );

        await _firebaseService.users.doc(facultyUser.id).set(facultyUser.toFirestore());
        return facultyUser;
      }
      return null;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _firebaseService.signOut();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Update user profile
  Future<void> updateUserProfile({
    required String userId,
    String? name,
    String? phone,
    String? profileImageUrl,
    Map<String, dynamic>? additionalData,
  }) async {
    try {
      final updateData = <String, dynamic>{
        'updatedAt': _firebaseService.serverTimestamp,
      };

      if (name != null) updateData['name'] = name;
      if (phone != null) updateData['phone'] = phone;
      if (profileImageUrl != null) updateData['profileImageUrl'] = profileImageUrl;
      if (additionalData != null) updateData['additionalData'] = additionalData;

      await _firebaseService.users.doc(userId).update(updateData);
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Delete user (admin only)
  Future<void> deleteUser(String userId) async {
    try {
      await _firebaseService.users.doc(userId).delete();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Get user by ID
  Future<UserModel?> getUserById(String userId) async {
    try {
      final userDoc = await _firebaseService.users.doc(userId).get();
      if (userDoc.exists) {
        return UserModel.fromFirestore(userDoc);
      }
      return null;
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Get all users (admin only)
  Future<List<UserModel>> getAllUsers() async {
    try {
      final usersSnapshot = await _firebaseService.users.get();
      return usersSnapshot.docs
          .map((doc) => UserModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Get users by role
  Future<List<UserModel>> getUsersByRole(String role) async {
    try {
      final usersSnapshot = await _firebaseService.users
          .where('role', isEqualTo: role)
          .get();
      return usersSnapshot.docs
          .map((doc) => UserModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw _handleAuthError(e);
    }
  }

  // Handle auth errors
  String _handleAuthError(dynamic error) {
    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'user-not-found':
          return 'No user found with this email address.';
        case 'wrong-password':
          return 'Incorrect password.';
        case 'email-already-in-use':
          return 'An account already exists with this email address.';
        case 'weak-password':
          return 'Password is too weak.';
        case 'invalid-email':
          return 'Invalid email address.';
        case 'user-disabled':
          return 'This account has been disabled.';
        case 'too-many-requests':
          return 'Too many attempts. Please try again later.';
        default:
          return 'Authentication failed: ${error.message}';
      }
    }
    return 'An unexpected error occurred. Please try again.';
  }
}
