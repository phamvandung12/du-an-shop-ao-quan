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

class HomeAoScreen extends StatefulWidget {
  const HomeAoScreen({super.key});

  @override
  State<HomeAoScreen> createState() => _HomeAoScreenState();
}

class _HomeAoScreenState extends State<HomeAoScreen> {
  final List<String> subs = [
    'All',
    m.AoSubs.tee,
    m.AoSubs.polo,
    m.AoSubs.tanktop,
    m.AoSubs.longSleeve,
  ];
  String selected = 'All';

  List<m.Product> _filtered(List<m.Product> products) {
    if (selected == 'All') {
      return products.where((p) => p.category == m.Categories.ao).toList();
    }
    return products
        .where((p) => p.category == m.Categories.ao && p.subcategory == selected)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<ProductProvider>();
    final list = _filtered(productProvider.products);
    final cartCount = context.watch<CartProvider>().totalCount;
    if (!subs.contains(selected)) selected = m.AoSubs.tee;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset(
            'assets/icons/back.svg',
            width: 22,
            height: 22,
            colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
          ),
          onPressed: () => Navigator.pushReplacementNamed(context, '/'),
        ),
        title: const Text(
          "Áo",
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
              width: 22,
              height: 22,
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
                  width: 22,
                  height: 22,
                  colorFilter:
                      const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
              ),
              if (cartCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$cartCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: kDefaultPaddin / 2),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // ====== CHIPS (đổi sang CAM) ======
          Container(
            margin: const EdgeInsets.symmetric(vertical: 12),
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPaddin),
              itemCount: subs.length,
              itemBuilder: (context, index) {
                final s = subs[index];
                final isSelected = s == selected;
                
                return Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: FilterChip(
                    label: Text(s),
                    selected: isSelected,
                    onSelected: (_) => setState(() => selected = s),
                    selectedColor: Colors.orange,
                    backgroundColor: Colors.grey[100],
                    checkmarkColor: Colors.white,
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      fontSize: 14,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected ? Colors.orange : Colors.grey[300]!,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // ====== GRID ======
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPaddin),
              child: list.isEmpty
                  ? _EmptyState(sub: selected)
                  : GridView.builder(
                      itemCount: list.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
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
                            builder: (_) =>
                                DetailsScreen(product: list[index]),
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
