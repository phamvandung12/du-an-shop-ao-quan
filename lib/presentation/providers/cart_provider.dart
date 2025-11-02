import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:shopquanaohd/data/models/product.dart' as m;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class CartItem {
  final m.Product product;
  final String size;
  int qty;

  CartItem({required this.product, required this.size, this.qty = 1});

  double get lineTotal => product.price * qty.toDouble();
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _sub;
  Timer? _saveTimer;

  Map<String, CartItem> get items => _items;

  String _keyOf(m.Product p, String size) => '${p.id}::$size';

  int get totalCount => _items.values.fold(0, (s, it) => s + it.qty);
  double get totalAmount => _items.values.fold(0.0, (s, it) => s + it.lineTotal);

  void add(m.Product p, String size, {int qty = 1}) {
    final k = _keyOf(p, size);
    final availableStock = p.getStockForSize(size);
    
    if (_items.containsKey(k)) {
      final newQty = _items[k]!.qty + qty;
      if (newQty > availableStock) {
        _items[k]!.qty = availableStock;
      } else {
        _items[k]!.qty = newQty;
      }
    } else {
      if (qty > availableStock) {
        qty = availableStock;
      }
      _items[k] = CartItem(product: p, size: size, qty: qty);
    }
    notifyListeners();
    _maybeSave();
  }

  void remove(String key) {
    _items.remove(key);
    notifyListeners();
    _maybeSave();
  }

  void changeQty(String key, int qty) {
    if (!_items.containsKey(key)) return;

    if (qty <= 0) {
      _items.remove(key);
    } else {
      final item = _items[key]!;
      final availableStock = item.product.getStockForSize(item.size);
      
      if (qty > availableStock) {
        item.qty = availableStock;
      } else {
        item.qty = qty;
      }
    }
    notifyListeners();
    _maybeSave();
  }

  bool canAddMore(String key) {
    if (!_items.containsKey(key)) return true;
    
    final item = _items[key]!;
    final availableStock = item.product.getStockForSize(item.size);
    return item.qty < availableStock;
  }

  int getMaxQuantity(m.Product product, String size) {
    return product.getStockForSize(size);
  }


  void clear() {
    _items.clear();
    notifyListeners();
    _maybeSave();
  }

  Future<void> saveForUser(String uid) async {
    final map = <String, dynamic>{};
    _items.forEach((k, it) {
      map[k] = {'productId': it.product.id, 'size': it.size, 'qty': it.qty};
    });
    try {
      debugPrint('[CartProvider] saving ${map.length} items for user=$uid');
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('prefs')
          .doc('cart')
          .set({'items': map});
      debugPrint('[CartProvider] save complete for user=$uid');
    } catch (e) {
      if (kDebugMode) debugPrint('Failed to save cart: $e');
    }
  }

  Future<void> loadForUser(String uid, List<m.Product> firestoreProducts) async {
    try {
      debugPrint('[CartProvider] loading cart for user=$uid');
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('prefs')
          .doc('cart')
          .get();
      if (!doc.exists) return;
      final data = doc.data();
      if (data == null) return;
      final Map<String, dynamic> items = Map<String, dynamic>.from(data['items'] ?? {});
      _items.clear();
      items.forEach((k, v) {
        try {
          final map = Map<String, dynamic>.from(v as Map);
          final pid = map['productId'] as String;
          final size = map['size'] as String;
          final qty = (map['qty'] as num).toInt();
          
          final proList = firestoreProducts.where((p) => p.id == pid).toList();
          if (proList.isNotEmpty) {
            _items[k] = CartItem(product: proList.first, size: size, qty: qty);
          }
        } catch (_) {}
      });
      notifyListeners();
      debugPrint('[CartProvider] loaded ${_items.length} items for user=$uid');
    } catch (e) {
      if (kDebugMode) debugPrint('Failed to load cart: $e');
    }
  }

  void _maybeSave() {
    final uid = fb.FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      _saveLocalCache();
      _saveTimer?.cancel();
      _saveTimer = Timer(const Duration(seconds: 2), () => saveForUser(uid));
    }
  }

  Future<void> _saveLocalCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final map = <String, dynamic>{};
      _items.forEach((k, it) {
        map[k] = {'productId': it.product.id, 'size': it.size, 'qty': it.qty};
      });
      prefs.setString('cart_cache', jsonEncode(map));
      if (kDebugMode) debugPrint('[CartProvider] local cache saved (${map.length})');
    } catch (e) {
      if (kDebugMode) debugPrint('[CartProvider] cache save failed: $e');
    }
  }

  /// Local cache không còn sử dụng - tất cả dữ liệu load từ Firestore
  @Deprecated('Use loadForUser instead')
  Future<void> loadLocalCache() async {
    // Deprecated - không làm gì
  }

  void startListeningForUser(String uid) {
    stopListening();
    _sub = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('prefs')
        .doc('cart')
        .snapshots()
        .listen((doc) {
      try {
        final data = doc.data();
        if (data == null) {
          _items.clear();
          notifyListeners();
          return;
        }
        final Map<String, dynamic> items = Map<String, dynamic>.from(data['items'] ?? {});
        _items.clear();
        
        // Load products từ Firestore cho real-time sync
        items.forEach((k, v) async {
          try {
            final map = Map<String, dynamic>.from(v as Map);
            final pid = map['productId'] as String;
            final size = map['size'] as String;
            final qty = (map['qty'] as num).toInt();
            
            // Fetch product từ Firestore
            final productDoc = await FirebaseFirestore.instance
                .collection('products')
                .doc(pid)
                .get();
            
            if (productDoc.exists) {
              final product = m.Product.fromJson(
                productDoc.data()!,
                productDoc.id,
              );
              _items[k] = CartItem(product: product, size: size, qty: qty);
              notifyListeners();
            }
          } catch (_) {}
        });
        notifyListeners();
        if (kDebugMode) debugPrint('[CartProvider] realtime update: ${_items.length} items');
      } catch (e) {
        if (kDebugMode) debugPrint('[CartProvider] realtime parse error: $e');
      }
    });
  }

  void stopListening() {
    _sub?.cancel();
    _sub = null;
  }
}
