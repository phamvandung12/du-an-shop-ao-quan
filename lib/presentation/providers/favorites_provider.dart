import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:shopquanaohd/data/models/product.dart' as m;
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _ids = {}; // ✅ Đổi từ Set<int> sang Set<String>
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _sub;
  Timer? _saveTimer;

  bool isFavorite(String id) => _ids.contains(id); // ✅ Đổi parameter type

  List<m.Product> favorites(List<m.Product> all) =>
      all.where((p) => _ids.contains(p.id)).toList();

  void toggle(m.Product p) {
    if (_ids.contains(p.id)) {
      _ids.remove(p.id);
    } else {
      _ids.add(p.id);
    }
    notifyListeners();
    _saveLocalCache();
    _saveTimer?.cancel();
    final uid = fb.FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) _saveTimer = Timer(const Duration(seconds: 2), () => saveForUser(uid));
  }

  void clear() {
    _ids.clear();
    notifyListeners();
    _saveLocalCache();
    _saveTimer?.cancel();
    final uid = fb.FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) _saveTimer = Timer(const Duration(seconds: 2), () => saveForUser(uid));
  }

  Future<void> saveForUser(String uid) async {
    try {
      debugPrint('[FavoritesProvider] saving ${_ids.length} ids for user=$uid');
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('prefs')
          .doc('favorites')
          .set({'ids': _ids.toList()});
      debugPrint('[FavoritesProvider] save complete for user=$uid');
    } catch (e) {
      if (kDebugMode) debugPrint('Failed to save favorites: $e');
    }
  }

  Future<void> loadForUser(String uid) async {
    try {
      debugPrint('[FavoritesProvider] loading favorites for user=$uid');
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('prefs')
          .doc('favorites')
          .get();
      if (!doc.exists) return;
      final data = doc.data();
      if (data == null) return;
      final list = List<String>.from((data['ids'] ?? []) as List); // ✅ Đổi từ List<int> sang List<String>
      _ids.clear();
      _ids.addAll(list);
      notifyListeners();
      debugPrint('[FavoritesProvider] loaded ${_ids.length} ids for user=$uid');
    } catch (e) {
      if (kDebugMode) debugPrint('Failed to load favorites: $e');
    }
  }

  Future<void> _saveLocalCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('favorites_cache', jsonEncode(_ids.toList()));
      if (kDebugMode) debugPrint('[FavoritesProvider] local cache saved (${_ids.length})');
    } catch (e) {
      if (kDebugMode) debugPrint('[FavoritesProvider] cache save failed: $e');
    }
  }

  Future<void> loadLocalCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final s = prefs.getString('favorites_cache');
      if (s == null) return;
      final list = List<String>.from(jsonDecode(s) as List); // ✅ Đổi từ List<int> sang List<String>
      _ids.clear();
      _ids.addAll(list);
      notifyListeners();
      if (kDebugMode) debugPrint('[FavoritesProvider] loaded local cache ${_ids.length}');
    } catch (e) {
      if (kDebugMode) debugPrint('[FavoritesProvider] load cache failed: $e');
    }
  }

  /// realtime listener
  void startListeningForUser(String uid) {
    stopListening();
    _sub = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('prefs')
        .doc('favorites')
        .snapshots()
        .listen((doc) {
      final data = doc.data();
      if (data == null) {
        _ids.clear();
        notifyListeners();
        return;
      }
      try {
        final list = List<String>.from((data['ids'] ?? []) as List); // ✅ Đổi từ List<int> sang List<String>
        _ids.clear();
        _ids.addAll(list);
        notifyListeners();
        if (kDebugMode) debugPrint('[FavoritesProvider] realtime loaded ${_ids.length}');
      } catch (e) {
        if (kDebugMode) debugPrint('[FavoritesProvider] realtime parse error: $e');
      }
    });
  }

  void stopListening() {
    _sub?.cancel();
    _sub = null;
  }

  // no leftover helpers
}

