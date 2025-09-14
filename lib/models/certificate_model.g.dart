// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'certificate_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CertificateModel _$CertificateModelFromJson(Map<String, dynamic> json) =>
    CertificateModel(
      id: json['id'] as String,
      studentId: json['studentId'] as String,
      courseId: json['courseId'] as String,
      enrollmentId: json['enrollmentId'] as String,
      type: json['type'] as String,
      studentName: json['studentName'] as String,
      courseName: json['courseName'] as String,
      instructorName: json['instructorName'] as String,
      score: (json['score'] as num).toDouble(),
      issuedAt: DateTime.parse(json['issuedAt'] as String),
      verifiedAt: json['verifiedAt'] == null
          ? null
          : DateTime.parse(json['verifiedAt'] as String),
      verificationCode: json['verificationCode'] as String,
      pdfUrl: json['pdfUrl'] as String?,
      status: json['status'] as String? ?? 'issued',
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CertificateModelToJson(CertificateModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'enrollmentId': instance.enrollmentId,
      'type': instance.type,
      'studentName': instance.studentName,
      'courseName': instance.courseName,
      'instructorName': instance.instructorName,
      'score': instance.score,
      'issuedAt': instance.issuedAt.toIso8601String(),
      'verifiedAt': instance.verifiedAt?.toIso8601String(),
      'verificationCode': instance.verificationCode,
      'pdfUrl': instance.pdfUrl,
      'status': instance.status,
      'metadata': instance.metadata,
    };

CertificateVerificationModel _$CertificateVerificationModelFromJson(
        Map<String, dynamic> json) =>
    CertificateVerificationModel(
      verificationCode: json['verificationCode'] as String,
      studentName: json['studentName'] as String,
      courseName: json['courseName'] as String,
      instructorName: json['instructorName'] as String,
      type: json['type'] as String,
      score: (json['score'] as num).toDouble(),
      issuedAt: DateTime.parse(json['issuedAt'] as String),
      isValid: json['isValid'] as bool,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$CertificateVerificationModelToJson(
        CertificateVerificationModel instance) =>
    <String, dynamic>{
      'verificationCode': instance.verificationCode,
      'studentName': instance.studentName,
      'courseName': instance.courseName,
      'instructorName': instance.instructorName,
      'type': instance.type,
      'score': instance.score,
      'issuedAt': instance.issuedAt.toIso8601String(),
      'isValid': instance.isValid,
      'message': instance.message,
    };




