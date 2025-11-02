import 'package:flutter/foundation.dart';
import '../../data/models/address.dart';
import '../../data/services/address_service.dart';

/// Provider quản lý địa chỉ
class AddressProvider with ChangeNotifier {
  final AddressService _addressService = AddressService();

  List<Address> _addresses = [];
  Address? _selectedAddress;
  bool _isLoading = false;
  String? _error;

  List<Address> get addresses => _addresses;
  Address? get selectedAddress => _selectedAddress;
  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Get default address
  Address? get defaultAddress {
    try {
      return _addresses.firstWhere((addr) => addr.isDefault);
    } catch (e) {
      return null;
    }
  }

  /// Has any address
  bool get hasAddresses => _addresses.isNotEmpty;

  /// Load addresses for user
  Future<void> loadAddresses(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _addresses = await _addressService.getAddresses(userId);
      
      // Auto-select default or first address
      if (_selectedAddress == null && _addresses.isNotEmpty) {
        _selectedAddress = defaultAddress ?? _addresses.first;
      }

      _error = null;
    } catch (e) {
      _error = e.toString();
      _addresses = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Listen to addresses stream
  void listenToAddresses(String userId) {
    _addressService.getAddressesStream(userId).listen(
      (addresses) {
        _addresses = addresses;
        
        // Update selected address if it was modified
        if (_selectedAddress != null) {
          try {
            _selectedAddress = addresses.firstWhere(
              (addr) => addr.id == _selectedAddress!.id,
            );
          } catch (e) {
            // Selected address was deleted, select default or first
            _selectedAddress = defaultAddress ?? addresses.firstOrNull;
          }
        } else if (addresses.isNotEmpty) {
          // Auto-select default or first address
          _selectedAddress = defaultAddress ?? addresses.first;
        }

        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        notifyListeners();
      },
    );
  }

  /// Add new address
  Future<bool> addAddress(Address address) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final id = await _addressService.addAddress(address);
      
      // Don't manually update _addresses here - let the stream handle it
      // Just set as selected if it's default
      if (address.isDefault) {
        _selectedAddress = address.copyWith(id: id);
      }

      _error = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Update address
  Future<bool> updateAddress(Address address) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _addressService.updateAddress(address);
      
      // Don't manually update _addresses here - let the stream handle it
      // Just update selected address if it was the one being edited
      if (_selectedAddress?.id == address.id) {
        _selectedAddress = address;
      }

      _error = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Delete address
  Future<bool> deleteAddress(String userId, String addressId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _addressService.deleteAddress(userId, addressId);
      
      // Don't manually update _addresses here - let the stream handle it
      // Just clear selected address if it was deleted
      if (_selectedAddress?.id == addressId) {
        _selectedAddress = null;
      }

      _error = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Set default address
  Future<bool> setDefaultAddress(String userId, String addressId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _addressService.setDefaultAddress(userId, addressId);
      
      // Don't manually update _addresses here - let the stream handle it

      _error = null;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Select address for checkout
  void selectAddress(Address address) {
    _selectedAddress = address;
    notifyListeners();
  }

  /// Clear selected address
  void clearSelectedAddress() {
    _selectedAddress = null;
    notifyListeners();
  }

  /// Clear all data
  void clear() {
    _addresses = [];
    _selectedAddress = null;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
