import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:shopquanaohd/constants.dart';
import 'package:shopquanaohd/data/models/product.dart' as m;
import 'package:shopquanaohd/presentation/providers/product_provider.dart';

import 'package:shopquanaohd/presentation/screens/details/details_screen.dart';
import 'package:shopquanaohd/presentation/screens/home/components/categories.dart';
import 'package:shopquanaohd/presentation/screens/home/components/item_card.dart';

class HomeLongSleeveScreen extends StatelessWidget {
  const HomeLongSleeveScreen({super.key});

  List<m.Product> _filterLongSleeve(List<m.Product> src) {
    return src.where((p) =>
        (p.category == 'Áo') &&
        (p.subcategory?.toLowerCase() == 'long-sleeve')).toList();
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = context.watch<ProductProvider>();
    final list = _filterLongSleeve(productProvider.products);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset("assets/icons/back.svg"),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: SvgPicture.asset("assets/icons/search.svg",
                colorFilter: const ColorFilter.mode(kTextColor, BlendMode.srcIn),
                width: 22,
                height: 22),
            onPressed: () => Navigator.pushNamed(context, '/search'),
          ),
          IconButton(
            icon: SvgPicture.asset("assets/icons/cart.svg",
                colorFilter: const ColorFilter.mode(kTextColor, BlendMode.srcIn),
                width: 22,
                height: 22),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          const SizedBox(width: kDefaultPaddin / 2),
        ],
        title: const Text("Áo Long-Sleeve",
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold)),
        centerTitle: false,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Categories(),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPaddin),
              child: list.isEmpty
                  ? const _EmptyState(label: 'Long-Sleeve')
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
  final String label;
  const _EmptyState({required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          "Chưa có sản phẩm $label",
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
