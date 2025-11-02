import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../providers/product_provider.dart';
import '../../../../data/services/order_service.dart';
import '../../../../data/models/order.dart';

/// Reports Tab - Báo cáo & Phân tích (Dữ liệu thật từ Orders)
class ReportsTab extends StatefulWidget {
  const ReportsTab({super.key});

  @override
  State<ReportsTab> createState() => _ReportsTabState();
}

class _ReportsTabState extends State<ReportsTab> {
  final OrderService _orderService = OrderService();
  String _selectedPeriod = 'Tất cả';

  final List<String> _periods = [
    'Hôm nay',
    'Tuần này',
    'Tháng này',
    'Tất cả',
  ];

  @override
  Widget build(BuildContext context) {
    final productProv = context.watch<ProductProvider>();
    final aoCount =
        productProv.products.where((p) => p.category == 'Áo').length;
    final quanCount =
        productProv.products.where((p) => p.category == 'Quần').length;

    return StreamBuilder<List<Order>>(
      stream: _orderService.getAllOrdersStream(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.orange),
                const SizedBox(height: 16),
                Text('Lỗi: ${snapshot.error}'),
              ],
            ),
          );
        }

        final allOrders = snapshot.data ?? [];
        
        // Filter orders by selected period
        final filteredOrders = _filterOrdersByPeriod(allOrders);
        
        // Calculate real statistics
        final revenue = _calculateRevenue(filteredOrders);
        final orderCount = filteredOrders.length;
        final avgOrder = orderCount > 0 ? revenue / orderCount : 0.0;
        final topProducts = _getTopProducts(filteredOrders);

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Period Selector
            _buildPeriodSelector(),
            const SizedBox(height: 16),

            // Revenue Stats (REAL DATA)
            _buildRevenueStats(revenue, orderCount, avgOrder),
            const SizedBox(height: 24),

            // Order Status Distribution (REAL DATA)
            _buildSectionTitle('Phân bố đơn hàng theo trạng thái'),
            const SizedBox(height: 12),
            _buildOrderStatusDistribution(filteredOrders),
            const SizedBox(height: 24),

            // Category Distribution
            _buildSectionTitle('Phân bố sản phẩm theo danh mục'),
            const SizedBox(height: 12),
            _buildCategoryDistribution(aoCount, quanCount),
            const SizedBox(height: 24),

            // Top Products (REAL DATA)
            if (topProducts.isNotEmpty) ...[
              _buildSectionTitle('Top 5 sản phẩm bán chạy'),
              const SizedBox(height: 12),
              _buildTopProducts(topProducts),
              const SizedBox(height: 24),
            ],

            // Quick Stats
            _buildSectionTitle('Thống kê nhanh'),
            const SizedBox(height: 12),
            _buildQuickStats(productProv, allOrders),
          ],
        );
      },
    );
  }

  /// Filter orders by selected period
  List<Order> _filterOrdersByPeriod(List<Order> orders) {
    final now = DateTime.now();
    
    switch (_selectedPeriod) {
      case 'Hôm nay':
        return orders.where((o) {
          return o.createdAt.year == now.year &&
                 o.createdAt.month == now.month &&
                 o.createdAt.day == now.day;
        }).toList();
      
      case 'Tuần này':
        final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
        return orders.where((o) => o.createdAt.isAfter(startOfWeek)).toList();
      
      case 'Tháng này':
        return orders.where((o) {
          return o.createdAt.year == now.year &&
                 o.createdAt.month == now.month;
        }).toList();
      
      case 'Tất cả':
      default:
        return orders;
    }
  }

  /// Calculate revenue from orders (only delivered orders count)
  double _calculateRevenue(List<Order> orders) {
    return orders
        .where((o) => o.status == OrderStatus.delivered)
        .fold(0.0, (sum, order) => sum + order.total);
  }

  /// Get top selling products from orders
  List<Map<String, dynamic>> _getTopProducts(List<Order> orders) {
    final Map<String, Map<String, dynamic>> productStats = {};

    // Count sales for each product
    for (final order in orders) {
      if (order.status == OrderStatus.delivered) {
        for (final item in order.items) {
          if (productStats.containsKey(item.productId)) {
            productStats[item.productId]!['quantity'] += item.quantity;
            productStats[item.productId]!['revenue'] += item.totalPrice;
          } else {
            productStats[item.productId] = {
              'name': item.productName,
              'quantity': item.quantity,
              'revenue': item.totalPrice,
            };
          }
        }
      }
    }

    // Convert to list and sort by quantity
    final List<Map<String, dynamic>> topList = productStats.entries
        .map((e) => {
              'name': e.value['name'],
              'sold': e.value['quantity'],
              'revenue': e.value['revenue'],
            })
        .toList();

    topList.sort((a, b) => (b['sold'] as int).compareTo(a['sold'] as int));

    return topList.take(5).toList();
  }

  Widget _buildPeriodSelector() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.calendar_today, color: Colors.orange),
            const SizedBox(width: 12),
            const Text(
              'Khoảng thời gian:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Spacer(),
            DropdownButton<String>(
              value: _selectedPeriod,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              dropdownColor: Colors.white,
              items: _periods
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (value) =>
                  setState(() => _selectedPeriod = value ?? 'This Month'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRevenueStats(double revenue, int orderCount, double avgOrder) {
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');
    
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Doanh thu',
            currencyFormat.format(revenue),
            Icons.attach_money,
            Colors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Đơn hàng',
            orderCount.toString(),
            Icons.shopping_cart,
            Colors.blue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'TB/Đơn',
            currencyFormat.format(avgOrder),
            Icons.trending_up,
            Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _buildOrderStatusDistribution(List<Order> orders) {
    final pending = orders.where((o) => o.status == OrderStatus.pending).length;
    final confirmed = orders.where((o) => o.status == OrderStatus.confirmed).length;
    final shipping = orders.where((o) => o.status == OrderStatus.shipping).length;
    final delivered = orders.where((o) => o.status == OrderStatus.delivered).length;
    final cancelled = orders.where((o) => o.status == OrderStatus.cancelled).length;
    final total = orders.length;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStatusRow('Chờ xác nhận', pending, total, Colors.orange),
            const SizedBox(height: 12),
            _buildStatusRow('Đã xác nhận', confirmed, total, Colors.blue),
            const SizedBox(height: 12),
            _buildStatusRow('Đang giao', shipping, total, Colors.purple),
            const SizedBox(height: 12),
            _buildStatusRow('Đã giao', delivered, total, Colors.green),
            const SizedBox(height: 12),
            _buildStatusRow('Đã hủy', cancelled, total, Colors.red),
            const SizedBox(height: 16),
            Divider(color: Colors.grey.shade300),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tổng đơn hàng',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  total.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusRow(String label, int count, int total, Color color) {
    final percent = total > 0 ? (count / total * 100) : 0.0;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            Text(
              '$count (${percent.toStringAsFixed(1)}%)',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: percent / 100,
            minHeight: 10,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [color.withValues(alpha: 0.1), color.withValues(alpha: 0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildCategoryDistribution(int aoCount, int quanCount) {
    final total = aoCount + quanCount;
    final aoPercent = total > 0 ? (aoCount / total * 100).toDouble() : 0.0;
    final quanPercent = total > 0 ? (quanCount / total * 100).toDouble() : 0.0;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Áo
            _buildCategoryBar(
              'Áo',
              aoCount,
              aoPercent,
              Colors.blue,
            ),
            const SizedBox(height: 16),
            // Quần
            _buildCategoryBar(
              'Quần',
              quanCount,
              quanPercent,
              Colors.purple,
            ),
            const SizedBox(height: 16),
            // Total
            Divider(color: Colors.grey.shade300),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tổng sản phẩm',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  total.toString(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFFDB5D00),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryBar(
      String category, int count, double percent, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              category,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            Text(
              '$count (${percent.toStringAsFixed(1)}%)',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: percent / 100,
            minHeight: 12,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }

  Widget _buildTopProducts(List<Map<String, dynamic>> topProducts) {
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: topProducts.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(32),
              child: Center(
                child: Text(
                  'Chưa có dữ liệu bán hàng',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            )
          : ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: topProducts.length,
              separatorBuilder: (_, __) => Divider(color: Colors.grey.shade200),
              itemBuilder: (ctx, i) {
                final product = topProducts[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFDB5D00).withValues(alpha: 0.1),
                    child: Text(
                      '${i + 1}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFDB5D00),
                      ),
                    ),
                  ),
                  title: Text(
                    product['name'] as String,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text('Đã bán: ${product['sold']} sản phẩm'),
                  trailing: Text(
                    currencyFormat.format(product['revenue']),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Color(0xFFDB5D00),
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildQuickStats(ProductProvider productProv, List<Order> allOrders) {
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');
    
    final totalProducts = productProv.products.length;
    final totalOrders = allOrders.length;
    final totalUsers = allOrders.map((o) => o.userId).toSet().length;
    final totalRevenue = _calculateRevenue(allOrders);
    
    final avgPrice = totalProducts > 0
        ? productProv.products.map((p) => p.price).reduce((a, b) => a + b) /
            totalProducts
        : 0;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildQuickStatRow('Tổng sản phẩm', totalProducts.toString()),
            const SizedBox(height: 12),
            _buildQuickStatRow('Tổng đơn hàng', totalOrders.toString()),
            const SizedBox(height: 12),
            _buildQuickStatRow('Khách hàng', totalUsers.toString()),
            const SizedBox(height: 12),
            _buildQuickStatRow('Tổng doanh thu', currencyFormat.format(totalRevenue)),
            const SizedBox(height: 12),
            _buildQuickStatRow('Giá TB sản phẩm', currencyFormat.format(avgPrice)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStatRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFFDB5D00),
          ),
        ),
      ],
    );
  }
}
