import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'task_model.g.dart';

@JsonSerializable()
class TaskModel {
  final String id;
  final String courseId;
  final String title;
  final String description;
  final String type; // assignment, quiz, project
  final List<String> attachments; // URLs to task materials
  final DateTime dueDate;
  final int maxMarks;
  final List<String> allowedFileTypes; // pdf, doc, jpg, png, etc.
  final int maxFileSize; // in MB
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final Map<String, dynamic>? metadata;

  const TaskModel({
    required this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.type,
    required this.attachments,
    required this.dueDate,
    required this.maxMarks,
    required this.allowedFileTypes,
    required this.maxFileSize,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
    this.metadata,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) => _$TaskModelFromJson(json);
  Map<String, dynamic> toJson() => _$TaskModelToJson(this);

  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskModel.fromJson({
      'id': doc.id,
      ...data,
      'dueDate': (data['dueDate'] as Timestamp).toDate(),
      'createdAt': (data['createdAt'] as Timestamp).toDate(),
      'updatedAt': (data['updatedAt'] as Timestamp).toDate(),
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['dueDate'] = Timestamp.fromDate(dueDate);
    json['createdAt'] = Timestamp.fromDate(createdAt);
    json['updatedAt'] = Timestamp.fromDate(updatedAt);
    return json;
  }

  TaskModel copyWith({
    String? id,
    String? courseId,
    String? title,
    String? description,
    String? type,
    List<String>? attachments,
    DateTime? dueDate,
    int? maxMarks,
    List<String>? allowedFileTypes,
    int? maxFileSize,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) {
    return TaskModel(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      attachments: attachments ?? this.attachments,
      dueDate: dueDate ?? this.dueDate,
      maxMarks: maxMarks ?? this.maxMarks,
      allowedFileTypes: allowedFileTypes ?? this.allowedFileTypes,
      maxFileSize: maxFileSize ?? this.maxFileSize,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isOverdue => DateTime.now().isAfter(dueDate);
  bool get isDueSoon => DateTime.now().add(const Duration(days: 1)).isAfter(dueDate);
}

@JsonSerializable()
class TaskSubmissionModel {
  final String id;
  final String taskId;
  final String studentId;
  final String courseId;
  final List<String> submissionFiles; // URLs to submitted files
  final String submissionText;
  final DateTime submittedAt;
  final DateTime? gradedAt;
  final int? marksObtained;
  final String? feedback;
  final String status; // submitted, graded, returned
  final Map<String, dynamic>? metadata;

  const TaskSubmissionModel({
    required this.id,
    required this.taskId,
    required this.studentId,
    required this.courseId,
    required this.submissionFiles,
    required this.submissionText,
    required this.submittedAt,
    this.gradedAt,
    this.marksObtained,
    this.feedback,
    this.status = 'submitted',
    this.metadata,
  });

  factory TaskSubmissionModel.fromJson(Map<String, dynamic> json) => _$TaskSubmissionModelFromJson(json);
  Map<String, dynamic> toJson() => _$TaskSubmissionModelToJson(this);

  factory TaskSubmissionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TaskSubmissionModel.fromJson({
      'id': doc.id,
      ...data,
      'submittedAt': (data['submittedAt'] as Timestamp).toDate(),
      'gradedAt': data['gradedAt'] != null 
          ? (data['gradedAt'] as Timestamp).toDate()
          : null,
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['submittedAt'] = Timestamp.fromDate(submittedAt);
    if (gradedAt != null) {
      json['gradedAt'] = Timestamp.fromDate(gradedAt!);
    }
    return json;
  }

  TaskSubmissionModel copyWith({
    String? id,
    String? taskId,
    String? studentId,
    String? courseId,
    List<String>? submissionFiles,
    String? submissionText,
    DateTime? submittedAt,
    DateTime? gradedAt,
    int? marksObtained,
    String? feedback,
    String? status,
    Map<String, dynamic>? metadata,
  }) {
    return TaskSubmissionModel(
      id: id ?? this.id,
      taskId: taskId ?? this.taskId,
      studentId: studentId ?? this.studentId,
      courseId: courseId ?? this.courseId,
      submissionFiles: submissionFiles ?? this.submissionFiles,
      submissionText: submissionText ?? this.submissionText,
      submittedAt: submittedAt ?? this.submittedAt,
      gradedAt: gradedAt ?? this.gradedAt,
      marksObtained: marksObtained ?? this.marksObtained,
      feedback: feedback ?? this.feedback,
      status: status ?? this.status,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isGraded => status == 'graded';
  bool get isReturned => status == 'returned';
}




