import 'package:flutter/foundation.dart';
import '../../data/models/product.dart';
import '../../data/services/product_service.dart';

/// Provider quản lý products state
class ProductProvider with ChangeNotifier {
  final ProductService _service = ProductService();

  List<Product> _products = [];
  bool _isLoading = false;
  String? _error;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProductProvider() {
    _initialize();
  }

  /// Initialize and listen to real-time updates
  Future<void> _initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Start listening to real-time updates
      _listenToProducts();
      
      // Load products once
      await loadProducts();
      
    } catch (e) {
      _error = 'Initialization failed: $e';
      debugPrint('[ProductProvider] $_error');
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load tất cả sản phẩm từ Firestore
  Future<void> loadProducts() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _products = await _service.getAllProducts();
      _error = null;
      debugPrint('[ProductProvider] ✅ Loaded ${_products.length} products');
    } catch (e) {
      _error = 'Failed to load products: $e';
      debugPrint('[ProductProvider] $_error');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Lắng nghe real-time updates từ Firestore (private method)
  void _listenToProducts() {
    debugPrint('[ProductProvider] 👂 Listening to real-time product updates...');
    
    _service.productsStream().listen(
      (products) {
        _products = products;
        _error = null;
        _isLoading = false;
        notifyListeners();
        debugPrint('[ProductProvider] 🔄 Real-time update: ${products.length} products');
      },
      onError: (error) {
        _error = 'Stream error: $error';
        debugPrint('[ProductProvider] $_error');
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  /// Lọc products theo category
  List<Product> getByCategory(String category) {
    return _products.where((p) => p.category == category).toList();
  }

  /// Lọc products theo subcategory
  List<Product> getBySubcategory(String category, String subcategory) {
    return _products
        .where((p) => p.category == category && p.subcategory == subcategory)
        .toList();
  }

  /// Lấy product theo ID
  Product? getById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Thêm sản phẩm mới
  Future<bool> addProduct(Product product) async {
    try {
      final id = await _service.addProduct(product);
      if (id != null) {
        await loadProducts(); // Reload để có product với ID mới
        return true;
      }
      return false;
    } catch (e) {
      _error = 'Failed to add product: $e';
      debugPrint('[ProductProvider] $_error');
      notifyListeners();
      return false;
    }
  }

  /// Cập nhật sản phẩm
  Future<bool> updateProduct(String id, Product product) async {
    try {
      final success = await _service.updateProduct(id, product);
      if (success) {
        await loadProducts();
      }
      return success;
    } catch (e) {
      _error = 'Failed to update product: $e';
      debugPrint('[ProductProvider] $_error');
      notifyListeners();
      return false;
    }
  }

  /// Xóa sản phẩm
  Future<bool> deleteProduct(String id) async {
    try {
      final success = await _service.deleteProduct(id);
      if (success) {
        _products.removeWhere((p) => p.id == id);
        notifyListeners();
      }
      return success;
    } catch (e) {
      _error = 'Failed to delete product: $e';
      debugPrint('[ProductProvider] $_error');
      notifyListeners();
      return false;
    }
  }

}
