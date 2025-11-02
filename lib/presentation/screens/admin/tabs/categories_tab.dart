import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/category_provider.dart';
import '../../../../data/models/category.dart';

/// Categories Tab - Quản lý danh mục sản phẩm
class CategoriesTab extends StatefulWidget {
  const CategoriesTab({super.key});

  @override
  State<CategoriesTab> createState() => _CategoriesTabState();
}

class _CategoriesTabState extends State<CategoriesTab> {
  String? _expandedCategoryId;

  @override
  void initState() {
    super.initState();
    // Load categories when tab opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CategoryProvider>().loadCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = context.watch<CategoryProvider>();
    final categories = categoryProvider.categories;

    return Column(
      children: [
        // Header with Add Category button
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Danh mục sản phẩm',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: _showAddCategoryDialog,
                icon: const Icon(Icons.add),
                label: const Text('Thêm danh mục'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDB5D00),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),

        // Categories List
        Expanded(
          child: categoryProvider.isLoading
              ? const Center(child: CircularProgressIndicator())
              : categories.isEmpty
                  ? _buildEmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: categories.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (ctx, i) {
                        final category = categories[i];
                        return _buildCategoryCard(category);
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.category_outlined, size: 80, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          Text(
            'Chưa có danh mục nào',
            style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _showAddCategoryDialog,
            child: const Text('Thêm danh mục đầu tiên'),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _initializeDefaultCategories,
            icon: const Icon(Icons.download),
            label: const Text('Khởi tạo dữ liệu mặc định'),
          ),
        ],
      ),
    );
  }

  Future<void> _initializeDefaultCategories() async {
    final provider = context.read<CategoryProvider>();
    await provider.initializeDefaultCategories();
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✅ Đã khởi tạo danh mục mặc định'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Widget _buildCategoryCard(Category category) {
    final isExpanded = _expandedCategoryId == category.id;
    final subcategories = category.subcategories;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // Category Header
          ListTile(
            leading: const Icon(Icons.category, color: Color(0xFFDB5D00)),
            title: Text(
              category.name,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Text('${subcategories.length} phân loại'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.add_circle_outline, color: Colors.blue),
                  onPressed: () => _showAddSubcategoryDialog(category),
                  tooltip: 'Thêm phân loại',
                ),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _showEditCategoryDialog(category),
                  tooltip: 'Sửa danh mục',
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteCategory(category),
                  tooltip: 'Xóa danh mục',
                ),
                IconButton(
                  icon: Icon(isExpanded ? Icons.expand_less : Icons.expand_more),
                  onPressed: () {
                    setState(() {
                      _expandedCategoryId = isExpanded ? null : category.id;
                    });
                  },
                ),
              ],
            ),
          ),

          // Subcategories (Expandable)
          if (isExpanded && subcategories.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(12),
                  bottomRight: Radius.circular(12),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(),
                  const Text(
                    'Phân loại:',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: subcategories
                        .map((sub) => _buildSubcategoryChip(category, sub))
                        .toList(),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSubcategoryChip(Category category, String subcategory) {
    return Chip(
      label: Text(subcategory),
      deleteIcon: const Icon(Icons.close, size: 18),
      onDeleted: () => _deleteSubcategory(category, subcategory),
      backgroundColor: Colors.orange.shade50,
      labelStyle: TextStyle(color: Colors.orange.shade700),
    );
  }

  // Dialog: Add Category
  void _showAddCategoryDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Thêm danh mục mới'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Tên danh mục',
            hintText: 'VD: Giày dép',
            border: OutlineInputBorder(),
            labelStyle: TextStyle(color: Colors.black87),
            hintStyle: TextStyle(color: Colors.black54),
          ),
          style: const TextStyle(color: Colors.black),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () async {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                Navigator.pop(ctx);
                final provider = context.read<CategoryProvider>();
                final success = await provider.addCategory(name);
                
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(success 
                          ? '✅ Đã thêm danh mục "$name"' 
                          : '❌ Thêm thất bại'),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDB5D00),
              foregroundColor: Colors.white,
            ),
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  // Dialog: Edit Category
  void _showEditCategoryDialog(Category category) {
    final controller = TextEditingController(text: category.name);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Sửa danh mục'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Tên danh mục',
            border: OutlineInputBorder(),
            labelStyle: TextStyle(color: Colors.black87),
          ),
          style: const TextStyle(color: Colors.black),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () async {
              final newName = controller.text.trim();
              if (newName.isNotEmpty && newName != category.name) {
                Navigator.pop(ctx);
                final provider = context.read<CategoryProvider>();
                final success = await provider.updateCategoryName(category.id, newName);
                
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(success 
                          ? '✅ Đã đổi tên thành "$newName"' 
                          : '❌ Cập nhật thất bại'),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
  }

  // Dialog: Add Subcategory
  void _showAddSubcategoryDialog(Category category) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Thêm phân loại cho "${category.name}"'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Tên phân loại',
            hintText: 'VD: Áo thun cổ tròn',
            border: OutlineInputBorder(),
            labelStyle: TextStyle(color: Colors.black87),
            hintStyle: TextStyle(color: Colors.black54),
          ),
          style: const TextStyle(color: Colors.black),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () async {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                Navigator.pop(ctx);
                final provider = context.read<CategoryProvider>();
                final success = await provider.addSubcategory(category.id, name);
                
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(success 
                          ? '✅ Đã thêm phân loại "$name"' 
                          : '❌ Thêm thất bại'),
                      backgroundColor: success ? Colors.green : Colors.red,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFDB5D00),
              foregroundColor: Colors.white,
            ),
            child: const Text('Thêm'),
          ),
        ],
      ),
    );
  }

  // Delete Category
  void _deleteCategory(Category category) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc muốn xóa danh mục "${category.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final provider = context.read<CategoryProvider>();
              final success = await provider.deleteCategory(category.id);
              
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success 
                        ? '✅ Đã xóa danh mục "${category.name}"' 
                        : '❌ Xóa thất bại'),
                    backgroundColor: success ? Colors.red : Colors.grey,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
  }

  // Delete Subcategory
  void _deleteSubcategory(Category category, String subcategory) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Xóa phân loại "$subcategory" khỏi "${category.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final provider = context.read<CategoryProvider>();
              final success = await provider.removeSubcategory(category.id, subcategory);
              
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success 
                        ? '✅ Đã xóa phân loại "$subcategory"' 
                        : '❌ Xóa thất bại'),
                    backgroundColor: success ? Colors.red : Colors.grey,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
  }
}
