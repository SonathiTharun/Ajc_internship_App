import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'enrollment_model.g.dart';

@JsonSerializable()
class EnrollmentModel {
  final String id;
  final String studentId;
  final String courseId;
  final String paymentId;
  final double amountPaid;
  final String currency;
  final String paymentStatus; // pending, completed, failed, refunded
  final DateTime enrolledAt;
  final DateTime? completedAt;
  final double progress; // 0.0 to 1.0
  final int completedTasks;
  final int totalTasks;
  final int completedQuizzes;
  final int totalQuizzes;
  final double averageScore;
  final String certificateId;
  final bool isActive;
  final Map<String, dynamic>? metadata;

  const EnrollmentModel({
    required this.id,
    required this.studentId,
    required this.courseId,
    required this.paymentId,
    required this.amountPaid,
    this.currency = 'INR',
    required this.paymentStatus,
    required this.enrolledAt,
    this.completedAt,
    this.progress = 0.0,
    this.completedTasks = 0,
    required this.totalTasks,
    this.completedQuizzes = 0,
    required this.totalQuizzes,
    this.averageScore = 0.0,
    required this.certificateId,
    this.isActive = true,
    this.metadata,
  });

  factory EnrollmentModel.fromJson(Map<String, dynamic> json) => _$EnrollmentModelFromJson(json);
  Map<String, dynamic> toJson() => _$EnrollmentModelToJson(this);

  factory EnrollmentModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return EnrollmentModel.fromJson({
      'id': doc.id,
      ...data,
      'enrolledAt': (data['enrolledAt'] as Timestamp).toDate(),
      'completedAt': data['completedAt'] != null 
          ? (data['completedAt'] as Timestamp).toDate()
          : null,
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['enrolledAt'] = Timestamp.fromDate(enrolledAt);
    if (completedAt != null) {
      json['completedAt'] = Timestamp.fromDate(completedAt!);
    }
    return json;
  }

  EnrollmentModel copyWith({
    String? id,
    String? studentId,
    String? courseId,
    String? paymentId,
    double? amountPaid,
    String? currency,
    String? paymentStatus,
    DateTime? enrolledAt,
    DateTime? completedAt,
    double? progress,
    int? completedTasks,
    int? totalTasks,
    int? completedQuizzes,
    int? totalQuizzes,
    double? averageScore,
    String? certificateId,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) {
    return EnrollmentModel(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      courseId: courseId ?? this.courseId,
      paymentId: paymentId ?? this.paymentId,
      amountPaid: amountPaid ?? this.amountPaid,
      currency: currency ?? this.currency,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      enrolledAt: enrolledAt ?? this.enrolledAt,
      completedAt: completedAt ?? this.completedAt,
      progress: progress ?? this.progress,
      completedTasks: completedTasks ?? this.completedTasks,
      totalTasks: totalTasks ?? this.totalTasks,
      completedQuizzes: completedQuizzes ?? this.completedQuizzes,
      totalQuizzes: totalQuizzes ?? this.totalQuizzes,
      averageScore: averageScore ?? this.averageScore,
      certificateId: certificateId ?? this.certificateId,
      isActive: isActive ?? this.isActive,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isCompleted => completedAt != null;
  bool get isPaymentCompleted => paymentStatus == 'completed';
  double get completionPercentage => progress * 100;
}




