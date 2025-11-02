import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/product.dart';
import 'notification_service.dart';

/// Service để làm việc với Firestore products collection
class ProductService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  static const String _collection = 'products';

  /// Lấy tất cả sản phẩm
  Future<List<Product>> getAllProducts() async {
    try {
      final snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs
          .map((doc) => Product.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('[ProductService] Error getting all products: $e');
      return [];
    }
  }

  /// Stream để lắng nghe thay đổi real-time
  Stream<List<Product>> productsStream() {
    return _firestore.collection(_collection).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromJson(doc.data(), doc.id))
              .toList(),
        );
  }

  /// Lấy sản phẩm theo ID
  Future<Product?> getProductById(String id) async {
    try {
      final doc = await _firestore.collection(_collection).doc(id).get();
      if (doc.exists) {
        return Product.fromJson(doc.data()!, doc.id);
      }
      return null;
    } catch (e) {
      debugPrint('[ProductService] Error getting product $id: $e');
      return null;
    }
  }

  /// Thêm sản phẩm mới
  Future<String?> addProduct(Product product) async {
    try {
      final docRef = await _firestore.collection(_collection).add(product.toJson());
      debugPrint('[ProductService] Added product with ID: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      debugPrint('[ProductService] Error adding product: $e');
      return null;
    }
  }

  /// Cập nhật sản phẩm
  Future<bool> updateProduct(String id, Product product) async {
    try {
      await _firestore.collection(_collection).doc(id).update(product.toJson());
      debugPrint('[ProductService] Updated product $id');
      return true;
    } catch (e) {
      debugPrint('[ProductService] Error updating product $id: $e');
      return false;
    }
  }

  /// Xóa sản phẩm
  Future<bool> deleteProduct(String id) async {
    try {
      await _firestore.collection(_collection).doc(id).delete();
      debugPrint('[ProductService] Deleted product $id');
      return true;
    } catch (e) {
      debugPrint('[ProductService] Error deleting product $id: $e');
      return false;
    }
  }

  /// Lọc sản phẩm theo category
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('category', isEqualTo: category)
          .get();
      return snapshot.docs
          .map((doc) => Product.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('[ProductService] Error getting products by category: $e');
      return [];
    }
  }

  /// Lọc sản phẩm theo subcategory
  Future<List<Product>> getProductsBySubcategory(String category, String subcategory) async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .where('category', isEqualTo: category)
          .where('subcategory', isEqualTo: subcategory)
          .get();
      return snapshot.docs
          .map((doc) => Product.fromJson(doc.data(), doc.id))
          .toList();
    } catch (e) {
      debugPrint('[ProductService] Error getting products by subcategory: $e');
      return [];
    }
  }

  Future<int> count() async {
    try {
      final snapshot = await _firestore.collection(_collection).get();
      return snapshot.docs.length;
    } catch (e) {
      debugPrint('[ProductService] Error counting products: $e');
      return 0;
    }
  }

  Future<bool> decrementInventory(String productId, String size, int quantity) async {
    try {
      final docRef = _firestore.collection(_collection).doc(productId);
      final doc = await docRef.get();
      
      if (!doc.exists) {
        debugPrint('[ProductService] Product $productId not found');
        return false;
      }

      final product = Product.fromJson(doc.data()!, doc.id);
      final currentStock = product.getStockForSize(size);
      
      if (currentStock < quantity) {
        debugPrint('[ProductService] Not enough stock for $productId size $size');
        return false;
      }

      final newInventory = Map<String, int>.from(product.inventory);
      final newStock = currentStock - quantity;
      newInventory[size] = newStock;

      await docRef.update({'inventory': newInventory});
      debugPrint('[ProductService] Decremented inventory: $productId size $size by $quantity');

      final notificationService = NotificationService();
      
      if (newStock == 0) {
        await notificationService.createOutOfStockNotification(
          productId: productId,
          productName: product.title,
          size: size,
        );
      } else if (newStock <= 5) {
        await notificationService.createLowStockNotification(
          productId: productId,
          productName: product.title,
          size: size,
          stock: newStock,
        );
      }

      return true;
    } catch (e) {
      debugPrint('[ProductService] Error decrementing inventory: $e');
      return false;
    }
  }
}
