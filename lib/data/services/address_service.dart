import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/address.dart';

/// Service quản lý địa chỉ nhận hàng
class AddressService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get addresses subcollection for specific user
  CollectionReference _addressesCollection(String userId) =>
      _firestore.collection('users').doc(userId).collection('addresses');

  /// Get addresses stream for user
  Stream<List<Address>> getAddressesStream(String userId) {
    return _addressesCollection(userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      final addresses = snapshot.docs.map((doc) {
        return Address.fromJson(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
      
      // Sort in memory: default first, then by createdAt
      addresses.sort((a, b) {
        if (a.isDefault && !b.isDefault) return -1;
        if (!a.isDefault && b.isDefault) return 1;
        return b.createdAt.compareTo(a.createdAt);
      });
      
      return addresses;
    });
  }

  /// Get all addresses for user
  Future<List<Address>> getAddresses(String userId) async {
    final snapshot = await _addressesCollection(userId)
        .orderBy('createdAt', descending: true)
        .get();

    final addresses = snapshot.docs.map((doc) {
      return Address.fromJson(
        doc.data() as Map<String, dynamic>,
        doc.id,
      );
    }).toList();
    
    // Sort in memory: default first, then by createdAt
    addresses.sort((a, b) {
      if (a.isDefault && !b.isDefault) return -1;
      if (!a.isDefault && b.isDefault) return 1;
      return b.createdAt.compareTo(a.createdAt);
    });
    
    return addresses;
  }

  /// Get default address
  Future<Address?> getDefaultAddress(String userId) async {
    final snapshot = await _addressesCollection(userId)
        .where('isDefault', isEqualTo: true)
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) {
      return null;
    }

    return Address.fromJson(
      snapshot.docs.first.data() as Map<String, dynamic>,
      snapshot.docs.first.id,
    );
  }

  /// Add new address
  Future<String> addAddress(Address address) async {
    // If this is default address, unset other defaults
    if (address.isDefault) {
      await _unsetAllDefaults(address.userId);
    }

    final docRef = await _addressesCollection(address.userId).add(address.toJson());
    return docRef.id;
  }

  /// Update address
  Future<void> updateAddress(Address address) async {
    // If this is default address, unset other defaults
    if (address.isDefault) {
      await _unsetAllDefaults(address.userId);
    }

    await _addressesCollection(address.userId).doc(address.id).update(address.toJson());
  }

  /// Delete address
  Future<void> deleteAddress(String userId, String addressId) async {
    await _addressesCollection(userId).doc(addressId).delete();
  }

  /// Set address as default
  Future<void> setDefaultAddress(String userId, String addressId) async {
    // Unset all defaults first
    await _unsetAllDefaults(userId);

    // Set this address as default
    await _addressesCollection(userId).doc(addressId).update({
      'isDefault': true,
    });
  }

  /// Unset all default addresses for user
  Future<void> _unsetAllDefaults(String userId) async {
    final snapshot = await _addressesCollection(userId)
        .where('isDefault', isEqualTo: true)
        .get();

    final batch = _firestore.batch();
    for (var doc in snapshot.docs) {
      batch.update(doc.reference, {'isDefault': false});
    }
    await batch.commit();
  }

  /// Get address by ID
  Future<Address?> getAddressById(String userId, String addressId) async {
    final doc = await _addressesCollection(userId).doc(addressId).get();
    if (!doc.exists) {
      return null;
    }
    return Address.fromJson(
      doc.data() as Map<String, dynamic>,
      doc.id,
    );
  }
}
