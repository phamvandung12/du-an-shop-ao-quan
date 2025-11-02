import 'package:flutter/material.dart';
import '../../data/models/order.dart';
import '../../data/services/order_service.dart';

class OrderProvider with ChangeNotifier {
  final OrderService _orderService = OrderService();
  List<Order> _orders = [];
  bool _isLoading = false;
  String? _error;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Listen to orders stream (real-time)
  void listenToOrders(String userId) {
    _isLoading = true;
    _error = null;
    notifyListeners();

    _orderService.getOrdersStream(userId).listen(
      (orders) {
        _orders = orders;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  /// Load orders (one-time fetch)
  Future<void> loadOrders(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _orders = await _orderService.getOrders(userId);
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Get orders by status
  Future<List<Order>> getOrdersByStatus(
      String userId, OrderStatus status) async {
    try {
      return await _orderService.getOrdersByStatus(userId, status);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return [];
    }
  }

  /// Create new order
  Future<String?> createOrder(Order order) async {
    try {
      final orderId = await _orderService.createOrder(order);
      if (orderId != null) {
        // Don't manually add to list, let stream handle it
      }
      return orderId;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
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
      final success = await _orderService.updateOrderStatus(
        orderId,
        status,
        cancelReason: cancelReason,
      );
      // Stream will auto-update the list
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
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

  /// Get order by ID
  Future<Order?> getOrderById(String orderId) async {
    try {
      return await _orderService.getOrderById(orderId);
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  /// Get filtered orders
  List<Order> getFilteredOrders(OrderStatus? status) {
    if (status == null) return _orders;
    return _orders.where((order) => order.status == status).toList();
  }

  /// Get order counts by status
  Map<OrderStatus, int> getOrderCounts() {
    final Map<OrderStatus, int> counts = {};
    for (var order in _orders) {
      counts[order.status] = (counts[order.status] ?? 0) + 1;
    }
    return counts;
  }

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Dispose
  @override
  void dispose() {
    super.dispose();
  }
}
