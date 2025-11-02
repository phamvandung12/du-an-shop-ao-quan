import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/banner.dart';

class BannerService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'banners';

  /// Get all active banners stream (realtime)
  Stream<List<BannerModel>> getActiveBannersStream() {
    return _firestore
        .collection(_collection)
        .where('isActive', isEqualTo: true)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => BannerModel.fromFirestore(doc)).toList();
    });
  }

  /// Get all banners (for admin)
  Future<List<BannerModel>> getAllBanners() async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .orderBy('order')
          .get();
      return snapshot.docs.map((doc) => BannerModel.fromFirestore(doc)).toList();
    } catch (e) {
      debugPrint('[BannerService] Error getting all banners: $e');
      return [];
    }
  }

  /// Get all banners stream (for admin)
  Stream<List<BannerModel>> getAllBannersStream() {
    debugPrint('[BannerService] 🔄 Setting up getAllBannersStream...');
    return _firestore
        .collection(_collection)
        .orderBy('order')
        .snapshots()
        .map((snapshot) {
      debugPrint('[BannerService] 📥 Snapshot received: ${snapshot.docs.length} documents');
      return snapshot.docs.map((doc) => BannerModel.fromFirestore(doc)).toList();
    });
  }

  /// Add new banner
  Future<String?> addBanner(BannerModel banner) async {
    try {
      final docRef = await _firestore.collection(_collection).add(banner.toFirestore());
      debugPrint('[BannerService] Banner added with ID: ${docRef.id}');
      return docRef.id;
    } catch (e) {
      debugPrint('[BannerService] Error adding banner: $e');
      return null;
    }
  }

  /// Update banner
  Future<bool> updateBanner(String bannerId, BannerModel banner) async {
    try {
      await _firestore
          .collection(_collection)
          .doc(bannerId)
          .update(banner.copyWith(updatedAt: DateTime.now()).toFirestore());
      debugPrint('[BannerService] Banner updated: $bannerId');
      return true;
    } catch (e) {
      debugPrint('[BannerService] Error updating banner: $e');
      return false;
    }
  }

  /// Delete banner
  Future<bool> deleteBanner(String bannerId) async {
    try {
      await _firestore.collection(_collection).doc(bannerId).delete();
      debugPrint('[BannerService] Banner deleted: $bannerId');
      return true;
    } catch (e) {
      debugPrint('[BannerService] Error deleting banner: $e');
      return false;
    }
  }

  /// Toggle banner active status
  Future<bool> toggleBannerStatus(String bannerId, bool isActive) async {
    try {
      await _firestore.collection(_collection).doc(bannerId).update({
        'isActive': isActive,
        'updatedAt': Timestamp.now(),
      });
      debugPrint('[BannerService] Banner status toggled: $bannerId -> $isActive');
      return true;
    } catch (e) {
      debugPrint('[BannerService] Error toggling banner status: $e');
      return false;
    }
  }

  /// Reorder banners
  Future<bool> reorderBanners(List<String> bannerIds) async {
    try {
      final batch = _firestore.batch();
      
      for (int i = 0; i < bannerIds.length; i++) {
        final docRef = _firestore.collection(_collection).doc(bannerIds[i]);
        batch.update(docRef, {
          'order': i,
          'updatedAt': Timestamp.now(),
        });
      }
      
      await batch.commit();
      debugPrint('[BannerService] Banners reordered');
      return true;
    } catch (e) {
      debugPrint('[BannerService] Error reordering banners: $e');
      return false;
    }
  }
}
