import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../data/models/banner.dart';
import '../../data/services/banner_service.dart';

class BannerProvider with ChangeNotifier {
  final BannerService _bannerService = BannerService();
  
  List<BannerModel> _banners = [];
  List<BannerModel> _activeBanners = [];
  bool _isLoading = false;
  String? _error;
  StreamSubscription? _bannersSubscription;

  List<BannerModel> get banners => _banners;
  List<BannerModel> get activeBanners => _activeBanners;
  bool get isLoading => _isLoading;
  String? get error => _error;

  BannerProvider() {
    _listenToActiveBanners();
  }

  /// Listen to active banners (for home page)
  void _listenToActiveBanners() {
    _bannersSubscription?.cancel();
    _bannersSubscription = _bannerService.getActiveBannersStream().listen(
      (banners) {
        _activeBanners = banners;
        notifyListeners();
      },
      onError: (error) {
        _error = 'Error loading banners: $error';
        debugPrint('[BannerProvider] $_error');
        notifyListeners();
      },
    );
  }

  /// Load all banners (for admin)
  Future<void> loadAllBanners() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _banners = await _bannerService.getAllBanners();
      debugPrint('[BannerProvider] ✅ Loaded ${_banners.length} banners');
    } catch (e) {
      _error = 'Error loading banners: $e';
      debugPrint('[BannerProvider] $_error');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Listen to all banners (for admin realtime updates)
  void listenToAllBanners() {
    debugPrint('[BannerProvider] 🔄 Starting to listen to all banners...');
    _bannersSubscription?.cancel();
    _bannersSubscription = _bannerService.getAllBannersStream().listen(
      (banners) {
        debugPrint('[BannerProvider] ✅ Received ${banners.length} banners from stream');
        _banners = banners;
        _isLoading = false;
        notifyListeners();
      },
      onError: (error) {
        _error = 'Error loading banners: $error';
        debugPrint('[BannerProvider] ❌ $_error');
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  /// Add new banner
  Future<bool> addBanner(BannerModel banner) async {
    try {
      final id = await _bannerService.addBanner(banner);
      if (id != null) {
        debugPrint('[BannerProvider] ✅ Banner added successfully');
        return true;
      }
      return false;
    } catch (e) {
      _error = 'Error adding banner: $e';
      debugPrint('[BannerProvider] $_error');
      return false;
    }
  }

  /// Update banner
  Future<bool> updateBanner(String bannerId, BannerModel banner) async {
    try {
      final success = await _bannerService.updateBanner(bannerId, banner);
      if (success) {
        debugPrint('[BannerProvider] ✅ Banner updated successfully');
      }
      return success;
    } catch (e) {
      _error = 'Error updating banner: $e';
      debugPrint('[BannerProvider] $_error');
      return false;
    }
  }

  /// Delete banner
  Future<bool> deleteBanner(String bannerId) async {
    try {
      final success = await _bannerService.deleteBanner(bannerId);
      if (success) {
        debugPrint('[BannerProvider] ✅ Banner deleted successfully');
      }
      return success;
    } catch (e) {
      _error = 'Error deleting banner: $e';
      debugPrint('[BannerProvider] $_error');
      return false;
    }
  }

  /// Toggle banner status
  Future<bool> toggleBannerStatus(String bannerId, bool isActive) async {
    try {
      final success = await _bannerService.toggleBannerStatus(bannerId, isActive);
      if (success) {
        debugPrint('[BannerProvider] ✅ Banner status toggled');
      }
      return success;
    } catch (e) {
      _error = 'Error toggling banner status: $e';
      debugPrint('[BannerProvider] $_error');
      return false;
    }
  }

  /// Reorder banners
  Future<bool> reorderBanners(List<String> bannerIds) async {
    try {
      final success = await _bannerService.reorderBanners(bannerIds);
      if (success) {
        debugPrint('[BannerProvider] ✅ Banners reordered');
      }
      return success;
    } catch (e) {
      _error = 'Error reordering banners: $e';
      debugPrint('[BannerProvider] $_error');
      return false;
    }
  }

  @override
  void dispose() {
    _bannersSubscription?.cancel();
    super.dispose();
  }
}
