import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/flash_sale_provider.dart';

/// Widget hiển thị giá sản phẩm
/// Flash Sale CHỈ hiển thị khi admin BẬT (isEnabled=true)
class PriceDisplay extends StatelessWidget {
  final num originalPrice;
  final double? fontSize;
  final FontWeight? fontWeight;
  
  const PriceDisplay({
    super.key,
    required this.originalPrice,
    this.fontSize,
    this.fontWeight,
  });

  String _fmt(num v) => '${v.toStringAsFixed(0)}₫';

  @override
  Widget build(BuildContext context) {
    return Consumer<FlashSaleProvider>(
      builder: (context, flashSaleProvider, _) {
        // Check if Flash Sale is enabled by admin AND product is eligible
        final showSale = flashSaleProvider.isFlashSaleActive && 
                         flashSaleProvider.isProductEligible(originalPrice);
        
        if (!showSale) {
          // No sale: show only original price
          return Text(
            _fmt(originalPrice),
            style: TextStyle(
              fontSize: fontSize ?? 16,
              fontWeight: fontWeight ?? FontWeight.w700,
              color: Colors.redAccent,
            ),
          );
        }
        
        // Has sale: show strikethrough + sale price + badge
        final salePrice = flashSaleProvider.calculateDiscountedPrice(originalPrice);
        final discount = flashSaleProvider.flashSale?.discountPercent ?? 15;
        
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Original price (strikethrough)
            Text(
              _fmt(originalPrice),
              style: TextStyle(
                fontSize: (fontSize ?? 16) * 0.85,
                fontWeight: FontWeight.w600,
                color: Colors.black38,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            const SizedBox(width: 8),
            
            // Sale price
            Text(
              _fmt(salePrice),
              style: TextStyle(
                fontSize: fontSize ?? 16,
                fontWeight: fontWeight ?? FontWeight.w900,
                color: Colors.redAccent,
              ),
            ),
            const SizedBox(width: 8),
            
            // Discount badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE9D1),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '-$discount%',
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFFDB5D00),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
