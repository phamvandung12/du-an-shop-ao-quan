import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' hide Category;
import '../models/category.dart';

/// Service quản lý danh mục sản phẩm với Firestore
class CategoryService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'categories';

  // Get all categories stream
  Stream<List<Category>> getCategoriesStream() {
    return _firestore
        .collection(_collection)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Category.fromMap(doc.data());
      }).toList();
    });
  }

  // Get all categories (one-time)
  Future<List<Category>> getCategories() async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .orderBy('order')
          .get();

      return snapshot.docs.map((doc) {
        return Category.fromMap(doc.data());
      }).toList();
    } catch (e) {
      debugPrint('Error getting categories: $e');
      return [];
    }
  }

  // Add new category
  Future<bool> addCategory(Category category) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(category.id)
          .set(category.toMap());
      return true;
    } catch (e) {
      debugPrint('Error adding category: $e');
      return false;
    }
  }

  // Update category
  Future<bool> updateCategory(Category category) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(category.id)
          .update(category.toMap());
      return true;
    } catch (e) {
      debugPrint('Error updating category: $e');
      return false;
    }
  }

  // Delete category
  Future<bool> deleteCategory(String categoryId) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(categoryId)
          .delete();
      return true;
    } catch (e) {
      debugPrint('Error deleting category: $e');
      return false;
    }
  }

  // Add subcategory to existing category
  Future<bool> addSubcategory(String categoryId, String subcategory) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(categoryId)
          .update({
        'subcategories': FieldValue.arrayUnion([subcategory])
      });
      return true;
    } catch (e) {
      debugPrint('Error adding subcategory: $e');
      return false;
    }
  }

  // Remove subcategory from category
  Future<bool> removeSubcategory(String categoryId, String subcategory) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(categoryId)
          .update({
        'subcategories': FieldValue.arrayRemove([subcategory])
      });
      return true;
    } catch (e) {
      debugPrint('Error removing subcategory: $e');
      return false;
    }
  }

  // Initialize default categories (run once)
  Future<void> initializeDefaultCategories() async {
    try {
      final snapshot = await _firestore.collection(_collection).get();
      
      // Only initialize if empty
      if (snapshot.docs.isEmpty) {
        final defaultCategories = [
          Category(
            id: 'ao',
            name: 'Áo',
            subcategories: ['Tee', 'Polo', 'Tanktop', 'Long-sleeve'],
            order: 1,
          ),
          Category(
            id: 'quan',
            name: 'Quần',
            subcategories: ['Short', 'Dài'],
            order: 2,
          ),
          Category(
            id: 'phu-kien',
            name: 'Phụ kiện',
            subcategories: ['Nón', 'Túi', 'Tất', 'Dây nịt'],
            order: 3,
          ),
        ];

        for (var category in defaultCategories) {
          await addCategory(category);
        }
      }
    } catch (e) {
      debugPrint('Error initializing categories: $e');
    }
  }
}
