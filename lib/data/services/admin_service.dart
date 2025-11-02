import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../models/user_role.dart';

/// Service quản lý roles và permissions
class AdminService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// Lấy role của user hiện tại
  Future<UserRole> getCurrentUserRole() async {
    final user = _auth.currentUser;
    if (user == null) return UserRole.user;

    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      
      if (!doc.exists) {
        // User mới -> tạo document với role default = user
        await _createUserDocument(user.uid, UserRole.user);
        return UserRole.user;
      }

      final role = doc.data()?['role'] as String?;
      return UserRole.fromString(role);
    } catch (e) {
      debugPrint('[AdminService] Error getting role: $e');
      return UserRole.user;
    }
  }

  /// Lấy role của user bất kỳ (by uid)
  Future<UserRole> getUserRole(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      
      if (!doc.exists) {
        return UserRole.user;
      }

      final role = doc.data()?['role'] as String?;
      return UserRole.fromString(role);
    } catch (e) {
      debugPrint('[AdminService] Error getting role for $uid: $e');
      return UserRole.user;
    }
  }

  /// Check xem user hiện tại có phải admin không
  Future<bool> isCurrentUserAdmin() async {
    final role = await getCurrentUserRole();
    return role.isAdmin;
  }

  /// Set role cho user (chỉ admin mới được gọi)
  Future<bool> setUserRole(String uid, UserRole role) async {
    // Check quyền admin
    final isAdmin = await isCurrentUserAdmin();
    if (!isAdmin) {
      debugPrint('[AdminService] Permission denied: not admin');
      return false;
    }

    try {
      await _firestore.collection('users').doc(uid).set({
        'role': role.toString(),
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      
      debugPrint('[AdminService] Set role=$role for uid=$uid');
      return true;
    } catch (e) {
      debugPrint('[AdminService] Error setting role: $e');
      return false;
    }
  }

  /// Tạo document cho user mới
  Future<void> _createUserDocument(String uid, UserRole role) async {
    try {
      await _firestore.collection('users').doc(uid).set({
        'role': role.toString(),
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
      
      debugPrint('[AdminService] Created user document: uid=$uid, role=$role');
    } catch (e) {
      debugPrint('[AdminService] Error creating user document: $e');
    }
  }

  /// Stream role của user hiện tại (realtime)
  Stream<UserRole> currentUserRoleStream() {
    final user = _auth.currentUser;
    if (user == null) {
      return Stream.value(UserRole.user);
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .snapshots()
        .map((doc) {
      if (!doc.exists) {
        return UserRole.user;
      }
      final role = doc.data()?['role'] as String?;
      return UserRole.fromString(role);
    }).handleError((error) {
      debugPrint('[AdminService] Stream error: $error');
      return UserRole.user;
    });
  }

  /// Lấy danh sách tất cả users với roles (dành cho admin panel)
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    final isAdmin = await isCurrentUserAdmin();
    if (!isAdmin) {
      debugPrint('[AdminService] Permission denied: not admin');
      return [];
    }

    try {
      final snapshot = await _firestore.collection('users').get();
      return snapshot.docs.map((doc) {
        final data = doc.data();
        return {
          'uid': doc.id,
          'role': UserRole.fromString(data['role'] as String?),
          'createdAt': data['createdAt'],
          'updatedAt': data['updatedAt'],
        };
      }).toList();
    } catch (e) {
      debugPrint('[AdminService] Error getting all users: $e');
      return [];
    }
  }
}
