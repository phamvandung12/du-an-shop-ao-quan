import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

/// Order status enum
enum OrderStatus {
  pending, // Chờ xác nhận
  confirmed, // Đã xác nhận
  shipping, // Đang giao
  delivered, // Đã giao
  cancelled, // Đã hủy
}

/// Payment method enum
enum PaymentMethod {
  cod, // Thanh toán khi nhận hàng
  banking, // Chuyển khoản
  momo, // Ví MoMo
  vnpay, // VNPay
}

/// Order item (product in order)
class OrderItem {
  final String productId;
  final String productName;
  final String? productImage;
  final String? size;
  final String? color;
  final int quantity;
  final double price; // Giá tại thời điểm đặt hàng

  OrderItem({
    required this.productId,
    required this.productName,
    this.productImage,
    this.size,
    this.color,
    required this.quantity,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'productId': productId,
      'productName': productName,
      'productImage': productImage,
      'size': size,
      'color': color,
      'quantity': quantity,
      'price': price,
    };
  }

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    debugPrint('[OrderItem.fromMap] productName=${map['productName']}, productImage=${map['productImage']}');
    return OrderItem(
      productId: map['productId'] ?? '',
      productName: map['productName'] ?? '',
      productImage: map['productImage'],
      size: map['size'],
      color: map['color'],
      quantity: map['quantity'] ?? 0,
      price: (map['price'] ?? 0).toDouble(),
    );
  }

  double get totalPrice => price * quantity;
}

/// Order model
class Order {
  final String? id;
  final String userId;
  final List<OrderItem> items;
  final double subtotal; // Tổng tiền hàng
  final double shippingFee; // Phí ship
  final double discount; // Giảm giá
  final double total; // Tổng thanh toán
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final String? paymentStatus; // 'pending', 'paid', 'failed'

  // Shipping address
  final String recipientName;
  final String phoneNumber;
  final String province;
  final String district;
  final String ward;
  final String street;
  final String? note;

  final DateTime createdAt;
  final DateTime? updatedAt;
  final String? cancelReason; // Lý do hủy đơn
  final DateTime? deliveredAt; // Thời gian giao hàng

  Order({
    this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    this.discount = 0,
    required this.total,
    this.status = OrderStatus.pending,
    this.paymentMethod = PaymentMethod.cod,
    this.paymentStatus = 'pending',
    required this.recipientName,
    required this.phoneNumber,
    required this.province,
    required this.district,
    required this.ward,
    required this.street,
    this.note,
    DateTime? createdAt,
    this.updatedAt,
    this.cancelReason,
    this.deliveredAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'items': items.map((item) => item.toMap()).toList(),
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'discount': discount,
      'total': total,
      'status': status.name,
      'paymentMethod': paymentMethod.name,
      'paymentStatus': paymentStatus,
      'recipientName': recipientName,
      'phoneNumber': phoneNumber,
      'province': province,
      'district': district,
      'ward': ward,
      'street': street,
      'note': note,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
      'cancelReason': cancelReason,
      'deliveredAt':
          deliveredAt != null ? Timestamp.fromDate(deliveredAt!) : null,
    };
  }

  factory Order.fromMap(Map<String, dynamic> map, String id) {
    return Order(
      id: id,
      userId: map['userId'] ?? '',
      items: (map['items'] as List<dynamic>?)
              ?.map((item) => OrderItem.fromMap(item))
              .toList() ??
          [],
      subtotal: (map['subtotal'] ?? 0).toDouble(),
      shippingFee: (map['shippingFee'] ?? 0).toDouble(),
      discount: (map['discount'] ?? 0).toDouble(),
      total: (map['total'] ?? 0).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => OrderStatus.pending,
      ),
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.name == map['paymentMethod'],
        orElse: () => PaymentMethod.cod,
      ),
      paymentStatus: map['paymentStatus'] ?? 'pending',
      recipientName: map['recipientName'] ?? '',
      phoneNumber: map['phoneNumber'] ?? '',
      province: map['province'] ?? '',
      district: map['district'] ?? '',
      ward: map['ward'] ?? '',
      street: map['street'] ?? '',
      note: map['note'],
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
      cancelReason: map['cancelReason'],
      deliveredAt: (map['deliveredAt'] as Timestamp?)?.toDate(),
    );
  }

  Order copyWith({
    String? id,
    String? userId,
    List<OrderItem>? items,
    double? subtotal,
    double? shippingFee,
    double? discount,
    double? total,
    OrderStatus? status,
    PaymentMethod? paymentMethod,
    String? paymentStatus,
    String? recipientName,
    String? phoneNumber,
    String? province,
    String? district,
    String? ward,
    String? street,
    String? note,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? cancelReason,
    DateTime? deliveredAt,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      shippingFee: shippingFee ?? this.shippingFee,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      recipientName: recipientName ?? this.recipientName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      province: province ?? this.province,
      district: district ?? this.district,
      ward: ward ?? this.ward,
      street: street ?? this.street,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      cancelReason: cancelReason ?? this.cancelReason,
      deliveredAt: deliveredAt ?? this.deliveredAt,
    );
  }

  String get fullAddress => '$street, $ward, $district, $province';

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'Chờ xác nhận';
      case OrderStatus.confirmed:
        return 'Đã xác nhận';
      case OrderStatus.shipping:
        return 'Đang giao';
      case OrderStatus.delivered:
        return 'Đã giao';
      case OrderStatus.cancelled:
        return 'Đã hủy';
    }
  }

  String get paymentMethodText {
    switch (paymentMethod) {
      case PaymentMethod.cod:
        return 'Thanh toán khi nhận hàng';
      case PaymentMethod.banking:
        return 'Chuyển khoản ngân hàng';
      case PaymentMethod.momo:
        return 'Ví MoMo';
      case PaymentMethod.vnpay:
        return 'VNPay';
    }
  }

  int get totalItems => items.fold(0, (total, item) => total + item.quantity);
}
