/// Model cho địa chỉ nhận hàng
class Address {
  final String id;
  final String userId;
  final String fullName;
  final String phoneNumber;
  final String province; // Tỉnh/Thành phố
  final String district; // Quận/Huyện
  final String ward; // Phường/Xã
  final String street; // Tên đường, toà nhà, số nhà
  final bool isDefault;
  final DateTime createdAt;

  Address({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.phoneNumber,
    required this.province,
    required this.district,
    required this.ward,
    required this.street,
    this.isDefault = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  /// Full address string
  String get fullAddress {
    return '$street, $ward, $district, $province';
  }

  /// Short address (for display in lists)
  String get shortAddress {
    return '$street, $ward';
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'province': province,
      'district': district,
      'ward': ward,
      'street': street,
      'isDefault': isDefault,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  /// Create from JSON
  factory Address.fromJson(Map<String, dynamic> json, String id) {
    return Address(
      id: id,
      userId: json['userId'] ?? '',
      fullName: json['fullName'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      province: json['province'] ?? '',
      district: json['district'] ?? '',
      ward: json['ward'] ?? '',
      street: json['street'] ?? '',
      isDefault: json['isDefault'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  /// Copy with
  Address copyWith({
    String? id,
    String? userId,
    String? fullName,
    String? phoneNumber,
    String? province,
    String? district,
    String? ward,
    String? street,
    bool? isDefault,
    DateTime? createdAt,
  }) {
    return Address(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      province: province ?? this.province,
      district: district ?? this.district,
      ward: ward ?? this.ward,
      street: street ?? this.street,
      isDefault: isDefault ?? this.isDefault,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Validate address
  bool get isValid {
    return fullName.isNotEmpty &&
        phoneNumber.isNotEmpty &&
        province.isNotEmpty &&
        district.isNotEmpty &&
        ward.isNotEmpty &&
        street.isNotEmpty;
  }
}
