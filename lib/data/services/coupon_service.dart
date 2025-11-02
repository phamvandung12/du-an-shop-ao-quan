import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/coupon.dart';

class CouponService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'coupons';

  Future<void> createCoupon(Coupon coupon) async {
    await _firestore.collection(_collection).add(coupon.toFirestore());
  }

  Future<void> updateCoupon(String couponId, Coupon coupon) async {
    await _firestore
        .collection(_collection)
        .doc(couponId)
        .update(coupon.copyWith(updatedAt: DateTime.now()).toFirestore());
  }

  Future<void> deleteCoupon(String couponId) async {
    await _firestore.collection(_collection).doc(couponId).delete();
  }

  Future<void> updateCouponStatus(String couponId, CouponStatus status) async {
    await _firestore.collection(_collection).doc(couponId).update({
      'status': status.toString().split('.').last,
      'updatedAt': Timestamp.now(),
    });
  }

  Future<void> incrementUsedCount(String couponId) async {
    await _firestore.collection(_collection).doc(couponId).update({
      'usedCount': FieldValue.increment(1),
      'updatedAt': Timestamp.now(),
    });
  }

  // Get all coupons (one-time)
  Future<List<Coupon>> getAllCoupons() async {
    try {
      final snapshot = await _firestore
          .collection(_collection)
          .orderBy('createdAt', descending: true)
          .get();
      return snapshot.docs.map((doc) => Coupon.fromFirestore(doc)).toList();
    } catch (e) {
      debugPrint('[CouponService] Error getting all coupons: $e');
      return [];
    }
  }

  // Stream all coupons (realtime)
  Stream<List<Coupon>> getAllCouponsStream() {
    return _firestore
        .collection(_collection)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Coupon.fromFirestore(doc)).toList());
  }

  // Alias for getAllCouponsStream
  Stream<List<Coupon>> getCouponsStream() {
    return getAllCouponsStream();
  }

  Stream<List<Coupon>> getActiveCouponsStream() {
    return _firestore
        .collection(_collection)
        .where('status', isEqualTo: 'active')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Coupon.fromFirestore(doc)).toList());
  }

  Future<Coupon?> getCouponByCode(String code) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('code', isEqualTo: code.toUpperCase())
        .limit(1)
        .get();

    if (querySnapshot.docs.isEmpty) {
      return null;
    }

    return Coupon.fromFirestore(querySnapshot.docs.first);
  }

  Future<bool> isCouponCodeUnique(String code, {String? excludeId}) async {
    final querySnapshot = await _firestore
        .collection(_collection)
        .where('code', isEqualTo: code.toUpperCase())
        .get();

    if (querySnapshot.docs.isEmpty) return true;
    if (excludeId != null && querySnapshot.docs.first.id == excludeId) {
      return true;
    }
    return false;
  }
}
