import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'package:shopquanaohd/presentation/screens/search/product_search_delegate.dart';
import 'package:shopquanaohd/presentation/providers/product_provider.dart';
import 'package:shopquanaohd/presentation/providers/flash_sale_provider.dart';
import 'package:shopquanaohd/presentation/providers/banner_provider.dart';
import 'package:shopquanaohd/data/models/product.dart' as mdl;
import 'package:shopquanaohd/presentation/screens/filter/filter_screen.dart';
import 'package:shopquanaohd/presentation/screens/details/details_screen.dart';
import 'package:shopquanaohd/presentation/screens/home/components/item_card.dart';
import 'package:shopquanaohd/presentation/screens/home/components/top_bar.dart';
import 'package:shopquanaohd/presentation/screens/home/components/search_filter_bar.dart';
import 'package:shopquanaohd/presentation/screens/home/components/banner_carousel.dart';
import 'package:shopquanaohd/presentation/screens/home/components/flash_sale_section.dart';

class HomePage extends StatefulWidget {
  final dynamic initialFilter;
  const HomePage({super.key, this.initialFilter});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _carouselCtrl = PageController();
  int _carouselIndex = 0;
  Timer? _autoTimer;
  FilterResult? _filter;

  int _tabIndex = 0;

  void _goTo(String route) => Navigator.pushNamed(context, route);

  @override
  void initState() {
    super.initState();

    if (widget.initialFilter is FilterResult) {
      _filter = widget.initialFilter as FilterResult;
    }

    // Auto scroll banner
    _startAutoScroll();
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _carouselCtrl.dispose();
    super.dispose();
  }

  void _startAutoScroll() {
    _autoTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!mounted) return;
      
      // Get banners from provider
      final bannerProv = context.read<BannerProvider>();
      final banners = bannerProv.activeBanners;
      
      if (banners.isEmpty) return;
      
      final next = (_carouselIndex + 1) % banners.length;
      _carouselCtrl.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOut,
      );
    });
  }

  // Lọc theo Filter (giá + category + productType + size)
 List<mdl.Product> _applyFilters(List<mdl.Product> all) {
  final f = _filter;
  if (f == null) return all;

  final double min = f.minPrice ?? double.negativeInfinity;
  final double max = f.maxPrice ?? double.infinity;

  return all.where((p) {
    // Lọc theo giá
    final double price = p.price.toDouble();
    final byPrice = price >= min && price <= max;

    // Lọc theo loại sản phẩm (áo/quần)
    final cat = (p.category ?? '').toLowerCase();
    final byProductType = switch (f.productType) {
      ProductTypeFilter.all => true,
      ProductTypeFilter.ao => cat.contains('áo') || cat.contains('ao') || 
                               cat.contains('polo') || cat.contains('tanktop') || 
                               cat.contains('shirt'),
      ProductTypeFilter.quan => cat.contains('quần') || cat.contains('quan') || 
                                 cat.contains('short') || cat.contains('pant'),
    };

    // Lọc theo size
    final bySize = f.size == null || (p.availableSizes.contains(f.size));

    // Lọc theo category cũ (giữ lại để tương thích)
    final byCat = switch (f.category) {
      CategoryFilter.all => true,
      CategoryFilter.ao => cat == 'áo' || cat.contains('ao'),
      CategoryFilter.quan => cat == 'quần' || cat.contains('quan'),
      CategoryFilter.polo => cat.contains('polo'),
      CategoryFilter.tanktop => cat.contains('tanktop'),
      CategoryFilter.longSleeve =>
          cat.contains('dài') || cat.contains('long') || cat.contains('sleeve'),
    };

    return byPrice && byProductType && bySize && byCat;
  }).toList();
}

  @override
  Widget build(BuildContext context) {
    // ✅ Lấy products từ ProductProvider thay vì hardcoded
    final productProv = context.watch<ProductProvider>();
    
    // Hiển thị loading state
    if (productProv.isLoading && productProv.products.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: const Center(
          child: CircularProgressIndicator(
            color: Color(0xFFDB5D00),
          ),
        ),
      );
    }
    
    // Hiển thị error state
    if (productProv.error != null && productProv.products.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Lỗi: ${productProv.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => productProv.loadProducts(),
                child: const Text('Thử lại'),
              ),
            ],
          ),
        ),
      );
    }
    
    // Dữ liệu từ Firestore
    final allProducts = productProv.products;
    final filtered = _applyFilters(allProducts);
    
    // Flash Sale Provider
    final flashSaleProvider = context.watch<FlashSaleProvider>();

    // Flash Sale = sản phẩm đủ điều kiện (CHỈ KHI Flash Sale đang chạy)
    final flashItems = flashSaleProvider.isFlashSaleActive
        ? filtered
            .where((p) => flashSaleProvider.isProductEligible(p.price))
            .take(10)
            .toList()
        : <mdl.Product>[];

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          children: [
            // ===== TOP BAR =====
            TopBar(onCartTap: () => _goTo('/cart')),
            const SizedBox(height: 14),

            // ===== SEARCH + FILTER =====
            SearchFilterBar(
              onSearchTap: () => showSearch(
                context: context,
                delegate: ProductSearchDelegate(),
              ),
              onFilterTap: () async {
                final res = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FilterScreen(currentFilter: _filter),
                  ),
                ) as FilterResult?;
                if (res != null) setState(() => _filter = res);
              },
            ),
            const SizedBox(height: 16),

            // ===== CAROUSEL =====
            Consumer<BannerProvider>(
              builder: (context, bannerProv, _) {
                final banners = bannerProv.activeBanners;
                
                // Show placeholder if no banners
                if (banners.isEmpty) {
                  return Container(
                    height: 150,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Center(
                      child: Text(
                        'Chưa có banner',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                }
                
                return BannerCarousel(
                  controller: _carouselCtrl,
                  currentIndex: _carouselIndex,
                  banners: banners.map((b) => b.imageUrl).toList(),
                  onPageChanged: (i) => setState(() => _carouselIndex = i),
                );
              },
            ),
            const SizedBox(height: 20),

            // ===== CATEGORY =====
            Row(
              children: [
                const Text('Category', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton(onPressed: () => Navigator.pushNamed(context, '/categories'), child: const Text('See All')),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _CategoryItem(
                    label: 'Áo',
                    svgPath: 'assets/icons/tshirt.svg',
                    onTap: () => Navigator.pushNamed(context, '/category', arguments: FilterResult(category: CategoryFilter.ao)),
                  ),
                  const SizedBox(width: 12),
                  _CategoryItem(
                    label: 'Quần',
                    svgPath: 'assets/icons/pants.svg',
                    onTap: () => Navigator.pushNamed(context, '/category', arguments: FilterResult(category: CategoryFilter.quan)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ===== FLASH SALE =====
            if (flashSaleProvider.isFlashSaleActive && flashItems.isNotEmpty)
              FlashSaleSection(
                products: flashItems,
                timeRemaining: flashSaleProvider.remainingTime,
                onProductTap: (p) => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailsScreen(product: p),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // ===== TẤT CẢ SẢN PHẨM (Grid dùng ItemCard) =====
            Row(
              children: [
                Text(
                  _filter == null ? 'Tất cả sản phẩm' : 'Kết quả lọc (${filtered.length})',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                if (_filter != null)
                  TextButton(onPressed: () => setState(() => _filter = null), child: const Text('Clear')),
              ],
            ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: filtered.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 0.70,
              ),
              itemBuilder: (_, i) => ItemCard(
                product: filtered[i],
                press: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailsScreen(product: filtered[i]),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),

      // ===== BOTTOM NAV (màu cam, bo cong, chỉ icon) =====
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Container(
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFFFF7A00),
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(color: const Color(0xFFFF7A00).withValues(alpha: .35), blurRadius: 18, offset: const Offset(0, 10)),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _NavPillIcon(
                  svgPath: 'assets/icons/home.svg',
                  active: _tabIndex == 0,
                  onTap: () => setState(() => _tabIndex = 0),
                ),
                _NavPillIcon(
                  svgPath: 'assets/icons/user.svg',
                  active: _tabIndex == 1,
                  onTap: () {
                    setState(() => _tabIndex = 1);
                    _goTo('/profile');
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===================== Widgets con =====================

class _CategoryItem extends StatelessWidget {
  final String label;
  final String svgPath;
  final VoidCallback onTap;
  const _CategoryItem({required this.label, required this.svgPath, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, borderRadius: BorderRadius.circular(14),
      child: Column(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(color: const Color(0xFFF4F4F4), borderRadius: BorderRadius.circular(999)),
            child: Center(
              child: SvgPicture.asset(svgPath, width: 28, height: 28,
                  colorFilter: const ColorFilter.mode(Colors.black87, BlendMode.srcIn)),
            ),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

class _NavPillIcon extends StatelessWidget {
  final String svgPath;
  final bool active;
  final VoidCallback onTap;
  const _NavPillIcon({required this.svgPath, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        width: 56, height: 40,
        decoration: BoxDecoration(
          color: active ? Colors.white24 : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Center(
          child: SvgPicture.asset(svgPath, width: 24, height: 24,
              colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn)),
        ),
      ),
    );
  }
}
