// lib/presentation/screens/details/details_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopquanaohd/constants.dart';
import 'package:shopquanaohd/data/models/product.dart' as m;

import '../details/components/color_and_size.dart';
import '../details/components/description.dart';

import 'package:shopquanaohd/presentation/providers/cart_provider.dart';
import 'package:shopquanaohd/presentation/providers/favorites_provider.dart';
import 'package:shopquanaohd/presentation/widgets/common/price_display.dart';
import 'package:shopquanaohd/presentation/widgets/common/product_image.dart';

class DetailsScreen extends StatefulWidget {
  final m.Product product;
  const DetailsScreen({super.key, required this.product});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  String _selectedSize = 'S';

  @override
  void initState() {
    super.initState();
    final sizes = widget.product.availableSizes;
    if (sizes.isNotEmpty) _selectedSize = sizes.first;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final theme = Theme.of(context);
    final fav = context.watch<FavoritesProvider>().isFavorite(p.id);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            tooltip: fav ? 'Bỏ yêu thích' : 'Yêu thích',
            icon: Icon(
              fav ? Icons.favorite : Icons.favorite_border,
              color: fav ? Colors.redAccent : Colors.black,
            ),
            onPressed: () => context.read<FavoritesProvider>().toggle(p),
          ),
          const SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          kDefaultPaddin, kDefaultPaddin, kDefaultPaddin, kDefaultPaddin * 2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== Title =====
            Text(
              p.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 16),

            // ===== Image (bỏ Hero ở đây để tránh trùng tag) =====
            Center(
              child: AspectRatio(
                aspectRatio: 1.35,
                child: ProductImage(
                  imagePath: p.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // ===== Price (có Flash Sale) =====
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  'Price',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: kTextLightColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                PriceDisplay(
                  originalPrice: p.price,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ],
            ),
            const SizedBox(height: kDefaultPaddin),

            // ===== Size =====
            ColorAndSize(
              product: p,
              initialSize: _selectedSize,
              onSizeChanged: (s) => setState(() => _selectedSize = s),
            ),
            const SizedBox(height: kDefaultPaddin),

            // ===== Description =====
            Description(product: p),
            const SizedBox(height: kDefaultPaddin),

            // ===== Actions =====
            Row(
              children: [
                // Add to cart
                SizedBox(
                  width: 64,
                  height: 56,
                  child: OutlinedButton(
                    onPressed: p.isAvailableForSize(_selectedSize) ? () {
                      context.read<CartProvider>().add(p, _selectedSize);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Đã thêm vào giỏ')),
                      );
                    } : null,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: p.isAvailableForSize(_selectedSize) 
                            ? Colors.black.withValues(alpha: 0.25)
                            : Colors.grey.withValues(alpha: 0.2),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      backgroundColor: Colors.transparent,
                      foregroundColor: p.isAvailableForSize(_selectedSize) 
                          ? Colors.black 
                          : Colors.grey,
                      disabledForegroundColor: Colors.grey.withValues(alpha: 0.4),
                    ),
                    child: const Icon(Icons.add_shopping_cart_outlined),
                  ),
                ),
                const SizedBox(width: 16),

                // BUY NOW -> Checkout (pass single selected item to Checkout)
                Expanded(
                  child: OutlinedButton(
                    onPressed: p.isAvailableForSize(_selectedSize) ? () {
                      // keep item in cart as well for consistency
                      context.read<CartProvider>().add(p, _selectedSize);

                      // construct a single-item selected map using the same key format
                      final selectedMap = <String, CartItem>{
                        '${p.id}::$_selectedSize':
                            CartItem(product: p, size: _selectedSize, qty: 1),
                      };

                      Navigator.pushNamed(
                        context,
                        '/checkout',
                        arguments: {'selectedItems': selectedMap},
                      );
                    } : null,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: p.isAvailableForSize(_selectedSize)
                            ? Colors.black.withValues(alpha: 0.25)
                            : Colors.grey.withValues(alpha: 0.2),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: p.isAvailableForSize(_selectedSize)
                          ? Colors.transparent
                          : Colors.grey.withValues(alpha: 0.1),
                      foregroundColor: p.isAvailableForSize(_selectedSize)
                          ? Colors.black
                          : Colors.grey,
                      disabledForegroundColor: Colors.grey.withValues(alpha: 0.4),
                      textStyle: const TextStyle(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    child: Text(
                      p.isAvailableForSize(_selectedSize) 
                          ? 'Mua ngay' 
                          : 'Hết hàng',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
