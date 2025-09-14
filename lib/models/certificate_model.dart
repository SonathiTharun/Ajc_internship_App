import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'certificate_model.g.dart';

@JsonSerializable()
class CertificateModel {
  final String id;
  final String studentId;
  final String courseId;
  final String enrollmentId;
  final String type; // gold, silver, participation
  final String studentName;
  final String courseName;
  final String instructorName;
  final double score;
  final DateTime issuedAt;
  final DateTime? verifiedAt;
  final String verificationCode;
  final String? pdfUrl;
  final String status; // issued, verified, revoked
  final Map<String, dynamic>? metadata;

  const CertificateModel({
    required this.id,
    required this.studentId,
    required this.courseId,
    required this.enrollmentId,
    required this.type,
    required this.studentName,
    required this.courseName,
    required this.instructorName,
    required this.score,
    required this.issuedAt,
    this.verifiedAt,
    required this.verificationCode,
    this.pdfUrl,
    this.status = 'issued',
    this.metadata,
  });

  factory CertificateModel.fromJson(Map<String, dynamic> json) => _$CertificateModelFromJson(json);
  Map<String, dynamic> toJson() => _$CertificateModelToJson(this);

  factory CertificateModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CertificateModel.fromJson({
      'id': doc.id,
      ...data,
      'issuedAt': (data['issuedAt'] as Timestamp).toDate(),
      'verifiedAt': data['verifiedAt'] != null 
          ? (data['verifiedAt'] as Timestamp).toDate()
          : null,
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['issuedAt'] = Timestamp.fromDate(issuedAt);
    if (verifiedAt != null) {
      json['verifiedAt'] = Timestamp.fromDate(verifiedAt!);
    }
    return json;
  }

  CertificateModel copyWith({
    String? id,
    String? studentId,
    String? courseId,
    String? enrollmentId,
    String? type,
    String? studentName,
    String? courseName,
    String? instructorName,
    double? score,
    DateTime? issuedAt,
    DateTime? verifiedAt,
    String? verificationCode,
    String? pdfUrl,
    String? status,
    Map<String, dynamic>? metadata,
  }) {
    return CertificateModel(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      courseId: courseId ?? this.courseId,
      enrollmentId: enrollmentId ?? this.enrollmentId,
      type: type ?? this.type,
      studentName: studentName ?? this.studentName,
      courseName: courseName ?? this.courseName,
      instructorName: instructorName ?? this.instructorName,
      score: score ?? this.score,
      issuedAt: issuedAt ?? this.issuedAt,
      verifiedAt: verifiedAt ?? this.verifiedAt,
      verificationCode: verificationCode ?? this.verificationCode,
      pdfUrl: pdfUrl ?? this.pdfUrl,
      status: status ?? this.status,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isVerified => verifiedAt != null;
  bool get isRevoked => status == 'revoked';
  
  String get certificateTitle {
    switch (type) {
      case 'gold':
        return 'Gold Certificate of Excellence';
      case 'silver':
        return 'Silver Certificate of Achievement';
      case 'participation':
        return 'Certificate of Participation';
      default:
        return 'Certificate of Completion';
    }
  }
}

@JsonSerializable()
class CertificateVerificationModel {
  final String verificationCode;
  final String studentName;
  final String courseName;
  final String instructorName;
  final String type;
  final double score;
  final DateTime issuedAt;
  final bool isValid;
  final String? message;

  const CertificateVerificationModel({
    required this.verificationCode,
    required this.studentName,
    required this.courseName,
    required this.instructorName,
    required this.type,
    required this.score,
    required this.issuedAt,
    required this.isValid,
    this.message,
  });

  factory CertificateVerificationModel.fromJson(Map<String, dynamic> json) => 
      _$CertificateVerificationModelFromJson(json);
  Map<String, dynamic> toJson() => _$CertificateVerificationModelToJson(this);
}




