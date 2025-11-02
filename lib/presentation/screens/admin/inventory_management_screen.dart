import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../data/models/product.dart';
import '../../../data/services/product_service.dart';

class InventoryManagementScreen extends StatefulWidget {
  final Product product;

  const InventoryManagementScreen({
    super.key,
    required this.product,
  });

  @override
  State<InventoryManagementScreen> createState() =>
      _InventoryManagementScreenState();
}

class _InventoryManagementScreenState
    extends State<InventoryManagementScreen> {
  final _productService = ProductService();
  final Map<String, TextEditingController> _controllers = {};
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    for (var size in widget.product.availableSizes) {
      final currentStock = widget.product.inventory[size] ?? 0;
      _controllers[size] = TextEditingController(text: currentStock.toString());
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý tồn kho'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade100,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: _buildProductImage(widget.product.image, 80, 80),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.product.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${widget.product.price}₫',
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Tổng tồn kho: ${widget.product.getTotalStock()}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Nhập số lượng tồn kho cho từng size:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                ...widget.product.availableSizes.map((size) {
                  return _buildSizeInventoryField(size);
                }),
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 16),
                _buildQuickActions(),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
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
        child: ElevatedButton(
          onPressed: _isSaving ? null : _saveInventory,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: _isSaving
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : const Text(
                  'Lưu thay đổi',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
        ),
      ),
    );
  }

  Widget _buildSizeInventoryField(String size) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Center(
              child: Text(
                size,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: TextField(
              controller: _controllers[size],
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                labelText: 'Số lượng',
                hintText: '0',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixIcon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove_circle_outline),
                      onPressed: () => _decrementStock(size),
                      color: Colors.red,
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline),
                      onPressed: () => _incrementStock(size),
                      color: Colors.green,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Thao tác nhanh:',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildQuickActionChip(
              'Đặt tất cả = 0',
              Icons.block,
              Colors.red,
              () => _setAllSizes(0),
            ),
            _buildQuickActionChip(
              'Đặt tất cả = 10',
              Icons.inventory,
              Colors.blue,
              () => _setAllSizes(10),
            ),
            _buildQuickActionChip(
              'Đặt tất cả = 50',
              Icons.inventory_2,
              Colors.green,
              () => _setAllSizes(50),
            ),
            _buildQuickActionChip(
              'Thêm 10 cho tất cả',
              Icons.add,
              Colors.purple,
              () => _addToAllSizes(10),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickActionChip(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Chip(
        avatar: Icon(icon, size: 18, color: color),
        label: Text(label),
        backgroundColor: color.withValues(alpha: 0.1),
        side: BorderSide(color: color.withValues(alpha: 0.3)),
      ),
    );
  }

  void _incrementStock(String size) {
    final controller = _controllers[size]!;
    final current = int.tryParse(controller.text) ?? 0;
    controller.text = (current + 1).toString();
  }

  void _decrementStock(String size) {
    final controller = _controllers[size]!;
    final current = int.tryParse(controller.text) ?? 0;
    if (current > 0) {
      controller.text = (current - 1).toString();
    }
  }

  void _setAllSizes(int value) {
    setState(() {
      for (var controller in _controllers.values) {
        controller.text = value.toString();
      }
    });
  }

  void _addToAllSizes(int value) {
    setState(() {
      for (var controller in _controllers.values) {
        final current = int.tryParse(controller.text) ?? 0;
        controller.text = (current + value).toString();
      }
    });
  }

  Future<void> _saveInventory() async {
    setState(() => _isSaving = true);

    try {
      final Map<String, int> newInventory = {};
      
      for (var entry in _controllers.entries) {
        final size = entry.key;
        final text = entry.value.text.trim();
        final quantity = int.tryParse(text) ?? 0;
        newInventory[size] = quantity;
      }

      final updatedProduct = widget.product.copyWith(
        inventory: newInventory,
      );

      await _productService.updateProduct(widget.product.id, updatedProduct);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đã cập nhật tồn kho'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Lỗi: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  Widget _buildProductImage(String imagePath, double width, double height) {
    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(imagePath, width: width, height: height, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(width: width, height: height, color: Colors.grey.shade300, child: const Icon(Icons.broken_image)));
    }
    if (imagePath.startsWith('assets/')) {
      return Image.asset(imagePath, width: width, height: height, fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(width: width, height: height, color: Colors.grey.shade300, child: const Icon(Icons.image_not_supported)));
    }
    return Container(width: width, height: height, color: Colors.grey.shade300, child: const Icon(Icons.image));
  }
}
