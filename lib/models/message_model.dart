import 'package:json_annotation/json_annotation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'message_model.g.dart';

@JsonSerializable()
class MessageModel {
  final String id;
  final String senderId;
  final String receiverId;
  final String senderName;
  final String receiverName;
  final String message;
  final String type; // text, image, file, system
  final List<String> attachments; // URLs to attached files
  final DateTime sentAt;
  final DateTime? readAt;
  final bool isRead;
  final String status; // sent, delivered, read, failed
  final String? replyToMessageId;
  final Map<String, dynamic>? metadata;

  const MessageModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.senderName,
    required this.receiverName,
    required this.message,
    this.type = 'text',
    required this.attachments,
    required this.sentAt,
    this.readAt,
    this.isRead = false,
    this.status = 'sent',
    this.replyToMessageId,
    this.metadata,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);
  Map<String, dynamic> toJson() => _$MessageModelToJson(this);

  factory MessageModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return MessageModel.fromJson({
      'id': doc.id,
      ...data,
      'sentAt': (data['sentAt'] as Timestamp).toDate(),
      'readAt': data['readAt'] != null 
          ? (data['readAt'] as Timestamp).toDate()
          : null,
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    json['sentAt'] = Timestamp.fromDate(sentAt);
    if (readAt != null) {
      json['readAt'] = Timestamp.fromDate(readAt!);
    }
    return json;
  }

  MessageModel copyWith({
    String? id,
    String? senderId,
    String? receiverId,
    String? senderName,
    String? receiverName,
    String? message,
    String? type,
    List<String>? attachments,
    DateTime? sentAt,
    DateTime? readAt,
    bool? isRead,
    String? status,
    String? replyToMessageId,
    Map<String, dynamic>? metadata,
  }) {
    return MessageModel(
      id: id ?? this.id,
      senderId: senderId ?? this.senderId,
      receiverId: receiverId ?? this.receiverId,
      senderName: senderName ?? this.senderName,
      receiverName: receiverName ?? this.receiverName,
      message: message ?? this.message,
      type: type ?? this.type,
      attachments: attachments ?? this.attachments,
      sentAt: sentAt ?? this.sentAt,
      readAt: readAt ?? this.readAt,
      isRead: isRead ?? this.isRead,
      status: status ?? this.status,
      replyToMessageId: replyToMessageId ?? this.replyToMessageId,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isDelivered => status == 'delivered';
  bool get isFailed => status == 'failed';
  bool get hasAttachments => attachments.isNotEmpty;
}

@JsonSerializable()
class ConversationModel {
  final String id;
  final String participant1Id;
  final String participant2Id;
  final String participant1Name;
  final String participant2Name;
  final String? participant1Role;
  final String? participant2Role;
  final MessageModel? lastMessage;
  final DateTime lastMessageAt;
  final int unreadCount;
  final bool isActive;
  final Map<String, dynamic>? metadata;

  const ConversationModel({
    required this.id,
    required this.participant1Id,
    required this.participant2Id,
    required this.participant1Name,
    required this.participant2Name,
    this.participant1Role,
    this.participant2Role,
    this.lastMessage,
    required this.lastMessageAt,
    this.unreadCount = 0,
    this.isActive = true,
    this.metadata,
  });

  factory ConversationModel.fromJson(Map<String, dynamic> json) => _$ConversationModelFromJson(json);
  Map<String, dynamic> toJson() => _$ConversationModelToJson(this);

  factory ConversationModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ConversationModel.fromJson({
      'id': doc.id,
      ...data,
      'lastMessage': data['lastMessage'] != null 
          ? MessageModel.fromJson(data['lastMessage'] as Map<String, dynamic>)
          : null,
      'lastMessageAt': (data['lastMessageAt'] as Timestamp).toDate(),
    });
  }

  Map<String, dynamic> toFirestore() {
    final json = toJson();
    json.remove('id');
    if (lastMessage != null) {
      json['lastMessage'] = lastMessage!.toFirestore();
    }
    json['lastMessageAt'] = Timestamp.fromDate(lastMessageAt);
    return json;
  }

  String getOtherParticipantId(String currentUserId) {
    return currentUserId == participant1Id ? participant2Id : participant1Id;
  }

  String getOtherParticipantName(String currentUserId) {
    return currentUserId == participant1Id ? participant2Name : participant1Name;
  }

  String? getOtherParticipantRole(String currentUserId) {
    return currentUserId == participant1Id ? participant2Role : participant1Role;
  }
}
