// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrollment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EnrollmentModel _$EnrollmentModelFromJson(Map<String, dynamic> json) =>
    EnrollmentModel(
      id: json['id'] as String,
      studentId: json['studentId'] as String,
      courseId: json['courseId'] as String,
      paymentId: json['paymentId'] as String,
      amountPaid: (json['amountPaid'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'INR',
      paymentStatus: json['paymentStatus'] as String,
      enrolledAt: DateTime.parse(json['enrolledAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      completedTasks: json['completedTasks'] as int? ?? 0,
      totalTasks: json['totalTasks'] as int,
      completedQuizzes: json['completedQuizzes'] as int? ?? 0,
      totalQuizzes: json['totalQuizzes'] as int,
      averageScore: (json['averageScore'] as num?)?.toDouble() ?? 0.0,
      certificateId: json['certificateId'] as String,
      isActive: json['isActive'] as bool? ?? true,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$EnrollmentModelToJson(EnrollmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'paymentId': instance.paymentId,
      'amountPaid': instance.amountPaid,
      'currency': instance.currency,
      'paymentStatus': instance.paymentStatus,
      'enrolledAt': instance.enrolledAt.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'progress': instance.progress,
      'completedTasks': instance.completedTasks,
      'totalTasks': instance.totalTasks,
      'completedQuizzes': instance.completedQuizzes,
      'totalQuizzes': instance.totalQuizzes,
      'averageScore': instance.averageScore,
      'certificateId': instance.certificateId,
      'isActive': instance.isActive,
      'metadata': instance.metadata,
    };




