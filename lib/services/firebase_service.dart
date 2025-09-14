import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static FirebaseService? _instance;
  static FirebaseService get instance => _instance ??= FirebaseService._();
  
  FirebaseService._();

  late FirebaseAuth _auth;
  late FirebaseFirestore _firestore;
  late FirebaseStorage _storage;
  late FirebaseMessaging _messaging;

  FirebaseAuth get auth => _auth;
  FirebaseFirestore get firestore => _firestore;
  FirebaseStorage get storage => _storage;
  FirebaseMessaging get messaging => _messaging;

  Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      _auth = FirebaseAuth.instance;
      _firestore = FirebaseFirestore.instance;
      _storage = FirebaseStorage.instance;
      _messaging = FirebaseMessaging.instance;

      // Configure Firestore settings
      _firestore.settings = const Settings(
        persistenceEnabled: true,
        cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
      );

      // Configure Firebase Auth
      await _auth.setSettings(
        appVerificationDisabledForTesting: kDebugMode,
      );

      // Configure Firebase Messaging
      await _messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      if (kDebugMode) {
        print('Firebase initialized successfully');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing Firebase: $e');
      }
      rethrow;
    }
  }

  // Auth methods
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      if (kDebugMode) {
        print('Sign in error: $e');
      }
      rethrow;
    }
  }

  Future<UserCredential> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      if (kDebugMode) {
        print('Create user error: $e');
      }
      rethrow;
    }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } catch (e) {
      if (kDebugMode) {
        print('Sign out error: $e');
      }
      rethrow;
    }
  }

  User? get currentUser => _auth.currentUser;
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Firestore methods
  CollectionReference get users => _firestore.collection('users');
  CollectionReference get courses => _firestore.collection('courses');
  CollectionReference get enrollments => _firestore.collection('enrollments');
  CollectionReference get tasks => _firestore.collection('tasks');
  CollectionReference get submissions => _firestore.collection('submissions');
  CollectionReference get quizzes => _firestore.collection('quizzes');
  CollectionReference get certificates => _firestore.collection('certificates');
  CollectionReference get messages => _firestore.collection('messages');
  CollectionReference get notifications => _firestore.collection('notifications');

  // Storage methods
  Reference get profileImages => _storage.ref().child('profile_images');
  Reference get courseMaterials => _storage.ref().child('course_materials');
  Reference get taskSubmissions => _storage.ref().child('task_submissions');
  Reference get certificatesStorage => _storage.ref().child('certificates');

  // Messaging methods
  Future<String?> getFCMToken() async {
    try {
      return await _messaging.getToken();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting FCM token: $e');
      }
      return null;
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
    } catch (e) {
      if (kDebugMode) {
        print('Error subscribing to topic: $e');
      }
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
    } catch (e) {
      if (kDebugMode) {
        print('Error unsubscribing from topic: $e');
      }
    }
  }

  // Utility methods
  String generateId() {
    return _firestore.collection('temp').doc().id;
  }

  Timestamp get serverTimestamp => Timestamp.now();

  Future<void> runTransaction(Future<void> Function(Transaction transaction) updateFunction) async {
    try {
      await _firestore.runTransaction(updateFunction);
    } catch (e) {
      if (kDebugMode) {
        print('Transaction error: $e');
      }
      rethrow;
    }
  }

  Future<void> batchWrite(List<Future<void> Function(WriteBatch batch)> operations) async {
    try {
      final batch = _firestore.batch();
      for (final operation in operations) {
        await operation(batch);
      }
      await batch.commit();
    } catch (e) {
      if (kDebugMode) {
        print('Batch write error: $e');
      }
      rethrow;
    }
  }
}
