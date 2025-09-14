// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageModel _$MessageModelFromJson(Map<String, dynamic> json) => MessageModel(
      id: json['id'] as String,
      senderId: json['senderId'] as String,
      receiverId: json['receiverId'] as String,
      senderName: json['senderName'] as String,
      receiverName: json['receiverName'] as String,
      message: json['message'] as String,
      type: json['type'] as String? ?? 'text',
      attachments: (json['attachments'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      sentAt: DateTime.parse(json['sentAt'] as String),
      readAt: json['readAt'] == null
          ? null
          : DateTime.parse(json['readAt'] as String),
      isRead: json['isRead'] as bool? ?? false,
      status: json['status'] as String? ?? 'sent',
      replyToMessageId: json['replyToMessageId'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$MessageModelToJson(MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'senderId': instance.senderId,
      'receiverId': instance.receiverId,
      'senderName': instance.senderName,
      'receiverName': instance.receiverName,
      'message': instance.message,
      'type': instance.type,
      'attachments': instance.attachments,
      'sentAt': instance.sentAt.toIso8601String(),
      'readAt': instance.readAt?.toIso8601String(),
      'isRead': instance.isRead,
      'status': instance.status,
      'replyToMessageId': instance.replyToMessageId,
      'metadata': instance.metadata,
    };

ConversationModel _$ConversationModelFromJson(Map<String, dynamic> json) =>
    ConversationModel(
      id: json['id'] as String,
      participant1Id: json['participant1Id'] as String,
      participant2Id: json['participant2Id'] as String,
      participant1Name: json['participant1Name'] as String,
      participant2Name: json['participant2Name'] as String,
      participant1Role: json['participant1Role'] as String?,
      participant2Role: json['participant2Role'] as String?,
      lastMessage: json['lastMessage'] == null
          ? null
          : MessageModel.fromJson(json['lastMessage'] as Map<String, dynamic>),
      lastMessageAt: DateTime.parse(json['lastMessageAt'] as String),
      unreadCount: json['unreadCount'] as int? ?? 0,
      isActive: json['isActive'] as bool? ?? true,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ConversationModelToJson(ConversationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'participant1Id': instance.participant1Id,
      'participant2Id': instance.participant2Id,
      'participant1Name': instance.participant1Name,
      'participant2Name': instance.participant2Name,
      'participant1Role': instance.participant1Role,
      'participant2Role': instance.participant2Role,
      'lastMessage': instance.lastMessage?.toJson(),
      'lastMessageAt': instance.lastMessageAt.toIso8601String(),
      'unreadCount': instance.unreadCount,
      'isActive': instance.isActive,
      'metadata': instance.metadata,
    };




