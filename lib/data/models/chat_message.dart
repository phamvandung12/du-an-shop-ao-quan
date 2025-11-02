import 'package:cloud_firestore/cloud_firestore.dart';

/// Chat Message Model
class ChatMessage {
  final String? id;
  final String chatRoomId; // userId (mỗi user có 1 chat room với admin)
  final String senderId;
  final String senderName;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final bool isAdminMessage; // true nếu admin gửi, false nếu user gửi

  ChatMessage({
    this.id,
    required this.chatRoomId,
    required this.senderId,
    required this.senderName,
    required this.message,
    DateTime? createdAt,
    this.isRead = false,
    required this.isAdminMessage,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'chatRoomId': chatRoomId,
      'senderId': senderId,
      'senderName': senderName,
      'message': message,
      'createdAt': Timestamp.fromDate(createdAt),
      'isRead': isRead,
      'isAdminMessage': isAdminMessage,
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map, String id) {
    return ChatMessage(
      id: id,
      chatRoomId: map['chatRoomId'] ?? '',
      senderId: map['senderId'] ?? '',
      senderName: map['senderName'] ?? '',
      message: map['message'] ?? '',
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isRead: map['isRead'] ?? false,
      isAdminMessage: map['isAdminMessage'] ?? false,
    );
  }

  ChatMessage copyWith({
    String? id,
    String? chatRoomId,
    String? senderId,
    String? senderName,
    String? message,
    DateTime? createdAt,
    bool? isRead,
    bool? isAdminMessage,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      chatRoomId: chatRoomId ?? this.chatRoomId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      isAdminMessage: isAdminMessage ?? this.isAdminMessage,
    );
  }
}

/// Chat Room Model (cho admin xem danh sách chat rooms)
class ChatRoom {
  final String id; // = userId
  final String userId;
  final String userName;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int unreadCount; // Số tin nhắn chưa đọc (cho admin)
  final bool isUserOnline;

  ChatRoom({
    required this.id,
    required this.userId,
    required this.userName,
    required this.lastMessage,
    required this.lastMessageTime,
    this.unreadCount = 0,
    this.isUserOnline = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'lastMessage': lastMessage,
      'lastMessageTime': Timestamp.fromDate(lastMessageTime),
      'unreadCount': unreadCount,
      'isUserOnline': isUserOnline,
    };
  }

  factory ChatRoom.fromMap(Map<String, dynamic> map, String id) {
    return ChatRoom(
      id: id,
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      lastMessage: map['lastMessage'] ?? '',
      lastMessageTime: (map['lastMessageTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      unreadCount: map['unreadCount'] ?? 0,
      isUserOnline: map['isUserOnline'] ?? false,
    );
  }
}
