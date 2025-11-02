import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shopquanaohd/data/models/product.dart' as m;

/// Nút "Add to cart" + "BUY NOW" không dùng màu nền.
/// - Viền xám nhạt
/// - Icon/text màu đen
class AddToCart extends StatelessWidget {
  final m.Product product;
  const AddToCart({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Nút thêm vào giỏ (icon)
        SizedBox(
          width: 64,
          height: 56,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              padding: EdgeInsets.zero,
              side: BorderSide(color: Colors.black.withValues(alpha: 0.25)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              foregroundColor: Colors.black,
              backgroundColor: Colors.transparent,
            ),
            child: SvgPicture.asset(
              'assets/icons/add_to_cart.svg',
              width: 24,
              height: 24,
              colorFilter:
                  const ColorFilter.mode(Colors.black87, BlendMode.srcIn),
            ),
          ),
        ),
        const SizedBox(width: 16),

        // Nút BUY NOW (full width)
        Expanded(
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: Colors.black.withValues(alpha: 0.25)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.symmetric(vertical: 16),
              foregroundColor: Colors.black,
              backgroundColor: Colors.transparent,
              textStyle: const TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
            ),
            child: const Text('BUY  NOW'),
          ),
        ),
      ],
    );
  }
}
