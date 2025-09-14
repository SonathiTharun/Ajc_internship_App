// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourseModel _$CourseModelFromJson(Map<String, dynamic> json) => CourseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      type: json['type'] as String,
      instructorId: json['instructorId'] as String,
      instructorName: json['instructorName'] as String,
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String? ?? 'INR',
      thumbnailUrl: json['thumbnailUrl'] as String?,
      topics: (json['topics'] as List<dynamic>).map((e) => e as String).toList(),
      materials: (json['materials'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      videos: (json['videos'] as List<dynamic>).map((e) => e as String).toList(),
      liveSessionLink: json['liveSessionLink'] as String?,
      nextLiveSession: json['nextLiveSession'] == null
          ? null
          : DateTime.parse(json['nextLiveSession'] as String),
      duration: json['duration'] as int,
      totalTasks: json['totalTasks'] as int,
      totalQuizzes: json['totalQuizzes'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isActive: json['isActive'] as bool? ?? true,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$CourseModelToJson(CourseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'type': instance.type,
      'instructorId': instance.instructorId,
      'instructorName': instance.instructorName,
      'price': instance.price,
      'currency': instance.currency,
      'thumbnailUrl': instance.thumbnailUrl,
      'topics': instance.topics,
      'materials': instance.materials,
      'videos': instance.videos,
      'liveSessionLink': instance.liveSessionLink,
      'nextLiveSession': instance.nextLiveSession?.toIso8601String(),
      'duration': instance.duration,
      'totalTasks': instance.totalTasks,
      'totalQuizzes': instance.totalQuizzes,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isActive': instance.isActive,
      'metadata': instance.metadata,
    };




