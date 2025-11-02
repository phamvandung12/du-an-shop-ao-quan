import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:flutter/foundation.dart';
import '../models/order.dart';

class OrderService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _ordersCollection => _firestore.collection('orders');

  /// Get orders stream for a user (real-time)
  Stream<List<Order>> getOrdersStream(String userId) {
    return _ordersCollection
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Order.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  /// Get orders for a user (one-time fetch)
  Future<List<Order>> getOrders(String userId) async {
    try {
      final snapshot = await _ordersCollection
          .where('userId', isEqualTo: userId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) {
        return Order.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      debugPrint('Error getting orders: $e');
      return [];
    }
  }

  /// Get orders by status
  Future<List<Order>> getOrdersByStatus(
      String userId, OrderStatus status) async {
    try {
      final snapshot = await _ordersCollection
          .where('userId', isEqualTo: userId)
          .where('status', isEqualTo: status.name)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs.map((doc) {
        return Order.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    } catch (e) {
      debugPrint('Error getting orders by status: $e');
      return [];
    }
  }

  /// Get single order by ID
  Future<Order?> getOrderById(String orderId) async {
    try {
      final doc = await _ordersCollection.doc(orderId).get();
      if (doc.exists) {
        return Order.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }
      return null;
    } catch (e) {
      debugPrint('Error getting order: $e');
      return null;
    }
  }

  /// Create new order
  Future<String?> createOrder(Order order) async {
    try {
      final docRef = await _ordersCollection.add(order.toMap());
      return docRef.id;
    } catch (e) {
      debugPrint('Error creating order: $e');
      return null;
    }
  }

  /// Update order status
  Future<bool> updateOrderStatus(
    String orderId,
    OrderStatus status, {
    String? cancelReason,
  }) async {
    try {
      final updateData = {
        'status': status.name,
        'updatedAt': Timestamp.fromDate(DateTime.now()),
      };

      if (status == OrderStatus.cancelled && cancelReason != null) {
        updateData['cancelReason'] = cancelReason;
      }

      if (status == OrderStatus.delivered) {
        updateData['deliveredAt'] = Timestamp.fromDate(DateTime.now());
        updateData['paymentStatus'] = 'paid'; // Auto mark as paid when delivered
      }

      await _ordersCollection.doc(orderId).update(updateData);
      return true;
    } catch (e) {
      debugPrint('Error updating order status: $e');
      return false;
    }
  }

  /// Cancel order
  Future<bool> cancelOrder(String orderId, String reason) async {
    return await updateOrderStatus(
      orderId,
      OrderStatus.cancelled,
      cancelReason: reason,
    );
  }

  /// Update payment status
  Future<bool> updatePaymentStatus(String orderId, String status) async {
    try {
      await _ordersCollection.doc(orderId).update({
        'paymentStatus': status,
        'updatedAt': Timestamp.fromDate(DateTime.now()),
      });
      return true;
    } catch (e) {
      debugPrint('Error updating payment status: $e');
      return false;
    }
  }

  /// Get all orders (for admin)
  Stream<List<Order>> getAllOrdersStream() {
    return _ordersCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Order.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  /// Get orders count by status (for admin dashboard)
  Future<Map<OrderStatus, int>> getOrdersCountByStatus() async {
    try {
      final snapshot = await _ordersCollection.get();
      final Map<OrderStatus, int> counts = {
        OrderStatus.pending: 0,
        OrderStatus.confirmed: 0,
        OrderStatus.shipping: 0,
        OrderStatus.delivered: 0,
        OrderStatus.cancelled: 0,
      };

      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final statusName = data['status'] as String?;
        final status = OrderStatus.values.firstWhere(
          (e) => e.name == statusName,
          orElse: () => OrderStatus.pending,
        );
        counts[status] = (counts[status] ?? 0) + 1;
      }

      return counts;
    } catch (e) {
      debugPrint('Error getting orders count: $e');
      return {};
    }
  }

  /// Get total revenue (for admin)
  Future<double> getTotalRevenue() async {
    try {
      final snapshot = await _ordersCollection
          .where('status', isEqualTo: OrderStatus.delivered.name)
          .get();

      double total = 0;
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>;
        total += (data['total'] ?? 0).toDouble();
      }

      return total;
    } catch (e) {
      debugPrint('Error getting total revenue: $e');
      return 0.0;
    }
  }

  /// Delete order (for testing/admin only)
  Future<bool> deleteOrder(String orderId) async {
    try {
      await _ordersCollection.doc(orderId).delete();
      return true;
    } catch (e) {
      debugPrint('Error deleting order: $e');
      return false;
    }
  }
}
