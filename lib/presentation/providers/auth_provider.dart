import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:flutter/foundation.dart';

/// ✅ AuthProvider – Lớp quản lý trạng thái xác thực người dùng (Firebase Auth)
class AuthProvider extends ChangeNotifier {
  final fb.FirebaseAuth _auth = fb.FirebaseAuth.instance;

  /// Lấy thông tin user hiện tại (null nếu chưa đăng nhập)
  fb.User? get user => _auth.currentUser;

  /// Stream lắng nghe thay đổi trạng thái đăng nhập (đăng nhập / đăng xuất)
  Stream<fb.User?> authStateChanges() => _auth.authStateChanges();

  /// ✅ Đăng ký tài khoản mới (Firebase tự động đăng nhập sau khi tạo thành công)
  Future<fb.UserCredential?> register({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Cập nhật tên hiển thị
      await credential.user?.updateDisplayName(displayName);
      await credential.user?.reload();

      // Force UI update immediately
      notifyListeners();
      debugPrint('✅ [AuthProvider] Register successful, user=${_auth.currentUser?.uid}');
      
      // Firebase sẽ tự emit user mới qua Stream authStateChanges()
      return credential;
    } on fb.FirebaseAuthException catch (e) {
      debugPrint('❌ [AuthProvider] Register failed: ${e.code}');
      rethrow; // ném lại cho UI hiển thị lỗi
    }
  }

  /// ✅ Đăng nhập bằng email + password
  Future<fb.UserCredential?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Reload to ensure currentUser is fresh
      await _auth.currentUser?.reload();
      // Force UI update immediately
      notifyListeners();
      debugPrint('✅ [AuthProvider] SignIn successful, user=${_auth.currentUser?.uid}');
      return credential;
    } on fb.FirebaseAuthException catch (e) {
      debugPrint('❌ [AuthProvider] SignIn failed: ${e.code}');
      rethrow;
    }
  }

  /// ✅ Đăng xuất
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      // Không cần notifyListeners() vì stream sẽ emit null
    } catch (e) {
      debugPrint('⚠️ [AuthProvider] SignOut failed: $e');
    }
  }

  /// ✅ Dọn dẹp tài nguyên khi Provider bị dispose
  @override
  void dispose() {
    debugPrint('[AuthProvider] disposed');
    super.dispose();
  }
}
