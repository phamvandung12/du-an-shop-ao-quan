import 'package:flutter/material.dart';
import '../../data/models/chat_message.dart';
import '../../data/services/chat_service.dart';

class ChatProvider with ChangeNotifier {
  final ChatService _chatService = ChatService();

  List<ChatMessage> _messages = [];
  ChatRoom? _currentChatRoom;
  bool _isLoading = false;
  String? _error;
  int _unreadCount = 0;

  List<ChatMessage> get messages => _messages;
  ChatRoom? get currentChatRoom => _currentChatRoom;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get unreadCount => _unreadCount;

  /// Listen to messages for a chat room
  void listenToMessages(String chatRoomId, bool isAdmin) {
    _isLoading = true;
    _error = null;
    notifyListeners();

    _chatService.getMessagesStream(chatRoomId).listen(
      (messages) {
        _messages = messages;
        _isLoading = false;
        _error = null;
        notifyListeners();

        // Auto mark as read when opening chat
        _chatService.markMessagesAsRead(chatRoomId, isAdmin);
      },
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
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
      final success = await _chatService.sendMessage(
        chatRoomId: chatRoomId,
        senderId: senderId,
        senderName: senderName,
        message: message,
        isAdminMessage: isAdminMessage,
      );

      if (!success) {
        _error = 'Không thể gửi tin nhắn';
        notifyListeners();
      }

      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  /// Get or create chat room
  Future<String> getOrCreateChatRoom(String userId, String userName) async {
    return await _chatService.getOrCreateChatRoom(userId, userName);
  }

  /// Update unread count for user
  Future<void> updateUnreadCount(String userId) async {
    _unreadCount = await _chatService.getUnreadCountForUser(userId);
    notifyListeners();
  }

  /// Clear messages (when leaving chat)
  void clearMessages() {
    _messages = [];
    _currentChatRoom = null;
    _error = null;
    notifyListeners();
  }
}
