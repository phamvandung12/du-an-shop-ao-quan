import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'package:shopquanaohd/constants.dart';
import 'package:shopquanaohd/data/models/product.dart' as m;
import 'package:shopquanaohd/presentation/providers/cart_provider.dart';
import 'package:shopquanaohd/presentation/providers/product_provider.dart';
import 'package:shopquanaohd/presentation/screens/details/details_screen.dart';
import 'package:shopquanaohd/presentation/screens/home/components/item_card.dart';
import 'package:shopquanaohd/presentation/screens/search/product_search_delegate.dart';

class HomeQuanScreen extends StatefulWidget {
  const HomeQuanScreen({super.key});

  @override
  State<HomeQuanScreen> createState() => _HomeQuanScreenState();
}

class _HomeQuanScreenState extends State<HomeQuanScreen> {
  // Thêm 'All' vào đầu danh sách
  final List<String> subs = ['All', m.QuanSubs.short, m.QuanSubs.longPants];
  String selected = 'All';

  // Lọc sản phẩm theo category Quần + sub đang chọn
  List<m.Product> _filtered(List<m.Product> products) {
    if (selected == 'All') {
      return products.where((p) => p.category == m.Categories.quan).toList();
    }
    return products
        .where((p) => p.category == m.Categories.quan && p.subcategory == selected)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<ProductProvider>();
    final list = _filtered(productProvider.products);
    final cartCount = context.watch<CartProvider>().totalCount;
    if (!subs.contains(selected)) selected = m.QuanSubs.short;

    return Scaffold(
      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/icons/back.svg',
            width: 22, height: 22,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
          onPressed: () => Navigator.pushReplacementNamed(context, '/'),
        ),
        title: const Text(
          "Quần",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => showSearch(
              context: context,
              delegate: ProductSearchDelegate(),
            ),
            icon: SvgPicture.asset(
              'assets/icons/search.svg',
              width: 22, height: 22,
              colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () => Navigator.pushNamed(context, '/cart'),
                icon: SvgPicture.asset(
                  'assets/icons/cart.svg',
                  width: 22, height: 22,
                  colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6, top: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.redAccent, borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$cartCount',
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: kDefaultPaddin / 2),
        ],
      ),

      // ---------------- BODY ----------------
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // ===== Dải chip chọn subcategory (cam khi chọn) =====
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: kDefaultPaddin),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: subs.length,
              itemBuilder: (context, index) {
                final s = subs[index];
                final isSelected = s == selected;
                return Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: FilterChip(
                    label: Text(s),
                    selected: isSelected,
                    onSelected: (bool value) {
                      setState(() => selected = s);
                    },
                    selectedColor: Colors.orange,
                    backgroundColor: Colors.grey[100],
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ),

          // ===== Lưới sản phẩm =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPaddin),
              child: list.isEmpty
                  ? _EmptyState(sub: selected)
                  : GridView.builder(
                      itemCount: list.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: kDefaultPaddin,
                        crossAxisSpacing: kDefaultPaddin,
                        childAspectRatio: 0.72,
                      ),
                      itemBuilder: (context, index) => ItemCard(
                        product: list[index],
                        press: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailsScreen(product: list[index]),
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String sub;
  const _EmptyState({required this.sub});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          "Chưa có sản phẩm $sub",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
