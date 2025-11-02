import 'package:flutter/material.dart';
import '../../data/services/admin_service.dart';
import '../../data/models/user_role.dart';

/// Provider quản lý user role và permissions
class RoleProvider with ChangeNotifier {
  final AdminService _adminService = AdminService();

  UserRole _currentRole = UserRole.user;
  bool _isLoading = false;

  UserRole get currentRole => _currentRole;
  bool get isAdmin => _currentRole.isAdmin;
  bool get isUser => _currentRole.isUser;
  bool get isLoading => _isLoading;

  RoleProvider() {
    // Auto-load role khi khởi tạo
    loadCurrentUserRole();
  }

  /// Load role của user hiện tại
  Future<void> loadCurrentUserRole() async {
    _isLoading = true;
    notifyListeners();

    try {
      _currentRole = await _adminService.getCurrentUserRole();
      debugPrint('[RoleProvider] Current role: $_currentRole');
    } catch (e) {
      debugPrint('[RoleProvider] Error loading role: $e');
      _currentRole = UserRole.user;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Listen to role changes (realtime)
  void listenToRoleChanges() {
    _adminService.currentUserRoleStream().listen((role) {
      if (_currentRole != role) {
        _currentRole = role;
        debugPrint('[RoleProvider] Role changed to: $_currentRole');
        notifyListeners();
      }
    });
  }

  /// Check admin permission
  Future<bool> checkAdminPermission() async {
    return await _adminService.isCurrentUserAdmin();
  }

  /// Set role cho user khác (admin only)
  Future<bool> setUserRole(String uid, UserRole role) async {
    return await _adminService.setUserRole(uid, role);
  }

  /// Clear role khi logout
  void clearRole() {
    _currentRole = UserRole.user;
    notifyListeners();
  }
}
