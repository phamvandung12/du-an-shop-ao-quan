// lib/screens/home/components/item_card.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopquanaohd/constants.dart';
import 'package:shopquanaohd/data/models/product.dart' as m;
import 'package:shopquanaohd/presentation/providers/flash_sale_provider.dart';
import 'package:shopquanaohd/presentation/widgets/common/product_image.dart';

class ItemCard extends StatelessWidget {
  final m.Product product;
  final VoidCallback press;
  const ItemCard({super.key, required this.product, required this.press});

  String _fmt(num v) => '${v.toStringAsFixed(0)}₫';

  @override
  Widget build(BuildContext context) {
    return Consumer<FlashSaleProvider>(
      builder: (context, flashSaleProvider, _) {
        // Check if Flash Sale is enabled AND running
        final showSale = flashSaleProvider.isFlashSaleActive && 
                         flashSaleProvider.isProductEligible(product.price);
        final salePrice = showSale 
            ? flashSaleProvider.calculateDiscountedPrice(product.price) 
            : product.price;
        
        return InkWell(
      onTap: press,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ẢNH — chiếm phần còn lại (BỎ Hero để tránh conflict)
            Expanded(
              child: AspectRatio(
                aspectRatio: 1, // ảnh vuông cho lưới gọn
                child: ProductImage(
                  imagePath: product.image,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // TÊN — 2 dòng
            Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: kTextLightColor,
                height: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),

            // GIÁ - Hiển thị sale KHI ADMIN BẬT Flash Sale
            if (showSale) ...[
              // Có Flash Sale: hiển thị giá gốc gạch ngang + giá sale + badge
              Row(
                children: [
                  Flexible(
                    flex: 1,
                    fit: FlexFit.loose,
                    child: Text(
                      _fmt(product.price), // giá gốc
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black38,
                        decoration: TextDecoration.lineThrough,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    flex: 1,
                    fit: FlexFit.loose,
                    child: Text(
                      _fmt(salePrice), // giá sau giảm
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE9D1),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '-${flashSaleProvider.flashSale?.discountPercent ?? 15}%',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFDB5D00),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ] else ...[
              // Không có Flash Sale: chỉ hiển thị giá gốc
              Text(
                _fmt(product.price),
                style: const TextStyle(
                  color: Colors.redAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
      },
    );
  }
}
