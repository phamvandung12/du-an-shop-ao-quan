import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopquanaohd/data/models/product.dart' as mdl;
import 'package:shopquanaohd/presentation/providers/product_provider.dart';
import 'package:shopquanaohd/presentation/screens/filter/filter_screen.dart' show CategoryFilter;
import 'package:shopquanaohd/presentation/screens/home/components/item_card.dart';
import 'package:shopquanaohd/presentation/screens/details/details_screen.dart';

class CategoryPage extends StatelessWidget {
  final CategoryFilter categoryFilter;
  const CategoryPage({super.key, required this.categoryFilter});

  String get _categoryName {
    switch (categoryFilter) {
      case CategoryFilter.ao:
        return mdl.Categories.ao;
      case CategoryFilter.quan:
        return mdl.Categories.quan;
      default:
        return 'Category';
    }
  }

  List<String> get _subs {
    switch (categoryFilter) {
      case CategoryFilter.ao:
        return mdl.AoSubs.all;
      case CategoryFilter.quan:
        return mdl.QuanSubs.all;
      default:
        return [];
    }
  }

  List<mdl.Product> _productsForSub(List<mdl.Product> allProducts, String sub) {
    // ✅ Nhận allProducts từ parameter thay vì dùng mdl.products
    final filtered = allProducts.where((p) => p.category == _categoryName).toList();
    if (sub == 'All') return filtered;
    return filtered.where((p) => p.subcategory == sub).toList();
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Lấy products từ ProductProvider
    final productProv = context.watch<ProductProvider>();
    final allProducts = productProv.products;
    
    final tabs = ['All', ..._subs];
    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text(_categoryName),
          bottom: TabBar(
            isScrollable: true,
            tabs: tabs.map((t) => Tab(text: t)).toList(),
          ),
        ),
        body: TabBarView(
          children: tabs.map((t) {
            final items = _productsForSub(allProducts, t); // ✅ Pass allProducts
            if (items.isEmpty) {
              return const Center(child: Text('No products'));
            }
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.70,
                ),
                itemBuilder: (ctx, i) => ItemCard(
                  product: items[i],
                  press: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => DetailsScreen(product: items[i])),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
