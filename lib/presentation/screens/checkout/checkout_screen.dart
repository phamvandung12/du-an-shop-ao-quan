import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:shopquanaohd/presentation/providers/cart_provider.dart';
import 'package:shopquanaohd/presentation/providers/address_provider.dart';
import 'package:shopquanaohd/presentation/providers/auth_provider.dart';
import 'package:shopquanaohd/presentation/providers/order_provider.dart';
import 'package:shopquanaohd/presentation/providers/coupon_provider.dart';
import 'package:shopquanaohd/data/models/address.dart';
import 'package:shopquanaohd/data/models/order.dart' as order_model;
import 'package:shopquanaohd/presentation/screens/address/address_list_screen.dart';
import 'package:shopquanaohd/constants.dart';
import 'package:shopquanaohd/presentation/widgets/common/card_container.dart';

class CheckoutScreen extends StatefulWidget {
  final Map<String, CartItem>? selectedItems;
  const CheckoutScreen({super.key, this.selectedItems});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final TextEditingController _couponController = TextEditingController();
  String selectedPayment = 'cod';
  Address? selectedAddress;
  Map<String, CartItem>? _cachedItemsMap;
  bool _isApplyingCoupon = false;

  @override
  void initState() {
    super.initState();
    _setupAddressListener();
  }

  void _setupAddressListener() {
    final authProvider = context.read<AuthProvider>();
    final addressProvider = context.read<AddressProvider>();
    
    if (authProvider.user != null) {
      // Use listener for real-time updates
      addressProvider.listenToAddresses(authProvider.user!.uid);
      
      // Set initial selected address
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            selectedAddress = addressProvider.defaultAddress;
          });
        }
      });
    }
  }

  Map<String, CartItem> _getItemsMap(BuildContext context) {
    // Return cached if available
    if (_cachedItemsMap != null) return _cachedItemsMap!;

    // If constructor received selectedItems, use it
    if (widget.selectedItems != null) {
      _cachedItemsMap = widget.selectedItems!;
      return _cachedItemsMap!;
    }

    // Try to read from route arguments
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map && args['selectedItems'] is Map) {
      final raw = args['selectedItems'] as Map;
      final Map<String, CartItem> itemsMap = {};
      raw.forEach((k, v) {
        if (v is CartItem) itemsMap[k as String] = v;
      });
      _cachedItemsMap = itemsMap;
      return _cachedItemsMap!;
    }

    // Return empty map if no items found
    _cachedItemsMap = {};
    return _cachedItemsMap!;
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemsMap = _getItemsMap(context);
    final items = itemsMap.entries.toList();
    final couponProvider = context.watch<CouponProvider>();

    double shipping = 30.0; // Phí ship: 30₫
    final subtotal = itemsMap.values.fold<double>(0.0, (s, it) => s + it.product.price * it.qty);
    final discountAmount = couponProvider.getDiscount(subtotal);
    final total = (subtotal - discountAmount) + shipping;

    return Scaffold(
      appBar: AppBar(title: const Text('Thanh toán')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Recipient header
            CardContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, color: Colors.deepPurple),
                      const SizedBox(width: 10),
                      const Expanded(child: Text('Địa chỉ nhận hàng', style: TextStyle(fontWeight: FontWeight.w700))),
                      TextButton(
                        onPressed: _selectAddress,
                        child: Text(
                          selectedAddress == null ? 'Chọn địa chỉ' : 'Thay đổi',
                          style: const TextStyle(color: Colors.deepPurple),
                        ),
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 8),
                  if (selectedAddress == null)
                    const Text(
                      'Bạn chưa chọn địa chỉ giao hàng.',
                      style: TextStyle(color: kTextLightColor),
                    )
                  else ...[
                    Row(
                      children: [
                        Text(
                          selectedAddress!.fullName,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '| ${selectedAddress!.phoneNumber}',
                          style: const TextStyle(color: kTextLightColor),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      selectedAddress!.fullAddress,
                      style: const TextStyle(color: kTextColor),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Products list: show only if selected items provided
            if (items.isNotEmpty) ...[
              Expanded(
                child: CardContainer(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
                  child: ListView.separated(
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const Divider(height: 18),
                    itemBuilder: (ctx, i) {
                      final it = items[i].value;
                      final oldPrice = (it.product.price * 1.2).toDouble();
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // image box
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: _buildProductImage(it.product.image, 64, 64),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(it.product.title.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w800, color: kTextColor)),
                                const SizedBox(height: 6),
                                Text('Size: ${it.size}', style: const TextStyle(color: kTextLightColor)),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    Text('${NumberFormat('#,###', 'vi_VN').format(oldPrice)}₫', style: const TextStyle(decoration: TextDecoration.lineThrough, color: kTextLightColor)),
                                    const SizedBox(width: 8),
                                    Text('${NumberFormat('#,###', 'vi_VN').format(it.product.price)}₫', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w800)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('x${it.qty}', style: const TextStyle(fontWeight: FontWeight.w700, color: kTextColor)),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ] else ...[
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.remove_shopping_cart_outlined, size: 64, color: kTextLightColor),
                      SizedBox(height: 12),
                      Text('Bạn chưa chọn sản phẩm để thanh toán', style: TextStyle(color: kTextLightColor)),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 12),

            // Payment methods
            CardContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Phương thức thanh toán', style: TextStyle(fontWeight: FontWeight.w700, color: kTextColor)),
                  const SizedBox(height: 8),
                  _PaymentGroup(value: selectedPayment, onChanged: (v) => setState(() => selectedPayment = v)),
                ],
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _couponController,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Nhập mã giảm giá',
                      prefixIcon: const Icon(Icons.local_offer_outlined, color: Colors.black54),
                      suffixIcon: couponProvider.appliedCoupon != null
                          ? IconButton(
                              icon: const Icon(Icons.close, size: 20),
                              onPressed: () {
                                _couponController.clear();
                                couponProvider.removeCoupon();
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.black12),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.black12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  ),
                  onPressed: _isApplyingCoupon ? null : () => _applyCoupon(subtotal),
                  child: _isApplyingCoupon
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text('Áp dụng'),
                ),
              ],
            ),
            if (couponProvider.appliedCoupon != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green.shade700, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Mã "${couponProvider.appliedCoupon!.code}" đã được áp dụng',
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 12),

            // Summary and confirm
            CardContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tổng tiền hàng:', style: TextStyle(color: kTextLightColor)),
                      Text('${NumberFormat('#,###', 'vi_VN').format(subtotal)}₫', style: const TextStyle(color: kTextColor)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Phí vận chuyển:', style: TextStyle(color: kTextLightColor)),
                      Text('${shipping.toStringAsFixed(0)}₫', style: const TextStyle(color: kTextColor)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tiết kiệm:', style: TextStyle(color: kTextLightColor)),
                      Text('-${NumberFormat('#,###', 'vi_VN').format(discountAmount)}₫', style: const TextStyle(color: Colors.green)),
                    ],
                  ),
                  const Divider(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Tổng thanh toán:', style: TextStyle(fontWeight: FontWeight.w700, color: kTextColor)),
                      Text('${NumberFormat('#,###', 'vi_VN').format(total)}₫', style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.w900, fontSize: 20)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                    onPressed: _placeOrder,
                    child: const Text('Đặt Hàng', style: TextStyle(fontSize: 16, color: Colors.white)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Future<void> _selectAddress() async {
    final result = await Navigator.push<Address>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddressListScreen(isSelectMode: true),
      ),
    );

    if (result != null) {
      setState(() {
        selectedAddress = result;
      });
    }
  }

  Future<void> _applyCoupon(double orderAmount) async {
    final code = _couponController.text.trim();
    
    if (code.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng nhập mã giảm giá'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() => _isApplyingCoupon = true);

    final couponProvider = context.read<CouponProvider>();
    final error = await couponProvider.applyCoupon(code, orderAmount);

    setState(() => _isApplyingCoupon = false);

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: Colors.orange,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đã áp dụng mã giảm giá'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _placeOrder() async {
    // Validate địa chỉ trước khi đặt hàng
    if (selectedAddress == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Vui lòng chọn địa chỉ nhận hàng'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Validate các trường trong địa chỉ
    if (!selectedAddress!.isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Địa chỉ chưa đầy đủ thông tin'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Validate có sản phẩm trong giỏ
    final itemsMap = _getItemsMap(context);
    if (itemsMap.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('⚠️ Giỏ hàng trống'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(),
      ),
    );

    try {
      final authProvider = context.read<AuthProvider>();
      final orderProvider = context.read<OrderProvider>();
      final cartProvider = context.read<CartProvider>();
      final couponProvider = context.read<CouponProvider>();

      final itemsList = itemsMap.values.toList();
      final subtotal = itemsList.fold<double>(
        0,
        (sum, item) => sum + (item.product.price * item.qty),
      );
      final shippingFee = 30.0; // Phí ship: 30₫
      final discount = couponProvider.getDiscount(subtotal);
      final total = subtotal + shippingFee - discount;

      // Create order items
      final orderItems = itemsList.map((item) {
        debugPrint('[Checkout] Creating OrderItem: name=${item.product.title}, image=${item.product.image}');
        return order_model.OrderItem(
          productId: item.product.id,
          productName: item.product.title,
          productImage: item.product.image,
          size: item.size,
          color: null, // Color not tracked in current CartItem
          quantity: item.qty,
          price: item.product.price.toDouble(),
        );
      }).toList();

      // Determine payment method
      order_model.PaymentMethod paymentMethod;
      switch (selectedPayment) {
        case 'cod':
          paymentMethod = order_model.PaymentMethod.cod;
          break;
        case 'online':
          paymentMethod = order_model.PaymentMethod.banking;
          break;
        default:
          paymentMethod = order_model.PaymentMethod.cod;
      }

      // Create order
      final order = order_model.Order(
        userId: authProvider.user!.uid,
        items: orderItems,
        subtotal: subtotal,
        shippingFee: shippingFee,
        discount: discount,
        total: total,
        status: order_model.OrderStatus.pending,
        paymentMethod: paymentMethod,
        paymentStatus: selectedPayment == 'cod' ? 'pending' : 'pending',
        recipientName: selectedAddress!.fullName,
        phoneNumber: selectedAddress!.phoneNumber,
        province: selectedAddress!.province,
        district: selectedAddress!.district,
        ward: selectedAddress!.ward,
        street: selectedAddress!.street,
        note: null, // Note field not in current Address model
      );

      final orderId = await orderProvider.createOrder(order);

      if (mounted) Navigator.pop(context);

      if (orderId == null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('❌ Đặt hàng thất bại. Vui lòng thử lại!'),
              backgroundColor: Colors.red,
            ),
          );
        }
        return;
      }

      // NOTE: Inventory decrement đã được xử lý ở OrderService.createOrder()
      // Không cần gọi ở đây nữa để tránh lỗi permission
      
      await couponProvider.useCoupon();
      cartProvider.clear();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Đặt hàng thành công!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      // Close loading dialog
      if (mounted) Navigator.pop(context);

      // Show error
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Lỗi: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Helper để hiển thị ảnh từ asset hoặc network
  Widget _buildProductImage(String imagePath, double width, double height) {
    // Network image
    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(
        imagePath,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: width,
            height: height,
            color: Colors.grey.shade200,
            child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width,
            height: height,
            color: Colors.grey.shade200,
            child: const Icon(Icons.broken_image, color: Colors.grey),
          );
        },
      );
    }
    
    // Asset image
    if (imagePath.startsWith('assets/')) {
      return Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: width,
            height: height,
            color: Colors.grey.shade200,
            child: const Icon(Icons.image_not_supported, color: Colors.grey),
          );
        },
      );
    }

    // Fallback
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      child: const Icon(Icons.image, color: Colors.grey),
    );
  }
}

class _PaymentGroup extends StatelessWidget {
  final String value;
  final ValueChanged<String> onChanged;
  const _PaymentGroup({required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => onChanged('cod'),
          child: Row(
            children: [
              Icon(value == 'cod' ? Icons.radio_button_checked : Icons.radio_button_off, color: value == 'cod' ? Colors.deepPurple : kTextLightColor),
              const SizedBox(width: 6),
              const Expanded(child: Text('Thanh toán khi nhận hàng (COD)')),
              const Icon(Icons.local_shipping_outlined, color: Colors.orange),
            ],
          ),
        ),
        InkWell(
          onTap: () => onChanged('online'),
          child: Row(
            children: [
              Icon(value == 'online' ? Icons.radio_button_checked : Icons.radio_button_off, color: value == 'online' ? Colors.deepPurple : kTextLightColor),
              const SizedBox(width: 6),
              const Expanded(child: Text('Thanh toán Online (Thẻ/Ví)')),
              const Icon(Icons.credit_card_outlined, color: Colors.blue),
            ],
          ),
        ),
      ],
    );
  }
}
