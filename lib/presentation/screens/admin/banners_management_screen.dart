import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../data/models/banner.dart';
import '../../../data/services/cloudinary_service.dart';
import '../../../presentation/providers/banner_provider.dart';

class BannersManagementScreen extends StatefulWidget {
  const BannersManagementScreen({super.key});

  @override
  State<BannersManagementScreen> createState() => _BannersManagementScreenState();
}

class _BannersManagementScreenState extends State<BannersManagementScreen> {
  @override
  void initState() {
    super.initState();
    // Listen to realtime updates
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<BannerProvider>().listenToAllBanners();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý Banner'),
        backgroundColor: const Color(0xFFDB5D00),
      ),
      body: Consumer<BannerProvider>(
        builder: (context, provider, _) {
          // Show error if any
          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
                  const SizedBox(height: 16),
                  Text(
                    'Lỗi: ${provider.error}',
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<BannerProvider>().listenToAllBanners();
                    },
                    child: const Text('Thử lại'),
                  ),
                ],
              ),
            );
          }

          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final banners = provider.banners;
          
          debugPrint('[BannersManagementScreen] Banners count: ${banners.length}');

          if (banners.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.image_not_supported, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Chưa có banner nào',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => _showAddBannerDialog(context),
                    icon: const Icon(Icons.add),
                    label: const Text('Thêm Banner'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDB5D00),
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              // Header with Add button
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      '${banners.length} banners',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: () => _showAddBannerDialog(context),
                      icon: const Icon(Icons.add, size: 20),
                      label: const Text('Thêm mới'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDB5D00),
                      ),
                    ),
                  ],
                ),
              ),

              // Banner list
              Expanded(
                child: ReorderableListView.builder(
                  itemCount: banners.length,
                  onReorder: (oldIndex, newIndex) => _reorderBanners(oldIndex, newIndex, banners),
                  itemBuilder: (context, index) {
                    final banner = banners[index];
                    return _BannerCard(
                      key: ValueKey(banner.id),
                      banner: banner,
                      onEdit: () => _showEditBannerDialog(context, banner),
                      onDelete: () => _deleteBanner(context, banner.id),
                      onToggleStatus: () => _toggleStatus(banner.id, !banner.isActive),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _reorderBanners(int oldIndex, int newIndex, List<BannerModel> banners) async {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    
    final reorderedBanners = List<BannerModel>.from(banners);
    final item = reorderedBanners.removeAt(oldIndex);
    reorderedBanners.insert(newIndex, item);
    
    final bannerIds = reorderedBanners.map((b) => b.id).toList();
    await context.read<BannerProvider>().reorderBanners(bannerIds);
  }

  Future<void> _toggleStatus(String bannerId, bool isActive) async {
    await context.read<BannerProvider>().toggleBannerStatus(bannerId, isActive);
  }

  Future<void> _deleteBanner(BuildContext context, String bannerId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xóa banner'),
        content: const Text('Bạn có chắc muốn xóa banner này?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final success = await context.read<BannerProvider>().deleteBanner(bannerId);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã xóa banner')),
        );
      }
    }
  }

  Future<void> _showAddBannerDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => const _BannerFormDialog(),
    );
  }

  Future<void> _showEditBannerDialog(BuildContext context, BannerModel banner) async {
    await showDialog(
      context: context,
      builder: (context) => _BannerFormDialog(banner: banner),
    );
  }
}

class _BannerCard extends StatelessWidget {
  final BannerModel banner;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onToggleStatus;

  const _BannerCard({
    super.key,
    required this.banner,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                banner.imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: Colors.grey[200],
                    child: const Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (_, __, ___) => Container(
                  color: Colors.grey[200],
                  child: const Icon(Icons.broken_image, size: 48, color: Colors.grey),
                ),
              ),
            ),
          ),

          // Banner info
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                // Drag handle
                const Icon(Icons.drag_indicator, color: Colors.grey),
                const SizedBox(width: 8),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (banner.title != null) ...[
                        Text(
                          banner.title!,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                      ],
                      Text(
                        'Thứ tự: ${banner.order + 1}',
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),

                // Status toggle
                Switch(
                  value: banner.isActive,
                  onChanged: (_) => onToggleStatus(),
                  activeTrackColor: Colors.green,
                ),

                // Actions
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: onEdit,
                  color: Colors.blue,
                ),
                IconButton(
                  icon: const Icon(Icons.delete, size: 20),
                  onPressed: onDelete,
                  color: Colors.red,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BannerFormDialog extends StatefulWidget {
  final BannerModel? banner;

  const _BannerFormDialog({this.banner});

  @override
  State<_BannerFormDialog> createState() => _BannerFormDialogState();
}

class _BannerFormDialogState extends State<_BannerFormDialog> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _actionUrlController = TextEditingController();
  final _imageUrlController = TextEditingController();
  
  File? _selectedImage;
  bool _isUploading = false;
  bool _showUrlInput = true; // Mặc định hiện input URL

  bool get isEditing => widget.banner != null;

  @override
  void initState() {
    super.initState();
    if (isEditing) {
      _titleController.text = widget.banner!.title ?? '';
      _descriptionController.text = widget.banner!.description ?? '';
      _actionUrlController.text = widget.banner!.actionUrl ?? '';
      _imageUrlController.text = widget.banner!.imageUrl;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _actionUrlController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(isEditing ? 'Sửa Banner' : 'Thêm Banner'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image preview
              if (_imageUrlController.text.isNotEmpty || _selectedImage != null)
                Container(
                  height: 150,
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: _selectedImage != null
                        ? Image.file(_selectedImage!, fit: BoxFit.cover)
                        : Image.network(
                            _imageUrlController.text,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: Colors.grey[200],
                              child: const Center(
                                child: Icon(Icons.broken_image, size: 48, color: Colors.grey),
                              ),
                            ),
                          ),
                  ),
                ),

              // Toggle between URL input and Upload
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(
                    value: true,
                    label: Text('Dán link'),
                    icon: Icon(Icons.link, size: 18),
                  ),
                  ButtonSegment(
                    value: false,
                    label: Text('Upload ảnh'),
                    icon: Icon(Icons.upload, size: 18),
                  ),
                ],
                selected: {_showUrlInput},
                onSelectionChanged: (Set<bool> selected) {
                  setState(() => _showUrlInput = selected.first);
                },
              ),

              const SizedBox(height: 16),

              // Image URL input or Upload button
              if (_showUrlInput)
                TextFormField(
                  controller: _imageUrlController,
                  style: const TextStyle(color: Colors.black),
                  decoration: const InputDecoration(
                    labelText: 'Link ảnh Cloudinary *',
                    hintText: 'https://res.cloudinary.com/...',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.image),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập link ảnh';
                    }
                    if (!value.startsWith('http')) {
                      return 'Link không hợp lệ';
                    }
                    return null;
                  },
                  onChanged: (value) {
                    // Auto refresh preview
                    if (value.isNotEmpty && value.startsWith('http')) {
                      setState(() {});
                    }
                  },
                )
              else
                OutlinedButton.icon(
                  onPressed: _isUploading ? null : _pickAndUploadImage,
                  icon: _isUploading
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.upload),
                  label: Text(_isUploading ? 'Đang upload...' : 'Chọn ảnh từ thư viện'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 48),
                  ),
                ),

              const SizedBox(height: 16),

              // Title
              TextFormField(
                controller: _titleController,
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Tiêu đề (tùy chọn)',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 16),

              // Description
              TextFormField(
                controller: _descriptionController,
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Mô tả (tùy chọn)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
              ),

              const SizedBox(height: 16),

              // Action URL
              TextFormField(
                controller: _actionUrlController,
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Link (tùy chọn)',
                  hintText: '/product/id hoặc /category/ao',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Hủy'),
        ),
        ElevatedButton(
          onPressed: _isUploading ? null : _saveBanner,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFDB5D00),
          ),
          child: Text(isEditing ? 'Cập nhật' : 'Thêm'),
        ),
      ],
    );
  }

  Future<void> _pickAndUploadImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile == null) return;

    setState(() {
      _selectedImage = File(pickedFile.path);
      _isUploading = true;
    });

    try {
      final cloudinary = CloudinaryService();
      final imageUrl = await cloudinary.uploadImage(
        pickedFile.path,
        folder: 'banners',
      );

      if (imageUrl != null) {
        setState(() {
          _imageUrlController.text = imageUrl;
          _isUploading = false;
        });
      } else {
        throw Exception('Upload failed');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Lỗi upload ảnh: $e')),
        );
      }
      setState(() => _isUploading = false);
    }
  }

  Future<void> _saveBanner() async {
    if (!_formKey.currentState!.validate()) return;

    final provider = context.read<BannerProvider>();
    
    if (isEditing) {
      // Update existing banner
      final updatedBanner = widget.banner!.copyWith(
        imageUrl: _imageUrlController.text,
        title: _titleController.text.isEmpty ? null : _titleController.text,
        description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
        actionUrl: _actionUrlController.text.isEmpty ? null : _actionUrlController.text,
        updatedAt: DateTime.now(),
      );
      
      final success = await provider.updateBanner(widget.banner!.id, updatedBanner);
      if (success && mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã cập nhật banner')),
        );
      }
    } else {
      // Add new banner
      final newBanner = BannerModel(
        id: '',
        imageUrl: _imageUrlController.text,
        order: provider.banners.length,
        title: _titleController.text.isEmpty ? null : _titleController.text,
        description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
        actionUrl: _actionUrlController.text.isEmpty ? null : _actionUrlController.text,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      
      final success = await provider.addBanner(newBanner);
      if (success && mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã thêm banner')),
        );
      }
    }
  }
}
