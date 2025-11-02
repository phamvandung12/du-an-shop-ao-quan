import 'package:flutter/material.dart';
import 'package:shopquanaohd/data/models/product.dart' as mdl;
import 'package:shopquanaohd/presentation/screens/home/components/item_card.dart';

class FlashSaleSection extends StatelessWidget {
  final List<mdl.Product> products;
  final Duration timeRemaining;
  final void Function(mdl.Product) onProductTap;
  
  const FlashSaleSection({
    super.key,
    required this.products,
    required this.timeRemaining,
    required this.onProductTap,
  });

  String _formatRemaining(Duration d) {
    final h = d.inHours.toString().padLeft(2, '0');
    final m = (d.inMinutes % 60).toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Flash Sale',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E5),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: const Color(0xFFFFE0BF)),
              ),
              child: Text(
                _formatRemaining(timeRemaining),
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFDB5D00),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 210,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (_, i) => SizedBox(
              width: 150,
              child: ItemCard(
                product: products[i],
                press: () => onProductTap(products[i]),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
