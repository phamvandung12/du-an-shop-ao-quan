import 'package:cloud_firestore/cloud_firestore.dart';

/// Flash Sale Configuration Model
/// Admin có thể bật/tắt và cấu hình Flash Sale từ Admin Panel
class FlashSale {
  final String? id;
  final bool isEnabled; // Admin bật/tắt Flash Sale (toggle switch)
  final int discountPercent; // % giảm giá (VD: 15 = 15%)
  final int minPriceThreshold; // Giá tối thiểu để áp dụng (VD: 250)
  final DateTime startTime; // Thời gian bắt đầu
  final DateTime endTime; // Thời gian kết thúc
  final String title; // Tiêu đề (VD: "Flash Sale", "Giờ vàng giá sốc")
  final String? description; // Mô tả chi tiết
  final DateTime createdAt;
  final DateTime updatedAt;

  FlashSale({
    this.id,
    required this.isEnabled,
    required this.discountPercent,
    required this.minPriceThreshold,
    required this.startTime,
    required this.endTime,
    this.title = 'Flash Sale',
    this.description,
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  /// Check if Flash Sale is currently running (both enabled by admin AND within time range)
  bool get isRunning {
    if (!isEnabled) return false; // Admin must enable first
    final now = DateTime.now();
    return now.isAfter(startTime) && now.isBefore(endTime);
  }

  /// Check if a product is eligible for Flash Sale
  bool isEligible(num productPrice) {
    return isRunning && productPrice >= minPriceThreshold;
  }

  /// Calculate discounted price
  int calculateDiscountedPrice(num originalPrice) {
    if (!isEligible(originalPrice)) return originalPrice.round();
    final discount = originalPrice * (discountPercent / 100);
    return (originalPrice - discount).round();
  }

  /// Convert to Firestore Map
  Map<String, dynamic> toMap() {
    return {
      'isEnabled': isEnabled,
      'discountPercent': discountPercent,
      'minPriceThreshold': minPriceThreshold,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': Timestamp.fromDate(endTime),
      'title': title,
      'description': description,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  /// Create from Firestore Document
  factory FlashSale.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FlashSale(
      id: doc.id,
      isEnabled: data['isEnabled'] ?? data['isActive'] ?? false, // backward compatible
      discountPercent: data['discountPercent'] ?? 15,
      minPriceThreshold: data['minPriceThreshold'] ?? 250,
      startTime: (data['startTime'] as Timestamp).toDate(),
      endTime: (data['endTime'] as Timestamp).toDate(),
      title: data['title'] ?? 'Flash Sale',
      description: data['description'],
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  /// CopyWith method
  FlashSale copyWith({
    String? id,
    bool? isEnabled,
    int? discountPercent,
    int? minPriceThreshold,
    DateTime? startTime,
    DateTime? endTime,
    String? title,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return FlashSale(
      id: id ?? this.id,
      isEnabled: isEnabled ?? this.isEnabled,
      discountPercent: discountPercent ?? this.discountPercent,
      minPriceThreshold: minPriceThreshold ?? this.minPriceThreshold,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Get remaining time
  Duration get remainingTime {
    if (!isRunning) return Duration.zero;
    final diff = endTime.difference(DateTime.now());
    return diff.isNegative ? Duration.zero : diff;
  }

  /// Format remaining time
  String get remainingTimeFormatted {
    final remaining = remainingTime;
    if (remaining == Duration.zero) return '00:00:00';
    
    final hours = remaining.inHours;
    final minutes = remaining.inMinutes % 60;
    final seconds = remaining.inSeconds % 60;
    
    return '${hours.toString().padLeft(2, '0')}:'
           '${minutes.toString().padLeft(2, '0')}:'
           '${seconds.toString().padLeft(2, '0')}';
  }

  /// Create default Flash Sale (for initial setup)
  factory FlashSale.createDefault() {
    final now = DateTime.now();
    // Set default times to past, so Flash Sale won't automatically run
    // Admin must configure times before activating
    return FlashSale(
      isEnabled: false, // Mặc định TẮT, admin phải bật thủ công
      discountPercent: 15,
      minPriceThreshold: 250,
      startTime: now.subtract(const Duration(hours: 1)), // 1 hour ago
      endTime: now.subtract(const Duration(minutes: 30)), // 30 minutes ago (already ended)
      title: 'Flash Sale',
      description: 'Giảm giá đặc biệt cho các sản phẩm trên \$250',
    );
  }
}
