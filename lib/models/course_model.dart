import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'course_model.g.dart';

@JsonSerializable()
class CourseModel {
  final String id;
  final String title;
  final String description;
  final String type; // PowerBI, Fullstack, Frontend, Backend, Flutter, Database
  final String instructorId;
  final String instructorName;
  final double price;
  final String currency;
  final String? thumbnailUrl;
  final List<String> topics;
  final List<String> materials; // URLs to course materials
  final List<String> videos; // URLs to video lectures
  final String? liveSessionLink;
  final DateTime? nextLiveSession;
  final int duration; // in days
  final int totalTasks;
  final int totalQuizzes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final Map<String, dynamic>? metadata;

  const CourseModel({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.instructorId,
    required this.instructorName,
    required this.price,
    this.currency = 'INR',
    this.thumbnailUrl,
    required this.topics,
    required this.materials,
    required this.videos,
    this.liveSessionLink,
    this.nextLiveSession,
    required this.duration,
    required this.totalTasks,
    required this.totalQuizzes,
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
    this.metadata,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) => _$CourseModelFromJson(json);
  Map<String, dynamic> toJson() => _$CourseModelToJson(this);

  factory CourseModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CourseModel.fromJson({
      'id': doc.id,
      ...data,
      'createdAt': (data['createdAt'] as Timestamp).toDate(),
      'updatedAt': (data['updatedAt'] as Timestamp).toDate(),
      'nextLiveSession': data['nextLiveSession'] != null 
          ? (data['nextLiveSession'] as Timestamp).toDate()
          : null,
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['createdAt'] = Timestamp.fromDate(createdAt);
    json['updatedAt'] = Timestamp.fromDate(updatedAt);
    if (nextLiveSession != null) {
      json['nextLiveSession'] = Timestamp.fromDate(nextLiveSession!);
    }
    return json;
  }

  CourseModel copyWith({
    String? id,
    String? title,
    String? description,
    String? type,
    String? instructorId,
    String? instructorName,
    double? price,
    String? currency,
    String? thumbnailUrl,
    List<String>? topics,
    List<String>? materials,
    List<String>? videos,
    String? liveSessionLink,
    DateTime? nextLiveSession,
    int? duration,
    int? totalTasks,
    int? totalQuizzes,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) {
    return CourseModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      instructorId: instructorId ?? this.instructorId,
      instructorName: instructorName ?? this.instructorName,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      topics: topics ?? this.topics,
      materials: materials ?? this.materials,
      videos: videos ?? this.videos,
      liveSessionLink: liveSessionLink ?? this.liveSessionLink,
      nextLiveSession: nextLiveSession ?? this.nextLiveSession,
      duration: duration ?? this.duration,
      totalTasks: totalTasks ?? this.totalTasks,
      totalQuizzes: totalQuizzes ?? this.totalQuizzes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      metadata: metadata ?? this.metadata,
    );
  }
}




