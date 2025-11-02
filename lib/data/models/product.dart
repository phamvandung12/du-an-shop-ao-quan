// lib/models/product.dart
import 'package:flutter/material.dart';

/// Nhóm tên danh mục chính
class Categories {
  static const String ao = 'Áo';
  static const String quan = 'Quần';
}

/// Nhóm danh mục con cho Áo
class AoSubs {
  static const String tee = 'Tee';
  static const String polo = 'Polo';
  static const String tanktop = 'Tanktop';
  static const String longSleeve = 'Long-Sleeve';

  static const List<String> all = [tee, polo, tanktop, longSleeve];
}

/// Nhóm danh mục con cho Quần
class QuanSubs {
  static const String short = 'Quần short';
  static const String longPants = 'Quần dài';

  static const List<String> all = [short, longPants];
}

/// Model sản phẩm
class Product {
  final String id;
  final String image;
  final String title;
  final String description;
  final int price;
  final List<String> availableSizes;
  final Map<String, int> inventory;
  final Color color;

  final String? category;
  final String? subcategory;

  const Product({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
    required this.price,
    required this.availableSizes,
    this.inventory = const {},
    required this.color,
    this.category,
    this.subcategory,
  });

  factory Product.fromJson(Map<String, dynamic> json, String docId) {
    final inventoryData = json['inventory'] as Map<String, dynamic>?;
    final Map<String, int> inventory = {};
    
    if (inventoryData != null) {
      inventoryData.forEach((key, value) {
        inventory[key] = (value as num).toInt();
      });
    }

    return Product(
      id: docId,
      image: json['image'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: json['price'] as int? ?? 0,
      availableSizes: List<String>.from(json['availableSizes'] as List? ?? []),
      inventory: inventory,
      color: Color(json['color'] as int? ?? 0xFF000000),
      category: json['category'] as String?,
      subcategory: json['subcategory'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image': image,
      'title': title,
      'description': description,
      'price': price,
      'availableSizes': availableSizes,
      'inventory': inventory,
      'color': color.r.toInt() << 24 | color.g.toInt() << 16 | color.b.toInt() << 8 | color.a.toInt(),
      'category': category,
      'subcategory': subcategory,
    };
  }

  Product copyWith({
    String? id,
    String? image,
    String? title,
    String? description,
    int? price,
    List<String>? availableSizes,
    Map<String, int>? inventory,
    Color? color,
    String? category,
    String? subcategory,
  }) {
    return Product(
      id: id ?? this.id,
      image: image ?? this.image,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      availableSizes: availableSizes ?? this.availableSizes,
      inventory: inventory ?? this.inventory,
      color: color ?? this.color,
      category: category ?? this.category,
      subcategory: subcategory ?? this.subcategory,
    );
  }

  int getStockForSize(String size) {
    return inventory[size] ?? 0;
  }

  bool isAvailableForSize(String size) {
    return getStockForSize(size) > 0;
  }

  int getTotalStock() {
    return inventory.values.fold(0, (sum, qty) => sum + qty);
  }
}

/// All product data is managed in Firestore via ProductProvider
/// Images are stored on Cloudinary
