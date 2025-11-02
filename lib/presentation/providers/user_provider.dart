import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  String _displayName = 'Người dùng';
  String _email = 'user@example.com';
  String _phone = '';

  // demo: danh sách đơn hàng đã đặt
  final List<OrderInfo> _orders = [];

  String get displayName => _displayName;
  String get email => _email;
  String get phone => _phone;
  List<OrderInfo> get orders => List.unmodifiable(_orders);

  // gọi hàm này sau khi login Google để “đổ” dữ liệu thật
  void setFromGoogle({required String name, required String email}) {
    _displayName = name;
    _email = email;
    notifyListeners();
  }

  void updateProfile({
    String? name,
    String? email,
    String? phone,
  }) {
    if (name != null) _displayName = name;
    if (email != null) _email = email;
    if (phone != null) _phone = phone;
    notifyListeners();
  }

  // demo thêm đơn hàng
  void addOrder(OrderInfo order) {
    _orders.insert(0, order);
    notifyListeners();
  }

  // đăng xuất: xóa thông tin nhẹ nhàng (tuỳ bạn)
  void signOut() {
    _displayName = 'Người dùng';
    _email = 'user@example.com';
    _phone = '';
    _orders.clear();
    notifyListeners();
  }
}

class OrderInfo {
  final String id;
  final DateTime createdAt;
  final int total; // $xxx
  final String status; // ví dụ: 'Đã giao', 'Đang xử lý'

  OrderInfo({
    required this.id,
    required this.createdAt,
    required this.total,
    required this.status,
  });
}
