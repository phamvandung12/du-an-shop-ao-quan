import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/product_provider.dart';
import '../details/details_screen.dart';
import '../home/components/item_card.dart';

class ProductSearchDelegate extends SearchDelegate<String?> {
  @override
  List<Widget> buildActions(BuildContext context) => [
        IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
      ];

  @override
  Widget buildLeading(BuildContext context) =>
      IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) {
    // ✅ Tìm kiếm products từ ProductProvider
    final productProv = context.watch<ProductProvider>();
    final results = productProv.products
        .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
        .toList();

    if (results.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('Không tìm thấy sản phẩm', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: GridView.builder(
        itemCount: results.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.70,
        ),
        itemBuilder: (ctx, i) => ItemCard(
          product: results[i],
          press: () {
            close(context, null);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DetailsScreen(product: results[i]),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    // ✅ Gợi ý tìm kiếm từ ProductProvider
    if (query.isEmpty) {
      return const Center(
        child: Text(
          'Nhập tên sản phẩm...',
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    final productProv = context.watch<ProductProvider>();
    final suggestions = productProv.products
        .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
        .take(10)
        .toList();

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (ctx, i) {
        final product = suggestions[i];
        return ListTile(
          leading: _buildProductImage(product.image, 50, 50),
          title: Text(product.title, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Text('${product.price}₫'),
          onTap: () {
            query = product.title;
            showResults(context);
          },
        );
      },
    );
  }

  Widget _buildProductImage(String imagePath, double width, double height) {
    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(imagePath, width: width, height: height, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image));
    }
    if (imagePath.startsWith('assets/')) {
      return Image.asset(imagePath, width: width, height: height, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported));
    }
    return const Icon(Icons.image);
  }
}
