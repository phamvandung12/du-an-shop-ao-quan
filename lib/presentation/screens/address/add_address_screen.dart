import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/address.dart';
import '../../../data/vietnam_administrative_data.dart';
import '../../providers/address_provider.dart';
import '../../providers/auth_provider.dart';

/// Màn hình thêm/sửa địa chỉ
class AddAddressScreen extends StatefulWidget {
  final Address? address; // null = thêm mới, not null = chỉnh sửa

  const AddAddressScreen({super.key, this.address});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late final TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _streetController;
  
  // Selected values for cascading dropdowns
  String? _selectedProvince;
  String? _selectedDistrict;
  String? _selectedWard;
  
  // Available options
  List<String> _provinces = [];
  List<String> _districts = [];
  List<String> _wards = [];
  
  bool _isDefault = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    
    // Initialize controllers với giá trị từ address (nếu đang edit)
    _fullNameController = TextEditingController(text: widget.address?.fullName ?? '');
    _phoneController = TextEditingController(text: widget.address?.phoneNumber ?? '');
    _streetController = TextEditingController(text: widget.address?.street ?? '');
    _isDefault = widget.address?.isDefault ?? false;
    
    // Load provinces list
    _provinces = VietnamAdministrativeData.getProvinces();
    
    // If editing, set initial values
    if (widget.address != null) {
      _selectedProvince = widget.address!.province;
      if (_selectedProvince != null) {
        _districts = VietnamAdministrativeData.getDistricts(_selectedProvince!);
        _selectedDistrict = widget.address!.district;
        
        if (_selectedDistrict != null) {
          _wards = VietnamAdministrativeData.getWards(_selectedProvince!, _selectedDistrict!);
          _selectedWard = widget.address!.ward;
        }
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.address == null ? 'Thêm địa chỉ mới' : 'Sửa địa chỉ'),
        backgroundColor: Colors.orange,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Họ và tên
            _buildTextField(
              controller: _fullNameController,
              label: 'Họ và tên',
              hint: 'Nhập họ và tên người nhận',
              icon: Icons.person,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập họ và tên';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Số điện thoại
            _buildTextField(
              controller: _phoneController,
              label: 'Số điện thoại',
              hint: 'Nhập số điện thoại',
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập số điện thoại';
                }
                if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
                  return 'Số điện thoại không hợp lệ (10 chữ số)';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Tỉnh/Thành phố
            _buildDropdownField(
              label: 'Tỉnh/Thành phố',
              hint: 'Chọn tỉnh/thành phố',
              icon: Icons.location_city,
              value: _selectedProvince,
              items: _provinces,
              onChanged: (value) {
                setState(() {
                  _selectedProvince = value;
                  _selectedDistrict = null;
                  _selectedWard = null;
                  _districts = value != null 
                      ? VietnamAdministrativeData.getDistricts(value)
                      : [];
                  _wards = [];
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Vui lòng chọn tỉnh/thành phố';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Quận/Huyện
            _buildDropdownField(
              label: 'Quận/Huyện',
              hint: 'Chọn quận/huyện',
              icon: Icons.location_on,
              value: _selectedDistrict,
              items: _districts,
              onChanged: _selectedProvince == null
                  ? null
                  : (value) {
                      setState(() {
                        _selectedDistrict = value;
                        _selectedWard = null;
                        _wards = value != null && _selectedProvince != null
                            ? VietnamAdministrativeData.getWards(
                                _selectedProvince!, value)
                            : [];
                      });
                    },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Vui lòng chọn quận/huyện';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Phường/Xã
            _buildDropdownField(
              label: 'Phường/Xã',
              hint: 'Chọn phường/xã',
              icon: Icons.home,
              value: _selectedWard,
              items: _wards,
              onChanged: _selectedDistrict == null
                  ? null
                  : (value) {
                      setState(() {
                        _selectedWard = value;
                      });
                    },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Vui lòng chọn phường/xã';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Tên đường, toà nhà, số nhà
            _buildTextField(
              controller: _streetController,
              label: 'Tên đường, toà nhà, số nhà',
              hint: 'Ví dụ: 123 Nguyễn Huệ',
              icon: Icons.signpost,
              maxLines: 2,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập địa chỉ cụ thể';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Đặt làm địa chỉ mặc định
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: CheckboxListTile(
                title: const Text(
                  'Đặt làm địa chỉ mặc định',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                subtitle: const Text(
                  'Địa chỉ này sẽ được chọn tự động khi đặt hàng',
                  style: TextStyle(fontSize: 12),
                ),
                value: _isDefault,
                onChanged: (value) {
                  setState(() {
                    _isDefault = value ?? false;
                  });
                },
                activeColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Save button
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _saveAddress,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : Text(
                        widget.address == null ? 'Thêm địa chỉ' : 'Cập nhật',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.black87,
        ),
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.grey[500],
        ),
        prefixIcon: Icon(icon, color: Colors.orange),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.orange, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String hint,
    required IconData icon,
    required String? value,
    required List<String> items,
    required void Function(String?)? onChanged,
    String? Function(String?)? validator,
  }) {
    // Chỉ set initialValue nếu value tồn tại trong items
    final validValue = (value != null && items.contains(value)) ? value : null;
    
    return DropdownButtonFormField<String>(
      initialValue: validValue,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.black87,
        ),
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.grey[500],
        ),
        prefixIcon: Icon(icon, color: Colors.orange),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.orange, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
      hint: Text(hint),
      isExpanded: true,
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(
            item,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validator,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
      icon: const Icon(Icons.arrow_drop_down, color: Colors.orange),
      dropdownColor: Colors.white,
      menuMaxHeight: 300,
    );
  }

  Future<void> _saveAddress() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final authProvider = context.read<AuthProvider>();
    final addressProvider = context.read<AddressProvider>();

    if (authProvider.user == null) {
      setState(() {
        _isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Vui lòng đăng nhập'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    final address = Address(
      id: widget.address?.id ?? '',
      userId: authProvider.user!.uid,
      fullName: _fullNameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      province: _selectedProvince ?? '',
      district: _selectedDistrict ?? '',
      ward: _selectedWard ?? '',
      street: _streetController.text.trim(),
      isDefault: _isDefault,
      createdAt: widget.address?.createdAt ?? DateTime.now(),
    );

    bool success;
    if (widget.address == null) {
      // Thêm mới
      success = await addressProvider.addAddress(address);
    } else {
      // Cập nhật
      success = await addressProvider.updateAddress(address);
    }

    setState(() {
      _isLoading = false;
    });

    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.address == null
                  ? 'Thêm địa chỉ thành công'
                  : 'Cập nhật địa chỉ thành công',
            ),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, address);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(addressProvider.error ?? 'Có lỗi xảy ra'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
