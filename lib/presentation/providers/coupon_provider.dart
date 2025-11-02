import 'package:flutter/material.dart';
import '../../data/models/coupon.dart';
import '../../data/services/coupon_service.dart';

class CouponProvider with ChangeNotifier {
  final CouponService _couponService = CouponService();
  Coupon? _appliedCoupon;
  List<Coupon> _coupons = [];
  bool _isLoading = false;

  Coupon? get appliedCoupon => _appliedCoupon;
  List<Coupon> get coupons => _coupons;
  bool get isLoading => _isLoading;
  
  // Get only active coupons for users
  List<Coupon> get activeCoupons => _coupons.where((c) => c.isActive).toList();

  // Load all coupons (for admin)
  Future<void> loadCoupons() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      _coupons = await _couponService.getAllCoupons();
      debugPrint('[CouponProvider] ✅ Loaded ${_coupons.length} coupons');
    } catch (e) {
      debugPrint('[CouponProvider] ❌ Error loading coupons: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Listen to realtime coupon updates
  Stream<List<Coupon>> get couponsStream {
    return _couponService.getCouponsStream();
  }

  Future<String?> applyCoupon(String code, double orderAmount) async {
    try {
      final coupon = await _couponService.getCouponByCode(code);

      if (coupon == null) {
        return 'Mã giảm giá không tồn tại';
      }

      if (!coupon.isActive) {
        if (coupon.status == CouponStatus.expired ||
            DateTime.now().isAfter(coupon.endDate)) {
          return 'Mã giảm giá đã hết hạn';
        }
        if (coupon.usageLimit != null &&
            coupon.usedCount >= coupon.usageLimit!) {
          return 'Mã giảm giá đã hết lượt sử dụng';
        }
        return 'Mã giảm giá không khả dụng';
      }

      if (!coupon.canBeUsedForOrder(orderAmount)) {
        if (coupon.minOrderAmount != null) {
          return 'Đơn hàng tối thiểu ${coupon.minOrderAmount!.toInt()}₫ để sử dụng mã này';
        }
        return 'Không thể áp dụng mã giảm giá cho đơn hàng này';
      }

      _appliedCoupon = coupon;
      notifyListeners();
      return null;
    } catch (e) {
      return 'Lỗi khi áp dụng mã giảm giá';
    }
  }

  void removeCoupon() {
    _appliedCoupon = null;
    notifyListeners();
  }

  double getDiscount(double orderAmount) {
    if (_appliedCoupon == null) return 0;
    return _appliedCoupon!.calculateDiscount(orderAmount);
  }

  Future<void> useCoupon() async {
    if (_appliedCoupon?.id != null) {
      await _couponService.incrementUsedCount(_appliedCoupon!.id!);
      _appliedCoupon = null;
      notifyListeners();
    }
  }

  void clear() {
    _appliedCoupon = null;
    notifyListeners();
  }
}
