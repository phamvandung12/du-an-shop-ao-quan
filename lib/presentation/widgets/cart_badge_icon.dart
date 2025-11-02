import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shopquanaohd/presentation/providers/cart_provider.dart';

class CartBadgeIcon extends StatelessWidget {
  final Color color;
  final VoidCallback onTap;
  const CartBadgeIcon({super.key, required this.onTap, this.color = Colors.black});

  @override
  Widget build(BuildContext context) {
    final count = context.watch<CartProvider>().totalCount;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          tooltip: 'Giỏ hàng',
          onPressed: onTap,
          icon: SvgPicture.asset(
            'assets/icons/cart.svg',
            width: 24, height: 24,
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.redAccent, borderRadius: BorderRadius.circular(99),
              ),
              child: Text('$count',
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
            ),
          ),
      ],
    );
  }
}
