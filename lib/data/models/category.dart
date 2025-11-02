/// Model cho danh mục sản phẩm
class Category {
  final String id;
  final String name;
  final List<String> subcategories;
  final int order; // Thứ tự hiển thị
  final DateTime createdAt;

  Category({
    required this.id,
    required this.name,
    required this.subcategories,
    this.order = 0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'subcategories': subcategories,
      'order': order,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  // Create from Firestore document
  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as String,
      name: map['name'] as String,
      subcategories: List<String>.from(map['subcategories'] ?? []),
      order: map['order'] as int? ?? 0,
      createdAt: DateTime.parse(map['createdAt'] as String),
    );
  }

  // Copy with
  Category copyWith({
    String? id,
    String? name,
    List<String>? subcategories,
    int? order,
    DateTime? createdAt,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      subcategories: subcategories ?? this.subcategories,
      order: order ?? this.order,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
