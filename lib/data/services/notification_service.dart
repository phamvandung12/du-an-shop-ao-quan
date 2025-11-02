import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

enum NotificationType {
  lowStock,
  outOfStock,
  newOrder,
  orderCancelled,
}

class AdminNotification {
  final String? id;
  final NotificationType type;
  final String title;
  final String message;
  final Map<String, dynamic> data;
  final bool isRead;
  final DateTime createdAt;

  AdminNotification({
    this.id,
    required this.type,
    required this.title,
    required this.message,
    this.data = const {},
    this.isRead = false,
    required this.createdAt,
  });

  factory AdminNotification.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AdminNotification(
      id: doc.id,
      type: NotificationType.values.firstWhere(
        (e) => e.toString() == 'NotificationType.${data['type']}',
        orElse: () => NotificationType.lowStock,
      ),
      title: data['title'] ?? '',
      message: data['message'] ?? '',
      data: Map<String, dynamic>.from(data['data'] ?? {}),
      isRead: data['isRead'] ?? false,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'type': type.toString().split('.').last,
      'title': title,
      'message': message,
      'data': data,
      'isRead': isRead,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}

class NotificationService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'adminNotifications';

  Future<void> createLowStockNotification({
    required String productId,
    required String productName,
    required String size,
    required int stock,
  }) async {
    try {
      final existingQuery = await _firestore
          .collection(_collection)
          .where('type', isEqualTo: 'lowStock')
          .where('data.productId', isEqualTo: productId)
          .where('data.size', isEqualTo: size)
          .where('isRead', isEqualTo: false)
          .limit(1)
          .get();

      if (existingQuery.docs.isEmpty) {
        final notification = AdminNotification(
          type: NotificationType.lowStock,
          title: 'Sắp hết hàng',
          message: '$productName (Size $size) chỉ còn $stock sản phẩm',
          data: {
            'productId': productId,
            'productName': productName,
            'size': size,
            'stock': stock,
          },
          createdAt: DateTime.now(),
        );

        await _firestore.collection(_collection).add(notification.toFirestore());
        debugPrint('[NotificationService] Created low stock notification');
      }
    } catch (e) {
      debugPrint('[NotificationService] Error creating low stock notification: $e');
    }
  }

  Future<void> createOutOfStockNotification({
    required String productId,
    required String productName,
    required String size,
  }) async {
    try {
      final existingQuery = await _firestore
          .collection(_collection)
          .where('type', isEqualTo: 'outOfStock')
          .where('data.productId', isEqualTo: productId)
          .where('data.size', isEqualTo: size)
          .where('isRead', isEqualTo: false)
          .limit(1)
          .get();

      if (existingQuery.docs.isEmpty) {
        final notification = AdminNotification(
          type: NotificationType.outOfStock,
          title: 'Hết hàng',
          message: '$productName (Size $size) đã hết hàng',
          data: {
            'productId': productId,
            'productName': productName,
            'size': size,
          },
          createdAt: DateTime.now(),
        );

        await _firestore.collection(_collection).add(notification.toFirestore());
        debugPrint('[NotificationService] Created out of stock notification');
      }
    } catch (e) {
      debugPrint('[NotificationService] Error creating out of stock notification: $e');
    }
  }

  Stream<List<AdminNotification>> getNotificationsStream() {
    return _firestore
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .limit(50)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AdminNotification.fromFirestore(doc))
            .toList());
  }

  Stream<int> getUnreadCountStream() {
    return _firestore
        .collection(_collection)
        .where('isRead', isEqualTo: false)
        .snapshots()
        .map((snapshot) => snapshot.docs.length);
  }

  Future<void> markAsRead(String notificationId) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(notificationId)
          .update({'isRead': true});
    } catch (e) {
      debugPrint('[NotificationService] Error marking notification as read: $e');
    }
  }

  Future<void> markAllAsRead() async {
    try {
      final batch = _firestore.batch();
      final unreadDocs = await _firestore
          .collection(_collection)
          .where('isRead', isEqualTo: false)
          .get();

      for (var doc in unreadDocs.docs) {
        batch.update(doc.reference, {'isRead': true});
      }

      await batch.commit();
    } catch (e) {
      debugPrint('[NotificationService] Error marking all as read: $e');
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      await _firestore.collection(_collection).doc(notificationId).delete();
    } catch (e) {
      debugPrint('[NotificationService] Error deleting notification: $e');
    }
  }
}
