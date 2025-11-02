import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';

/// Service quản lý chat giữa user và admin
class ChatService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Collections
  CollectionReference get _chatRoomsCollection => _firestore.collection('chatRooms');
  
  CollectionReference _messagesCollection(String chatRoomId) =>
      _chatRoomsCollection.doc(chatRoomId).collection('messages');

  /// Get chat room stream for specific user
  /// chatRoomId = userId (mỗi user có 1 chat room riêng với admin)
  Stream<ChatRoom?> getChatRoomStream(String userId) {
    return _chatRoomsCollection.doc(userId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return ChatRoom.fromMap(doc.data() as Map<String, dynamic>, doc.id);
    });
  }

  /// Get all chat rooms stream (for admin)
  Stream<List<ChatRoom>> getAllChatRoomsStream() {
    return _chatRoomsCollection
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ChatRoom.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  /// Get messages stream for a chat room
  Stream<List<ChatMessage>> getMessagesStream(String chatRoomId) {
    return _messagesCollection(chatRoomId)
        .orderBy('createdAt', descending: false)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ChatMessage.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  /// Send message
  Future<bool> sendMessage({
    required String chatRoomId,
    required String senderId,
    required String senderName,
    required String message,
    required bool isAdminMessage,
  }) async {
    try {
      final chatMessage = ChatMessage(
        chatRoomId: chatRoomId,
        senderId: senderId,
        senderName: senderName,
        message: message,
        isAdminMessage: isAdminMessage,
      );

      // Add message to messages subcollection
      await _messagesCollection(chatRoomId).add(chatMessage.toMap());

      // Update chat room (create if not exists)
      await _chatRoomsCollection.doc(chatRoomId).set({
        'userId': isAdminMessage ? chatRoomId : senderId,
        'userName': senderName,
        'lastMessage': message,
        'lastMessageTime': Timestamp.fromDate(DateTime.now()),
        'unreadCount': isAdminMessage ? 0 : FieldValue.increment(1),
        'isUserOnline': true,
      }, SetOptions(merge: true));

      debugPrint('[ChatService] Message sent successfully');
      return true;
    } catch (e) {
      debugPrint('[ChatService] Error sending message: $e');
      return false;
    }
  }

  /// Mark messages as read (khi user/admin mở chat)
  Future<void> markMessagesAsRead(String chatRoomId, bool isAdmin) async {
    try {
      // Get unread messages
      final snapshot = await _messagesCollection(chatRoomId)
          .where('isAdminMessage', isEqualTo: !isAdmin) // Đọc tin nhắn từ người còn lại
          .where('isRead', isEqualTo: false)
          .get();

      // Batch update
      final batch = _firestore.batch();
      
      for (var doc in snapshot.docs) {
        batch.update(doc.reference, {'isRead': true});
      }

      await batch.commit();

      // Reset unread count in chat room (nếu là admin)
      if (isAdmin) {
        await _chatRoomsCollection.doc(chatRoomId).update({
          'unreadCount': 0,
        });
      }

      debugPrint('[ChatService] Marked ${snapshot.docs.length} messages as read');
    } catch (e) {
      debugPrint('[ChatService] Error marking messages as read: $e');
    }
  }

  /// Get unread message count for user
  Future<int> getUnreadCountForUser(String userId) async {
    try {
      final snapshot = await _messagesCollection(userId)
          .where('isAdminMessage', isEqualTo: true)
          .where('isRead', isEqualTo: false)
          .get();

      return snapshot.docs.length;
    } catch (e) {
      debugPrint('[ChatService] Error getting unread count: $e');
      return 0;
    }
  }

  /// Get total unread count for admin (across all chat rooms)
  Stream<int> getTotalUnreadCountForAdminStream() {
    return _chatRoomsCollection.snapshots().map((snapshot) {
      int total = 0;
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        total += (data?['unreadCount'] as int?) ?? 0;
      }
      return total;
    });
  }

  /// Create or get chat room
  Future<String> getOrCreateChatRoom(String userId, String userName) async {
    try {
      final chatRoomDoc = await _chatRoomsCollection.doc(userId).get();
      
      if (!chatRoomDoc.exists) {
        // Create new chat room
        await _chatRoomsCollection.doc(userId).set({
          'userId': userId,
          'userName': userName,
          'lastMessage': 'Bắt đầu trò chuyện',
          'lastMessageTime': Timestamp.fromDate(DateTime.now()),
          'unreadCount': 0,
          'isUserOnline': true,
        });
        debugPrint('[ChatService] Created new chat room for user: $userId');
      }

      return userId; // chatRoomId = userId
    } catch (e) {
      debugPrint('[ChatService] Error creating chat room: $e');
      return userId;
    }
  }

  /// Delete message (optional feature)
  Future<bool> deleteMessage(String chatRoomId, String messageId) async {
    try {
      await _messagesCollection(chatRoomId).doc(messageId).delete();
      debugPrint('[ChatService] Deleted message: $messageId');
      return true;
    } catch (e) {
      debugPrint('[ChatService] Error deleting message: $e');
      return false;
    }
  }

  /// Update user online status
  Future<void> updateOnlineStatus(String userId, bool isOnline) async {
    try {
      await _chatRoomsCollection.doc(userId).update({
        'isUserOnline': isOnline,
      });
    } catch (e) {
      debugPrint('[ChatService] Error updating online status: $e');
    }
  }
}
