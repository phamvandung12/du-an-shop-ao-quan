import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../data/models/coupon.dart';
import '../../../../data/services/coupon_service.dart';
import 'coupon_form_screen.dart';

class CouponsTab extends StatelessWidget {
  const CouponsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final couponService = CouponService();
    final currencyFormat = NumberFormat.currency(locale: 'vi_VN', symbol: '₫');

    return Scaffold(
      body: StreamBuilder<List<Coupon>>(
        stream: couponService.getAllCouponsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          }

          final coupons = snapshot.data ?? [];

          if (coupons.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.card_giftcard, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Chưa có mã giảm giá nào',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => _navigateToCreateCoupon(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Tạo mã giảm giá'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: coupons.length,
            itemBuilder: (context, index) {
              final coupon = coupons[index];
              return _buildCouponCard(context, coupon, currencyFormat, couponService);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToCreateCoupon(context),
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCouponCard(
    BuildContext context,
    Coupon coupon,
    NumberFormat currencyFormat,
    CouponService couponService,
  ) {
    final now = DateTime.now();
    final isExpired = now.isAfter(coupon.endDate);
    final isNotStarted = now.isBefore(coupon.startDate);
    final isUsedUp = coupon.usageLimit != null && 
        coupon.usedCount >= coupon.usageLimit!;

    Color statusColor = Colors.green;
    String statusText = 'Đang hoạt động';

    if (coupon.status == CouponStatus.inactive) {
      statusColor = Colors.grey;
      statusText = 'Tạm dừng';
    } else if (isExpired || coupon.status == CouponStatus.expired) {
      statusColor = Colors.red;
      statusText = 'Đã hết hạn';
    } else if (isUsedUp) {
      statusColor = Colors.red;
      statusText = 'Hết lượt';
    } else if (isNotStarted) {
      statusColor = Colors.blue;
      statusText = 'Chưa bắt đầu';
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: InkWell(
        onTap: () => _navigateToEditCoupon(context, coupon),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange, width: 2),
                    ),
                    child: Text(
                      coupon.code,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      statusText,
                      style: TextStyle(
                        fontSize: 12,
                        color: statusColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                coupon.description,
                style: const TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.discount, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Giảm ${coupon.discountDisplay}',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                  if (coupon.type == CouponType.percentage &&
                      coupon.maxDiscountAmount != null) ...[
                    Text(
                      ' (tối đa ${currencyFormat.format(coupon.maxDiscountAmount)})',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ],
              ),
              if (coupon.minOrderAmount != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.shopping_cart, size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      'Đơn tối thiểu: ${currencyFormat.format(coupon.minOrderAmount)}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${DateFormat('dd/MM/yyyy').format(coupon.startDate)} - ${DateFormat('dd/MM/yyyy').format(coupon.endDate)}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              if (coupon.usageLimit != null) ...[
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.people, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      'Đã dùng: ${coupon.usedCount}/${coupon.usageLimit}',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (coupon.status == CouponStatus.active && !isExpired)
                    TextButton.icon(
                      onPressed: () => _toggleCouponStatus(
                        context,
                        coupon,
                        couponService,
                      ),
                      icon: const Icon(Icons.pause, size: 16),
                      label: const Text('Tạm dừng'),
                      style: TextButton.styleFrom(foregroundColor: Colors.orange),
                    )
                  else if (coupon.status == CouponStatus.inactive && !isExpired)
                    TextButton.icon(
                      onPressed: () => _toggleCouponStatus(
                        context,
                        coupon,
                        couponService,
                      ),
                      icon: const Icon(Icons.play_arrow, size: 16),
                      label: const Text('Kích hoạt'),
                      style: TextButton.styleFrom(foregroundColor: Colors.green),
                    ),
                  TextButton.icon(
                    onPressed: () => _deleteCoupon(context, coupon, couponService),
                    icon: const Icon(Icons.delete, size: 16),
                    label: const Text('Xóa'),
                    style: TextButton.styleFrom(foregroundColor: Colors.red),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToCreateCoupon(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CouponFormScreen(),
      ),
    );
  }

  void _navigateToEditCoupon(BuildContext context, Coupon coupon) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CouponFormScreen(coupon: coupon),
      ),
    );
  }

  Future<void> _toggleCouponStatus(
    BuildContext context,
    Coupon coupon,
    CouponService couponService,
  ) async {
    try {
      final newStatus = coupon.status == CouponStatus.active
          ? CouponStatus.inactive
          : CouponStatus.active;

      await couponService.updateCouponStatus(coupon.id!, newStatus);

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              newStatus == CouponStatus.active
                  ? 'Đã kích hoạt mã giảm giá'
                  : 'Đã tạm dừng mã giảm giá',
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _deleteCoupon(
    BuildContext context,
    Coupon coupon,
    CouponService couponService,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc muốn xóa mã "${coupon.code}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await couponService.deleteCoupon(coupon.id!);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Đã xóa mã giảm giá'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Lỗi: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
}
