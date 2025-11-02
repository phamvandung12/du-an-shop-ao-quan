import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/product.dart';
import '../../providers/product_provider.dart';

/// Product Form Screen - Thêm/Sửa sản phẩm
class ProductFormScreen extends StatefulWidget {
  final Product? product; // null = add mode, non-null = edit mode

  const ProductFormScreen({super.key, this.product});

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _priceController;
  late TextEditingController _imageController;

  String? _selectedCategory;
  String? _selectedSubcategory;
  Color _selectedColor = Colors.transparent; // Không dùng color picker nữa
  List<String> _selectedSizes = [];

  bool _isLoading = false;

  final List<String> _categories = ['Áo', 'Quần'];
  final Map<String, List<String>> _subcategories = {
    'Áo': ['Tee', 'Polo', 'Tanktop', 'Long-sleeve'],
    'Quần': ['Short', 'Dài'],
  };
  final List<String> _allSizes = ['S', 'M', 'L', 'XL', 'XXL'];

  @override
  void initState() {
    super.initState();
    final p = widget.product;
    _titleController = TextEditingController(text: p?.title ?? '');
    _descController = TextEditingController(text: p?.description ?? '');
    _priceController = TextEditingController(text: p != null ? '${p.price}' : '');
    _imageController = TextEditingController(text: p?.image ?? '');

    _selectedCategory = p?.category;
    _selectedSubcategory = p?.subcategory;
    _selectedColor = p?.color ?? Colors.transparent;
    _selectedSizes = p?.availableSizes ?? [];
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _priceController.dispose();
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditMode = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditMode ? 'Sửa sản phẩm' : 'Thêm sản phẩm'),
        backgroundColor: const Color(0xFFDB5D00),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Title
            TextFormField(
              controller: _titleController,
              decoration: _inputDecoration('Tên sản phẩm', Icons.title),
              style: const TextStyle(color: Colors.black),
              validator: (v) => v == null || v.trim().isEmpty ? 'Vui lòng nhập tên' : null,
            ),
            const SizedBox(height: 16),

            // Description
            TextFormField(
              controller: _descController,
              decoration: _inputDecoration('Mô tả', Icons.description),
              style: const TextStyle(color: Colors.black),
              maxLines: 3,
              validator: (v) => v == null || v.trim().isEmpty ? 'Vui lòng nhập mô tả' : null,
            ),
            const SizedBox(height: 16),

            // Price
            TextFormField(
              controller: _priceController,
              decoration: _inputDecoration('Giá (\$)', Icons.attach_money),
              style: const TextStyle(color: Colors.black),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return 'Vui lòng nhập giá';
                final price = int.tryParse(v);
                if (price == null || price <= 0) return 'Giá phải > 0';
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Image URL
            TextFormField(
              controller: _imageController,
              decoration: _inputDecoration('URL ảnh (Cloudinary)', Icons.image),
              style: const TextStyle(color: Colors.black),
              validator: (v) => v == null || v.trim().isEmpty ? 'Vui lòng nhập URL ảnh' : null,
            ),
            const SizedBox(height: 16),

            // Category
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: _inputDecoration('Danh mục', Icons.category),
              style: const TextStyle(color: Colors.black, fontSize: 16),
              dropdownColor: Colors.white,
              items: _categories
                  .map((cat) => DropdownMenuItem(value: cat, child: Text(cat, style: const TextStyle(color: Colors.black))))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  _selectedCategory = val;
                  _selectedSubcategory = null; // reset subcategory
                });
              },
              validator: (v) => v == null ? 'Vui lòng chọn danh mục' : null,
            ),
            const SizedBox(height: 16),

            // Subcategory
            if (_selectedCategory != null)
              DropdownButtonFormField<String>(
                key: ValueKey(_selectedCategory), // Force rebuild when category changes
                initialValue: _selectedSubcategory,
                decoration: _inputDecoration('Loại sản phẩm', Icons.style),
                style: const TextStyle(color: Colors.black, fontSize: 16),
                dropdownColor: Colors.white,
                items: (_subcategories[_selectedCategory] ?? [])
                    .map((sub) => DropdownMenuItem(value: sub, child: Text(sub, style: const TextStyle(color: Colors.black))))
                    .toList(),
                onChanged: (val) => setState(() => _selectedSubcategory = val),
              ),
            const SizedBox(height: 16),

            // Sizes
            _buildSizeSelector(),
            const SizedBox(height: 24),

            // Preview
            if (_imageController.text.isNotEmpty) _buildImagePreview(),
            const SizedBox(height: 24),

            // Save Button
            ElevatedButton(
              onPressed: _isLoading ? null : _saveProduct,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDB5D00),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                    )
                  : Text(
                      isEditMode ? 'Cập nhật' : 'Thêm sản phẩm',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: Colors.black54),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      labelStyle: const TextStyle(color: Colors.black87),
      hintStyle: const TextStyle(color: Colors.black54),
    );
  }

  Widget _buildSizeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Kích cỡ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: _allSizes.map((size) {
            final isSelected = _selectedSizes.contains(size);
            return FilterChip(
              label: Text(size),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  if (selected) {
                    _selectedSizes.add(size);
                  } else {
                    _selectedSizes.remove(size);
                  }
                });
              },
              selectedColor: const Color(0xFFDB5D00),
              checkmarkColor: Colors.white,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
            );
          }).toList(),
        ),
        if (_selectedSizes.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text('Vui lòng chọn ít nhất 1 size', style: TextStyle(color: Colors.red, fontSize: 12)),
          ),
      ],
    );
  }

  Widget _buildImagePreview() {
    final imageUrl = _imageController.text.trim();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Xem trước:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: _buildImageWidget(imageUrl),
        ),
      ],
    );
  }

  Widget _buildImageWidget(String imagePath) {
    // Network image (Cloudinary)
    if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
      return Image.network(
        imagePath,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            height: 200,
            width: double.infinity,
            color: Colors.grey.shade200,
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                    : null,
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 200,
            width: double.infinity,
            color: Colors.grey.shade200,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.broken_image, size: 48, color: Colors.grey),
                SizedBox(height: 8),
                Text('Lỗi tải ảnh', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        },
      );
    }
    
    // Asset image
    if (imagePath.startsWith('assets/')) {
      return Image.asset(
        imagePath,
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 200,
            width: double.infinity,
            color: Colors.grey.shade200,
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.image_not_supported, size: 48, color: Colors.grey),
                SizedBox(height: 8),
                Text('Không tìm thấy ảnh', style: TextStyle(color: Colors.grey)),
              ],
            ),
          );
        },
      );
    }

    // Invalid path
    return Container(
      height: 200,
      width: double.infinity,
      color: Colors.grey.shade200,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image, size: 48, color: Colors.grey),
          SizedBox(height: 8),
          Text('URL ảnh không hợp lệ', style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedSizes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng chọn ít nhất 1 size')),
      );
      return;
    }

    setState(() => _isLoading = true);

    final product = Product(
      id: widget.product?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      price: int.parse(_priceController.text.trim()),
      image: _imageController.text.trim(),
      color: _selectedColor,
      availableSizes: _selectedSizes,
      category: _selectedCategory,
      subcategory: _selectedSubcategory,
    );

    final provider = context.read<ProductProvider>();
    final success = widget.product == null
        ? await provider.addProduct(product)
        : await provider.updateProduct(product.id, product);

    setState(() => _isLoading = false);

    if (mounted) {
      if (success) {
        Navigator.pop(context, true); // return true = success
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.error ?? 'Có lỗi xảy ra'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
