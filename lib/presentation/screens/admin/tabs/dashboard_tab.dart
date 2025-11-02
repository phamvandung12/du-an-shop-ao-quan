import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../providers/product_provider.dart';
import '../../../../data/services/order_service.dart';
import '../../../../data/models/order.dart';

/// Dashboard Tab - Tổng quan và thống kê (Dữ liệu thật từ Orders)
class DashboardTab extends StatelessWidget {
  final Function(int)? onTabChange;
  
  const DashboardTab({super.key, this.onTabChange});

  @override
  Widget build(BuildContext context) {
    final productProv = context.watch<ProductProvider>();
    final orderService = OrderService();
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');
    
    // Product Stats
    final totalProducts = productProv.products.length;
    final aoCount = productProv.products.where((p) => p.category == 'Áo').length;
    final quanCount = productProv.products.where((p) => p.category == 'Quần').length;

    return StreamBuilder<List<Order>>(
      stream: orderService.getAllOrdersStream(),
      builder: (context, snapshot) {
        // Calculate real order stats
        final orders = snapshot.data ?? [];
        final totalOrders = orders.length;
        final pendingOrders = orders.where((o) => o.status == OrderStatus.pending).length;
        final totalRevenue = orders
            .where((o) => o.status == OrderStatus.delivered)
            .fold(0.0, (sum, o) => sum + o.total);
        final totalUsers = orders.map((o) => o.userId).toSet().length;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Welcome
            Text(
              'Chào mừng Admin!',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tổng quan hoạt động của shop',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
            ),
            const SizedBox(height: 24),

            // Stats Grid - REAL DATA
            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.3,
              children: [
                _buildStatCard(
                  context,
                  'Sản phẩm',
                  '$totalProducts',
                  Icons.inventory,
                  Colors.blue,
                ),
                _buildStatCard(
                  context,
                  'Đơn hàng',
                  '$totalOrders',
                  Icons.shopping_cart,
                  Colors.green,
                ),
                _buildStatCard(
                  context,
                  'Chờ xử lý',
                  '$pendingOrders',
                  Icons.hourglass_empty,
                  Colors.orange,
                ),
                _buildStatCard(
                  context,
                  'Doanh thu',
                  _formatRevenue(totalRevenue),
                  Icons.attach_money,
                  Colors.purple,
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Additional Stats
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Thống kê chi tiết',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildStatRow('Sản phẩm "Áo"', '$aoCount sản phẩm', Icons.checkroom, Colors.blue),
                    const Divider(),
                    _buildStatRow('Sản phẩm "Quần"', '$quanCount sản phẩm', Icons.dry_cleaning, Colors.purple),
                    const Divider(),
                    _buildStatRow('Khách hàng', '$totalUsers người', Icons.people, Colors.green),
                    const Divider(),
                    _buildStatRow('Tổng doanh thu', currencyFormat.format(totalRevenue), Icons.monetization_on, Colors.orange),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Quick Actions
            Text(
              'Thao tác nhanh',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            
            _buildQuickAction(
              context,
              'Quản lý sản phẩm',
              'Thêm và chỉnh sửa sản phẩm',
              Icons.inventory,
              Colors.blue,
              () {
                // Switch to Products tab (index 1)
                if (onTabChange != null) {
                  onTabChange!(1);
                }
              },
            ),
            const SizedBox(height: 12),
            _buildQuickAction(
              context,
              'Quản lý đơn hàng',
              'Xem và xử lý đơn hàng mới',
              Icons.shopping_bag,
              Colors.orange,
              () {
                // Switch to Orders tab (index 2)
                if (onTabChange != null) {
                  onTabChange!(2);
                }
              },
            ),
            const SizedBox(height: 12),
            _buildQuickAction(
              context,
              'Flash Sale',
              'Cấu hình chương trình Flash Sale',
              Icons.local_fire_department,
              Colors.red,
              () => Navigator.pushNamed(context, '/admin/flash-sale'),
            ),
            const SizedBox(height: 12),
            _buildQuickAction(
              context,
              'Báo cáo doanh thu',
              'Xem thống kê và phân tích',
              Icons.analytics,
              Colors.purple,
              () {
                // Switch to Reports tab (index 3)
                if (onTabChange != null) {
                  onTabChange!(3);
                }
              },
            ),
            const SizedBox(height: 12),
            _buildQuickAction(
              context,
              'Mã giảm giá',
              'Quản lý các mã giảm giá',
              Icons.card_giftcard,
              Colors.green,
              () => Navigator.pushNamed(context, '/admin/coupons'),
            ),
            const SizedBox(height: 12),
            _buildQuickAction(
              context,
              'Quản lý Banner',
              'Thêm và chỉnh sửa banner trang chủ',
              Icons.image,
              Colors.pink,
              () => Navigator.pushNamed(context, '/admin/banners'),
            ),
          ],
        );
      },
    );
  }

  // Format revenue to display in compact form
  String _formatRevenue(double revenue) {
    if (revenue >= 1000000000) {
      return '${(revenue / 1000000000).toStringAsFixed(1)}B₫';
    } else if (revenue >= 1000000) {
      return '${(revenue / 1000000).toStringAsFixed(1)}M₫';
    } else if (revenue >= 1000) {
      return '${(revenue / 1000).toStringAsFixed(0)}K₫';
    } else {
      return '${revenue.toStringAsFixed(0)}₫';
    }
  }

  Widget _buildStatCard(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAction(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
