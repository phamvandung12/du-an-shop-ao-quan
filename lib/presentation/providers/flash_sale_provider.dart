import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../data/models/flash_sale.dart';
import '../../data/services/flash_sale_service.dart';

/// Provider quản lý Flash Sale state
class FlashSaleProvider with ChangeNotifier {
  final FlashSaleService _service = FlashSaleService();
  
  FlashSale? _flashSale;
  StreamSubscription? _subscription;
  Timer? _countdownTimer;

  // Getters
  FlashSale? get flashSale => _flashSale;
  bool get isFlashSaleActive => _flashSale?.isRunning ?? false;
  Duration get remainingTime => _flashSale?.remainingTime ?? Duration.zero;
  String get remainingTimeFormatted => _flashSale?.remainingTimeFormatted ?? '00:00:00';

  FlashSaleProvider() {
    listenToFlashSale();
    startCountdownTimer();
  }

  /// Initialize Flash Sale if not exists (admin only)
  Future<void> initializeIfNeeded() async {
    await _service.initializeFlashSale();
  }

  /// Listen to Flash Sale changes (real-time)
  void listenToFlashSale() {
    _subscription?.cancel();
    _subscription = _service.flashSaleStream().listen(
      (flashSale) {
        _flashSale = flashSale;
        notifyListeners();
      },
      onError: (e) => debugPrint('Error in Flash Sale stream: $e'),
    );
  }

  /// Start countdown timer for UI updates
  void startCountdownTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_flashSale?.isRunning == true) notifyListeners();
    });
  }

  /// Check if product is eligible for Flash Sale
  bool isProductEligible(num productPrice) {
    return _flashSale?.isEligible(productPrice) ?? false;
  }

  /// Calculate discounted price for product
  int calculateDiscountedPrice(num originalPrice) {
    return _flashSale?.calculateDiscountedPrice(originalPrice) ?? originalPrice.round();
  }

  /// Save Flash Sale configuration (Admin only)
  Future<void> saveFlashSale(FlashSale flashSale) async {
    await _service.saveFlashSale(flashSale);
  }

  /// Toggle Flash Sale enabled state (Admin only)
  Future<void> toggleFlashSale(bool isEnabled) async {
    await _service.toggleFlashSale(isEnabled);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _countdownTimer?.cancel();
    super.dispose();
  }
}
