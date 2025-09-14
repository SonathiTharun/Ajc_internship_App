import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/constants/app_constants.dart';

class PaymentService {
  final Razorpay _razorpay = Razorpay();
  bool _isRazorpayInitialized = false;

  // Payment providers
  static final paymentServiceProvider = Provider<PaymentService>((ref) {
    return PaymentService();
  });

  // Initialize payment services
  Future<void> initialize() async {
    try {
      // Initialize Razorpay
      _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handleRazorpaySuccess);
      _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handleRazorpayError);
      _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleRazorpayExternalWallet);
      _isRazorpayInitialized = true;

      // Stripe initialization removed for now
    } catch (e) {
      throw Exception('Failed to initialize payment services: $e');
    }
  }

  // Razorpay payment
  Future<void> processRazorpayPayment({
    required String orderId,
    required String courseId,
    required String courseName,
    required double amount,
    required String currency,
    required String studentId,
    required String studentName,
    required String studentEmail,
    required String studentPhone,
    required Function(String paymentId) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      if (!_isRazorpayInitialized) {
        throw Exception('Razorpay not initialized');
      }

      final options = {
        'key': AppConstants.razorpayKeyId,
        'amount': (amount * 100).toInt(), // Convert to paise
        'name': AppConstants.appName,
        'description': 'Payment for $courseName',
        'order_id': orderId,
        'prefill': {
          'contact': studentPhone,
          'email': studentEmail,
          'name': studentName,
        },
        'notes': {
          'course_id': courseId,
          'student_id': studentId,
          'course_name': courseName,
        },
        'theme': {
          'color': '#2E7D32',
        },
      };

      _razorpay.open(options);
    } catch (e) {
      onError('Razorpay payment failed: $e');
    }
  }

  // Stripe payment - removed for now

  // Razorpay success handler
  void _handleRazorpaySuccess(PaymentSuccessResponse response) {
    // Handle successful payment
    // This would typically update your backend
    print('Razorpay Payment Success: ${response.paymentId}');
  }

  // Razorpay error handler
  void _handleRazorpayError(PaymentFailureResponse response) {
    // Handle payment error
    print('Razorpay Payment Error: ${response.code} - ${response.message}');
  }

  // Razorpay external wallet handler
  void _handleRazorpayExternalWallet(ExternalWalletResponse response) {
    // Handle external wallet selection
    print('External Wallet Selected: ${response.walletName}');
  }

  // Verify payment
  Future<bool> verifyPayment({
    required String paymentId,
    required String orderId,
    required double amount,
    required String currency,
  }) async {
    try {
      // This would typically call your backend API to verify payment
      // For now, returning true for successful payments
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get payment methods
  List<String> getAvailablePaymentMethods() {
    return ['razorpay'];
  }

  // Check if payment method is available
  bool isPaymentMethodAvailable(String method) {
    switch (method.toLowerCase()) {
      case 'razorpay':
        return _isRazorpayInitialized;
      default:
        return false;
    }
  }

  // Dispose resources
  void dispose() {
    _razorpay.clear();
  }
}
