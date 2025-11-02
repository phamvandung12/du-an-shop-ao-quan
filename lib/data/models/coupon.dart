import 'package:cloud_firestore/cloud_firestore.dart';

enum CouponType {
  percentage,
  fixedAmount,
}

enum CouponStatus {
  active,
  inactive,
  expired,
}

class Coupon {
  final String? id;
  final String code;
  final String description;
  final CouponType type;
  final double discountValue;
  final double? minOrderAmount;
  final double? maxDiscountAmount;
  final int? usageLimit;
  final int usedCount;
  final DateTime startDate;
  final DateTime endDate;
  final CouponStatus status;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Coupon({
    this.id,
    required this.code,
    required this.description,
    required this.type,
    required this.discountValue,
    this.minOrderAmount,
    this.maxDiscountAmount,
    this.usageLimit,
    this.usedCount = 0,
    required this.startDate,
    required this.endDate,
    this.status = CouponStatus.active,
    required this.createdAt,
    this.updatedAt,
  });

  bool get isActive {
    final now = DateTime.now();
    return status == CouponStatus.active &&
        now.isAfter(startDate) &&
        now.isBefore(endDate) &&
        (usageLimit == null || usedCount < usageLimit!);
  }

  bool canBeUsedForOrder(double orderAmount) {
    if (!isActive) return false;
    if (minOrderAmount != null && orderAmount < minOrderAmount!) return false;
    return true;
  }

  double calculateDiscount(double orderAmount) {
    if (!canBeUsedForOrder(orderAmount)) return 0;

    double discount = 0;
    if (type == CouponType.percentage) {
      discount = orderAmount * (discountValue / 100);
      if (maxDiscountAmount != null && discount > maxDiscountAmount!) {
        discount = maxDiscountAmount!;
      }
    } else {
      discount = discountValue;
    }

    return discount;
  }

  String get discountDisplay {
    if (type == CouponType.percentage) {
      return '${discountValue.toInt()}%';
    } else {
      return '${discountValue.toInt()}₫';
    }
  }

  factory Coupon.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Coupon(
      id: doc.id,
      code: data['code'] ?? '',
      description: data['description'] ?? '',
      type: CouponType.values.firstWhere(
        (e) => e.toString() == 'CouponType.${data['type']}',
        orElse: () => CouponType.percentage,
      ),
      discountValue: (data['discountValue'] ?? 0).toDouble(),
      minOrderAmount: data['minOrderAmount']?.toDouble(),
      maxDiscountAmount: data['maxDiscountAmount']?.toDouble(),
      usageLimit: data['usageLimit'],
      usedCount: data['usedCount'] ?? 0,
      startDate: (data['startDate'] as Timestamp).toDate(),
      endDate: (data['endDate'] as Timestamp).toDate(),
      status: CouponStatus.values.firstWhere(
        (e) => e.toString() == 'CouponStatus.${data['status']}',
        orElse: () => CouponStatus.active,
      ),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: data['updatedAt'] != null
          ? (data['updatedAt'] as Timestamp).toDate()
          : null,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'code': code,
      'description': description,
      'type': type.toString().split('.').last,
      'discountValue': discountValue,
      'minOrderAmount': minOrderAmount,
      'maxDiscountAmount': maxDiscountAmount,
      'usageLimit': usageLimit,
      'usedCount': usedCount,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': Timestamp.fromDate(endDate),
      'status': status.toString().split('.').last,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': updatedAt != null ? Timestamp.fromDate(updatedAt!) : null,
    };
  }

  Coupon copyWith({
    String? id,
    String? code,
    String? description,
    CouponType? type,
    double? discountValue,
    double? minOrderAmount,
    double? maxDiscountAmount,
    int? usageLimit,
    int? usedCount,
    DateTime? startDate,
    DateTime? endDate,
    CouponStatus? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Coupon(
      id: id ?? this.id,
      code: code ?? this.code,
      description: description ?? this.description,
      type: type ?? this.type,
      discountValue: discountValue ?? this.discountValue,
      minOrderAmount: minOrderAmount ?? this.minOrderAmount,
      maxDiscountAmount: maxDiscountAmount ?? this.maxDiscountAmount,
      usageLimit: usageLimit ?? this.usageLimit,
      usedCount: usedCount ?? this.usedCount,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
