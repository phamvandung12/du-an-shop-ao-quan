import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'package:shopquanaohd/presentation/providers/cart_provider.dart';
import 'package:shopquanaohd/presentation/screens/details/details_screen.dart';
import 'package:shopquanaohd/constants.dart';
import 'package:shopquanaohd/presentation/widgets/common/price_display.dart';
import 'package:shopquanaohd/presentation/widgets/common/confirm_dialog.dart';
import 'package:shopquanaohd/presentation/widgets/common/product_image.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Helper cho flash sale (dùng trong _totalSelected)
  bool _isFlashEligible(int price) => price >= 250;
  int _flashPrice(int price) => (price * 0.85).round();
  String _fmt(num v) => '${v.toStringAsFixed(0)}₫';

  // Các item đang tick để thanh toán
  final Set<String> _selected = {};

  bool _isAllSelected(Map<String, CartItem> items) =>
      items.isNotEmpty && _selected.length == items.length;

  void _toggleAll(bool v, Map<String, CartItem> items) {
    setState(() {
      if (v) {
        _selected..clear()..addAll(items.keys);
      } else {
        _selected.clear();
      }
    });
  }

  // Tổng tiền của các item tick (đã áp dụng flash sale)
  num _totalSelected(Map<String, CartItem> items) {
    num sum = 0;
    for (final k in _selected) {
      final it = items[k];
      if (it == null) continue;
      final base = it.product.price;
      final unit = _isFlashEligible(base) ? _flashPrice(base) : base;
      sum += unit * it.qty;
    }
    return sum;
  }

  void _openDetails(BuildContext context, CartItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailsScreen(product: item.product)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final entries = cart.items.entries.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Giỏ hàng${entries.isEmpty ? '' : ' (${entries.length})'}'),
        centerTitle: true,
      ),

      body: entries.isEmpty
          ? const _EmptyCart()
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 120),
              itemCount: entries.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final e   = entries[i];
                final key = e.key;            // key dùng cho provider
                final it  = e.value;          // CartItem
                final checked  = _selected.contains(key);
                final base     = it.product.price;

                // --- NỀN thùng rác xuất hiện khi kéo sang trái ---
                // --- NỀN thùng rác xuất hiện khi kéo sang trái ---
                Widget trashBg() => Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE3E3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.centerRight,
                      child: SvgPicture.asset(
                        'assets/icons/trash.svg',
                        width: 24, height: 24,
                        colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                      ),
                    );

                return Dismissible(
                  key: ValueKey(key), // key duy nhất theo item trong giỏ
                  direction: DismissDirection.endToStart, // chỉ kéo từ phải -> trái
                  background: const SizedBox(),           // không dùng khi kéo trái->phải
                  secondaryBackground: trashBg(),        // nền có thùng rác ở bên phải
                  confirmDismiss: (d) => ConfirmDialog.show(
                    context: context,
                    message: 'Bạn chắc chắn muốn bỏ sản phẩm này?',
                    confirmText: 'Đồng ý',
                    cancelText: 'Không',
                    confirmColor: Colors.red,
                  ),
                  onDismissed: (_) {
                    cart.remove(key);
                    setState(() => _selected.remove(key));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Đã xoá sản phẩm')),
                    );
                  },

                  // --- CARD hiển thị sản phẩm ---
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.black12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Checkbox chọn
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Checkbox(
                              value: checked,
                              onChanged: (_) => setState(() {
                                if (checked) {
                                  _selected.remove(key);
                                } else {
                                  _selected.add(key);
                                }
                              }),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(4),
                              ),
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              visualDensity: VisualDensity.compact,
                              splashRadius: 16,
                            ),
                          ),

                          // Ảnh (bấm để xem chi tiết)
                          GestureDetector(
                            onTap: () => _openDetails(context, it),
                            child: ProductImage(
                              imagePath: it.product.image,
                              width: 72,
                              height: 72,
                              fit: BoxFit.cover,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(width: 10),

                          // Thông tin + hành động
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Tiêu đề (bấm mở chi tiết)
                                GestureDetector(
                                  onTap: () => _openDetails(context, it),
                                  child: Text(
                                    it.product.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700, fontSize: 16),
                                  ),
                                ),
                                const SizedBox(height: 6),

                                Text('Size: ${it.size}',
                                    style: const TextStyle(color: kTextLightColor)),
                                const SizedBox(height: 4),
                                
                                Builder(
                                  builder: (context) {
                                    final stock = it.product.getStockForSize(it.size);
                                    if (stock <= 5 && stock > 0) {
                                      return Text(
                                        'Chỉ còn $stock sản phẩm',
                                        style: const TextStyle(
                                          color: Colors.orange,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      );
                                    } else if (stock == 0) {
                                      return const Text(
                                        'Hết hàng',
                                        style: TextStyle(
                                          color: Colors.red,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      );
                                    }
                                    return const SizedBox.shrink();
                                  },
                                ),
                                const SizedBox(height: 8),

                                PriceDisplay(
                                  originalPrice: base,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                ),

                                const SizedBox(height: 8),

                                // Stepper số lượng
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    _QtyStepper(
                                      qty: it.qty,
                                      onMinus: () async {
                                        if (it.qty <= 1) {
                                          final ok = await ConfirmDialog.show(
                                            context: context,
                                            message: 'Bạn chắc chắn muốn bỏ sản phẩm này?',
                                            confirmText: 'Đồng ý',
                                            cancelText: 'Không',
                                            confirmColor: Colors.red,
                                          );
                                          if (ok) {
                                            cart.remove(key);
                                            setState(() => _selected.remove(key));
                                          }
                                        } else {
                                          cart.changeQty(key, it.qty - 1);
                                        }
                                      },
                                      onPlus: () {
                                        final maxQty = cart.getMaxQuantity(it.product, it.size);
                                        if (it.qty < maxQty) {
                                          cart.changeQty(key, it.qty + 1);
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text('Chỉ còn $maxQty sản phẩm size ${it.size}'),
                                              backgroundColor: Colors.orange,
                                              duration: const Duration(seconds: 2),
                                            ),
                                          );
                                        }
                                      },
                                    ),

                                    // Nút xoá phụ (vẫn giữ lại nếu người dùng muốn bấm thay vì vuốt)
                                    IconButton(
                                      tooltip: 'Xoá',
                                      onPressed: () async {
                                        final ok = await ConfirmDialog.show(
                                          context: context,
                                          message: 'Bạn chắc chắn muốn bỏ sản phẩm này?',
                                          confirmText: 'Đồng ý',
                                          cancelText: 'Không',
                                          confirmColor: Colors.red,
                                        );
                                        if (ok) {
                                          cart.remove(key);
                                          setState(() => _selected.remove(key));
                                        }
                                      },
                                      icon: SvgPicture.asset(
                                        'assets/icons/trash.svg',
                                        width: 20, height: 20,
                                        colorFilter: const ColorFilter.mode(
                                          kTextLightColor, BlendMode.srcIn),
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

      // Thanh tổng tiền
      bottomNavigationBar: entries.isEmpty
          ? null
          : SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(top: BorderSide(color: Color(0xFFEAEAEA))),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: _isAllSelected(cart.items),
                      onChanged: (v) => _toggleAll(v ?? false, cart.items),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                      splashRadius: 16,
                    ),
                    const Text('Tất cả', style: TextStyle(color: kTextColor)),

                    const Spacer(),

                    Text(
                      _fmt(_totalSelected(cart.items)),
                      style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w900, color: Colors.redAccent),
                    ),
                    const SizedBox(width: 10),

                    ElevatedButton(
                      onPressed: _selected.isEmpty
                            ? null
                            : () {
                              final selectedMap = <String, CartItem>{};
                              for (final k in _selected) {
                                final v = cart.items[k];
                                if (v != null) selectedMap[k] = v;
                              }
                              Navigator.pushNamed(context, '/checkout', arguments: {'selectedItems': selectedMap});
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        disabledBackgroundColor: Colors.redAccent.shade200,
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text('Mua hàng (${_selected.length})'),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _QtyStepper extends StatelessWidget {
  final int qty;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  const _QtyStepper({required this.qty, required this.onMinus, required this.onPlus});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _SquareBtn(svg: 'assets/icons/minus.svg', onTap: onMinus),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text('$qty', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
        ),
        _SquareBtn(svg: 'assets/icons/plus.svg', onTap: onPlus),
      ],
    );
  }
}

class _SquareBtn extends StatelessWidget {
  final String svg;
  final VoidCallback onTap;
  const _SquareBtn({required this.svg, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Ink(
        width: 32, height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black26),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: SvgPicture.asset(
            svg, width: 16, height: 16,
            colorFilter: const ColorFilter.mode(Colors.black87, BlendMode.srcIn),
          ),
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              'assets/icons/cart_empty.svg',
              width: 140, height: 140,
              colorFilter: const ColorFilter.mode(Colors.black38, BlendMode.srcIn),
            ),
            const SizedBox(height: 14),
            const Text(
              'Giỏ hàng trống',
              style: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
