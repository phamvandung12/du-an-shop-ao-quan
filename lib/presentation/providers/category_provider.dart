import 'package:flutter/material.dart';
import '../../data/models/category.dart';
import '../../data/services/category_service.dart';

/// Provider quản lý danh mục sản phẩm
class CategoryProvider extends ChangeNotifier {
  final CategoryService _categoryService = CategoryService();

  List<Category> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load categories
  Future<void> loadCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _categories = await _categoryService.getCategories();
      debugPrint('[CategoryProvider] ✅ Loaded ${_categories.length} categories');
      for (var cat in _categories) {
        debugPrint('  - ${cat.name} (${cat.subcategories.length} subcategories)');
      }
    } catch (e) {
      _error = e.toString();
      debugPrint('[CategoryProvider] ❌ Error loading categories: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Listen to categories stream
  Stream<List<Category>> get categoriesStream {
    return _categoryService.getCategoriesStream();
  }

  // Add new category
  Future<bool> addCategory(String name) async {
    try {
      final category = Category(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        subcategories: [],
        order: _categories.length + 1,
      );

      final success = await _categoryService.addCategory(category);
      if (success) {
        await loadCategories();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Update category name
  Future<bool> updateCategoryName(String categoryId, String newName) async {
    try {
      final category = _categories.firstWhere((c) => c.id == categoryId);
      final updated = category.copyWith(name: newName);
      
      final success = await _categoryService.updateCategory(updated);
      if (success) {
        await loadCategories();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Delete category
  Future<bool> deleteCategory(String categoryId) async {
    try {
      final success = await _categoryService.deleteCategory(categoryId);
      if (success) {
        await loadCategories();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Add subcategory
  Future<bool> addSubcategory(String categoryId, String subcategory) async {
    try {
      final success = await _categoryService.addSubcategory(categoryId, subcategory);
      if (success) {
        await loadCategories();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Remove subcategory
  Future<bool> removeSubcategory(String categoryId, String subcategory) async {
    try {
      final success = await _categoryService.removeSubcategory(categoryId, subcategory);
      if (success) {
        await loadCategories();
      }
      return success;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Initialize default categories
  Future<void> initializeDefaultCategories() async {
    await _categoryService.initializeDefaultCategories();
    await loadCategories();
  }

  // Get category names for dropdown
  List<String> getCategoryNames() {
    return _categories.map((c) => c.name).toList();
  }

  // Get subcategories by category name
  List<String> getSubcategories(String categoryName) {
    try {
      return _categories
          .firstWhere((c) => c.name == categoryName)
          .subcategories;
    } catch (e) {
      return [];
    }
  }
}
