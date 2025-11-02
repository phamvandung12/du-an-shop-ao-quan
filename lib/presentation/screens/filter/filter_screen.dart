import 'package:flutter/material.dart';

enum CategoryFilter { all, ao, quan, polo, tanktop, longSleeve }

enum ProductTypeFilter { all, ao, quan }

class FilterResult {
  final CategoryFilter category;
  final ProductTypeFilter productType;
  final double? minPrice;
  final double? maxPrice;
  final String? size;
  
  const FilterResult({
    this.category = CategoryFilter.all,
    this.productType = ProductTypeFilter.all,
    this.minPrice,
    this.maxPrice,
    this.size,
  });
}

class FilterScreen extends StatefulWidget {
  final FilterResult? currentFilter;
  
  const FilterScreen({super.key, this.currentFilter});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  late ProductTypeFilter _selectedProductType;
  late String? _selectedSize;
  late double _minPrice;
  late double _maxPrice;
  late RangeValues _priceRange;
  
  final List<String> _availableSizes = ['S', 'M', 'L', 'XL', 'XXL'];
  
  @override
  void initState() {
    super.initState();
    _selectedProductType = widget.currentFilter?.productType ?? ProductTypeFilter.all;
    _selectedSize = widget.currentFilter?.size;
    _minPrice = widget.currentFilter?.minPrice ?? 0;
    _maxPrice = widget.currentFilter?.maxPrice ?? 500000;
    _priceRange = RangeValues(_minPrice, _maxPrice);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bộ lọc'),
        actions: [
          TextButton(
            onPressed: _resetFilters,
            child: const Text(
              'Đặt lại',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Lọc theo loại sản phẩm
                _buildSectionTitle('Loại sản phẩm'),
                const SizedBox(height: 8),
                _buildProductTypeFilter(),
                
                const SizedBox(height: 24),
                
                // Lọc theo giá
                _buildSectionTitle('Khoảng giá'),
                const SizedBox(height: 8),
                _buildPriceFilter(),
                
                const SizedBox(height: 24),
                
                // Lọc theo size
                _buildSectionTitle('Size'),
                const SizedBox(height: 8),
                _buildSizeFilter(),
              ],
            ),
          ),
          
          // Apply button
          _buildApplyButton(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildProductTypeFilter() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _buildFilterChip(
          label: 'Tất cả',
          isSelected: _selectedProductType == ProductTypeFilter.all,
          onTap: () {
            setState(() {
              _selectedProductType = ProductTypeFilter.all;
            });
          },
        ),
        _buildFilterChip(
          label: 'Áo',
          isSelected: _selectedProductType == ProductTypeFilter.ao,
          onTap: () {
            setState(() {
              _selectedProductType = ProductTypeFilter.ao;
            });
          },
        ),
        _buildFilterChip(
          label: 'Quần',
          isSelected: _selectedProductType == ProductTypeFilter.quan,
          onTap: () {
            setState(() {
              _selectedProductType = ProductTypeFilter.quan;
            });
          },
        ),
      ],
    );
  }

  Widget _buildPriceFilter() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RangeSlider(
          values: _priceRange,
          min: 0,
          max: 500000,
          divisions: 50,
          activeColor: Colors.orange,
          labels: RangeLabels(
            '${_priceRange.start.round()}₫',
            '${_priceRange.end.round()}₫',
          ),
          onChanged: (RangeValues values) {
            setState(() {
              _priceRange = values;
            });
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Từ: ${_formatPrice(_priceRange.start)}',
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
            Text(
              'Đến: ${_formatPrice(_priceRange.end)}',
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSizeFilter() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        _buildFilterChip(
          label: 'Tất cả',
          isSelected: _selectedSize == null,
          onTap: () {
            setState(() {
              _selectedSize = null;
            });
          },
        ),
        ..._availableSizes.map((size) {
          return _buildFilterChip(
            label: size,
            isSelected: _selectedSize == size,
            onTap: () {
              setState(() {
                _selectedSize = size;
              });
            },
          );
        }),
      ],
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange : Colors.grey[200],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.orange : Colors.grey[300]!,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildApplyButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: _applyFilters,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Áp dụng',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  String _formatPrice(double price) {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(1)}M₫';
    } else if (price >= 1000) {
      return '${(price / 1000).toStringAsFixed(0)}K₫';
    }
    return '${price.round()}₫';
  }

  void _resetFilters() {
    setState(() {
      _selectedProductType = ProductTypeFilter.all;
      _selectedSize = null;
      _priceRange = const RangeValues(0, 500000);
    });
  }

  void _applyFilters() {
    final result = FilterResult(
      productType: _selectedProductType,
      minPrice: _priceRange.start > 0 ? _priceRange.start : null,
      maxPrice: _priceRange.end < 500000 ? _priceRange.end : null,
      size: _selectedSize,
    );
    Navigator.pop(context, result);
  }
}
