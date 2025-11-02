import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/address.dart';
import '../../providers/address_provider.dart';
import '../../providers/auth_provider.dart';
import 'add_address_screen.dart';
import 'address_detail_screen.dart';

/// Màn hình danh sách địa chỉ
class AddressListScreen extends StatefulWidget {
  final bool isSelectMode; // true = chọn địa chỉ, false = quản lý địa chỉ

  const AddressListScreen({
    super.key,
    this.isSelectMode = true,
  });

  @override
  State<AddressListScreen> createState() => _AddressListScreenState();
}

class _AddressListScreenState extends State<AddressListScreen> {
  @override
  void initState() {
    super.initState();
    _setupAddressListener();
  }

  void _setupAddressListener() {
    final authProvider = context.read<AuthProvider>();
    final addressProvider = context.read<AddressProvider>();

    if (authProvider.user != null) {
      // Use listener for real-time updates
      addressProvider.listenToAddresses(authProvider.user!.uid);
    }
  }

  Future<void> _loadAddresses() async {
    final authProvider = context.read<AuthProvider>();
    final addressProvider = context.read<AddressProvider>();

    if (authProvider.user != null) {
      await addressProvider.loadAddresses(authProvider.user!.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final addressProvider = context.watch<AddressProvider>();
    final authProvider = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isSelectMode ? 'Chọn địa chỉ nhận hàng' : 'Địa chỉ của tôi'),
        backgroundColor: Colors.orange,
      ),
      body: addressProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : addressProvider.addresses.isEmpty
              ? _buildEmptyState()
              : _buildAddressList(addressProvider, authProvider),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _navigateToAddAddress(),
        backgroundColor: Colors.orange,
        icon: const Icon(Icons.add),
        label: const Text('Thêm địa chỉ mới'),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.location_off,
            size: 100,
            color: Colors.grey[300],
          ),
          const SizedBox(height: 16),
          Text(
            'Chưa có địa chỉ nào',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Thêm địa chỉ nhận hàng để tiếp tục',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildAddressList(AddressProvider provider, AuthProvider authProvider) {
    return RefreshIndicator(
      onRefresh: _loadAddresses,
      child: ListView.builder(
        padding: const EdgeInsets.only(bottom: 80),
        itemCount: provider.addresses.length,
        itemBuilder: (context, index) {
          final address = provider.addresses[index];
          return _buildAddressCard(address, provider, authProvider);
        },
      ),
    );
  }

  Widget _buildAddressCard(
    Address address,
    AddressProvider provider,
    AuthProvider authProvider,
  ) {
    final isSelected = provider.selectedAddress?.id == address.id;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: isSelected ? 4 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? Colors.orange : Colors.transparent,
          width: 2,
        ),
      ),
      child: InkWell(
        onTap: () => _navigateToAddressDetail(address),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header với tên và default badge
              Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Text(
                          address.fullName,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (address.isDefault)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Mặc định',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (isSelected && widget.isSelectMode)
                    const Icon(
                      Icons.check_circle,
                      color: Colors.orange,
                      size: 24,
                    ),
                ],
              ),
              const SizedBox(height: 8),

              // Phone number
              Row(
                children: [
                  const Icon(Icons.phone, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    address.phoneNumber,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Full address
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      address.fullAddress,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!address.isDefault)
                    TextButton.icon(
                      onPressed: () => _setAsDefault(
                        authProvider.user!.uid,
                        address.id,
                        provider,
                      ),
                      icon: const Icon(Icons.star_border, size: 18),
                      label: const Text('Đặt mặc định'),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.orange,
                      ),
                    ),
                  TextButton.icon(
                    onPressed: () => _navigateToEditAddress(address),
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text('Sửa'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.blue,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _confirmDelete(address, provider),
                    icon: const Icon(Icons.delete, size: 18),
                    label: const Text('Xóa'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _navigateToAddAddress() async {
    final result = await Navigator.push<Address>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddAddressScreen(),
      ),
    );

    if (result != null && widget.isSelectMode && mounted) {
      Navigator.pop(context, result);
    }
  }

  Future<void> _navigateToAddressDetail(Address address) async {
    final result = await Navigator.push<Address>(
      context,
      MaterialPageRoute(
        builder: (context) => AddressDetailScreen(
          address: address,
          isSelectMode: widget.isSelectMode,
        ),
      ),
    );

    // Nếu đang ở chế độ chọn địa chỉ và có kết quả trả về
    if (result != null && widget.isSelectMode && mounted) {
      Navigator.pop(context, result);
    }
  }

  Future<void> _navigateToEditAddress(Address address) async {
    final result = await Navigator.push<Address>(
      context,
      MaterialPageRoute(
        builder: (context) => AddAddressScreen(address: address),
      ),
    );

    if (result != null && widget.isSelectMode && mounted) {
      Navigator.pop(context, result);
    }
  }

  Future<void> _setAsDefault(
    String userId,
    String addressId,
    AddressProvider provider,
  ) async {
    final success = await provider.setDefaultAddress(userId, addressId);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'Đã đặt làm địa chỉ mặc định'
                : 'Không thể đặt địa chỉ mặc định',
          ),
          backgroundColor: success ? Colors.green : Colors.red,
        ),
      );
    }
  }

  Future<void> _confirmDelete(Address address, AddressProvider provider) async {
    final authProvider = context.read<AuthProvider>();
    
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận xóa'),
        content: Text('Bạn có chắc muốn xóa địa chỉ của ${address.fullName}?'),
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

    if (confirmed == true && authProvider.user != null) {
      final success = await provider.deleteAddress(
        authProvider.user!.uid,
        address.id,
      );
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success ? 'Đã xóa địa chỉ' : 'Không thể xóa địa chỉ',
            ),
            backgroundColor: success ? Colors.green : Colors.red,
          ),
        );
      }
    }
  }
}
