import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopquanaohd/presentation/providers/user_provider.dart';
import 'package:shopquanaohd/presentation/providers/auth_provider.dart';
import 'package:shopquanaohd/presentation/providers/role_provider.dart';
import 'package:shopquanaohd/presentation/screens/profile/components/profile_header.dart';
import 'package:shopquanaohd/presentation/screens/profile/components/profile_menu_item.dart';
import 'package:shopquanaohd/presentation/screens/profile/edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _navigateToEditProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EditProfileScreen(),
      ),
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Xác nhận'),
        content: const Text('Bạn có chắc muốn đăng xuất?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Huỷ'),
          ),
          TextButton(
            onPressed: () async {
              final nav = Navigator.of(context);
              final auth = context.read<AuthProvider>();
              final userProv = context.read<UserProvider>();
              nav.pop();
              try {
                await auth.signOut();
              } catch (_) {}
              userProv.signOut();
              nav.pushNamedAndRemoveUntil('/login', (r) => false);
            },
            child: const Text('Đăng xuất'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>();
    final roleProvider = context.watch<RoleProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tài khoản'),
        centerTitle: true,
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header: avatar + name + email
          ProfileHeader(
            displayName: user.displayName,
            email: user.email,
          ),

          const SizedBox(height: 24),

          // Personal information
          ProfileMenuItem(
            icon: Icons.person_outline,
            title: 'Thông tin cá nhân',
            subtitle: user.phone.isNotEmpty ? user.phone : 'Chưa có số điện thoại',
            onTap: () => _navigateToEditProfile(context),
          ),

          const Divider(),

          // 🛍️ USER-ONLY MENUS (Ẩn với admin)
          if (!roleProvider.isAdmin) ...[
            // Chat with Shop
            ProfileMenuItem(
              icon: Icons.chat_bubble_outline,
              title: 'Chat với Shop',
              subtitle: 'Liên hệ hỗ trợ',
              onTap: () => Navigator.pushNamed(context, '/chat'),
            ),

            // Favorites
            ProfileMenuItem(
              icon: Icons.favorite_border,
              title: 'Yêu thích',
              onTap: () => Navigator.pushNamed(context, '/favorites'),
            ),

            // Orders
            ProfileMenuItem(
              icon: Icons.receipt_long_outlined,
              title: 'Đơn hàng của bạn',
              onTap: () => Navigator.pushNamed(context, '/orders'),
            ),

            // Addresses
            ProfileMenuItem(
              icon: Icons.location_on_outlined,
              title: 'Địa chỉ của tôi',
              onTap: () => Navigator.pushNamed(context, '/addresses'),
            ),

            // Coupons
            ProfileMenuItem(
              icon: Icons.card_giftcard,
              title: 'Mã giảm giá',
              subtitle: 'Xem ưu đãi hiện có',
              onTap: () => Navigator.pushNamed(context, '/coupons'),
            ),

            // Settings
            ProfileMenuItem(
              icon: Icons.settings_outlined,
              title: 'Cài đặt',
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),

            const Divider(),
          ],

          // 🔥 ADMIN-ONLY MENUS
          if (roleProvider.isAdmin) ...[
            ProfileMenuItem(
              icon: Icons.admin_panel_settings,
              title: 'Admin Dashboard',
              subtitle: 'Quản lý toàn bộ hệ thống',
              onTap: () => Navigator.pushNamed(context, '/admin'),
            ),

            const Divider(),
          ],

          const Divider(),

          // Sign out
          ProfileMenuItem(
            icon: Icons.logout,
            title: 'Đăng xuất',
            onTap: () => _showSignOutDialog(context),
          ),
        ],
      ),
    );
  }
}
