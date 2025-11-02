import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopquanaohd/presentation/providers/favorites_provider.dart';
import 'package:shopquanaohd/presentation/providers/product_provider.dart';
import 'package:shopquanaohd/presentation/widgets/common/product_image.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoritesProvider>();
    final productProv = context.watch<ProductProvider>();
    final favs = favProv.favorites(productProv.products);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Yêu thích'),
        backgroundColor: Colors.orange,
      ),
      body: favs.isEmpty
          ? const Center(child: Text('Bạn chưa có sản phẩm yêu thích'))
          : ListView.builder(
              itemCount: favs.length,
              itemBuilder: (ctx, i) {
                final p = favs[i];
                return ListTile(
                  leading: ProductImage(imagePath: p.image, width: 56, height: 56, fit: BoxFit.cover),
                  title: Text(p.title),
                  subtitle: Text('${p.price}₫'),
                );
              },
            ),
    );
  }
}
