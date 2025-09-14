// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TaskModel _$TaskModelFromJson(Map<String, dynamic> json) => TaskModel(
      id: json['id'] as String,
      courseId: json['courseId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: json['type'] as String,
      attachments: (json['attachments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      dueDate: DateTime.parse(json['dueDate'] as String),
      maxMarks: json['maxMarks'] as int,
      allowedFileTypes: (json['allowedFileTypes'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      maxFileSize: json['maxFileSize'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isActive: json['isActive'] as bool? ?? true,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$TaskModelToJson(TaskModel instance) => <String, dynamic>{
      'id': instance.id,
      'courseId': instance.courseId,
      'title': instance.title,
      'description': instance.description,
      'type': instance.type,
      'attachments': instance.attachments,
      'dueDate': instance.dueDate.toIso8601String(),
      'maxMarks': instance.maxMarks,
      'allowedFileTypes': instance.allowedFileTypes,
      'maxFileSize': instance.maxFileSize,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isActive': instance.isActive,
      'metadata': instance.metadata,
    };

TaskSubmissionModel _$TaskSubmissionModelFromJson(Map<String, dynamic> json) =>
    TaskSubmissionModel(
      id: json['id'] as String,
      taskId: json['taskId'] as String,
      studentId: json['studentId'] as String,
      courseId: json['courseId'] as String,
      submissionFiles: (json['submissionFiles'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      submissionText: json['submissionText'] as String,
      submittedAt: DateTime.parse(json['submittedAt'] as String),
      gradedAt: json['gradedAt'] == null
          ? null
          : DateTime.parse(json['gradedAt'] as String),
      marksObtained: json['marksObtained'] as int?,
      feedback: json['feedback'] as String?,
      status: json['status'] as String? ?? 'submitted',
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$TaskSubmissionModelToJson(
        TaskSubmissionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'taskId': instance.taskId,
      'studentId': instance.studentId,
      'courseId': instance.courseId,
      'submissionFiles': instance.submissionFiles,
      'submissionText': instance.submissionText,
      'submittedAt': instance.submittedAt.toIso8601String(),
      'gradedAt': instance.gradedAt?.toIso8601String(),
      'marksObtained': instance.marksObtained,
      'feedback': instance.feedback,
      'status': instance.status,
      'metadata': instance.metadata,
    };




