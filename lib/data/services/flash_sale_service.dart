import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/flash_sale.dart';

/// Service quản lý Flash Sale trên Firestore
class FlashSaleService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  CollectionReference get _collection => _firestore.collection('settings');
  static const String _flashSaleDocId = 'flash_sale';

  /// Stream Flash Sale configuration (real-time)
  Stream<FlashSale?> flashSaleStream() {
    return _collection.doc(_flashSaleDocId).snapshots().map((snapshot) {
      if (snapshot.exists) return FlashSale.fromFirestore(snapshot);
      return null;
    });
  }

  /// Save Flash Sale configuration
  Future<void> saveFlashSale(FlashSale flashSale) async {
    await _collection.doc(_flashSaleDocId).set(
      flashSale.copyWith(updatedAt: DateTime.now()).toMap(),
      SetOptions(merge: true),
    );
  }

  /// Toggle Flash Sale enabled state
  Future<void> toggleFlashSale(bool isEnabled) async {
    await _collection.doc(_flashSaleDocId).update({
      'isEnabled': isEnabled,
      'updatedAt': Timestamp.now(),
    });
  }

  /// Initialize Flash Sale with default values
  Future<void> initializeFlashSale() async {
    final doc = await _collection.doc(_flashSaleDocId).get();
    if (!doc.exists) {
      await _collection.doc(_flashSaleDocId).set(FlashSale.createDefault().toMap());
    }
  }
}
