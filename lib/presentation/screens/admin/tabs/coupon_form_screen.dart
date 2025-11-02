import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../data/models/coupon.dart';
import '../../../../data/services/coupon_service.dart';

class CouponFormScreen extends StatefulWidget {
  final Coupon? coupon;

  const CouponFormScreen({super.key, this.coupon});

  @override
  State<CouponFormScreen> createState() => _CouponFormScreenState();
}

class _CouponFormScreenState extends State<CouponFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _couponService = CouponService();

  late TextEditingController _codeController;
  late TextEditingController _descriptionController;
  late TextEditingController _discountValueController;
  late TextEditingController _minOrderAmountController;
  late TextEditingController _maxDiscountAmountController;
  late TextEditingController _usageLimitController;

  CouponType _selectedType = CouponType.percentage;
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 30));
  bool _hasMinOrderAmount = false;
  bool _hasMaxDiscountAmount = false;
  bool _hasUsageLimit = false;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _codeController = TextEditingController(text: widget.coupon?.code ?? '');
    _descriptionController =
        TextEditingController(text: widget.coupon?.description ?? '');
    _discountValueController = TextEditingController(
      text: widget.coupon?.discountValue.toInt().toString() ?? '',
    );
    _minOrderAmountController = TextEditingController(
      text: widget.coupon?.minOrderAmount?.toInt().toString() ?? '',
    );
    _maxDiscountAmountController = TextEditingController(
      text: widget.coupon?.maxDiscountAmount?.toInt().toString() ?? '',
    );
    _usageLimitController = TextEditingController(
      text: widget.coupon?.usageLimit?.toString() ?? '',
    );

    if (widget.coupon != null) {
      _selectedType = widget.coupon!.type;
      _startDate = widget.coupon!.startDate;
      _endDate = widget.coupon!.endDate;
      _hasMinOrderAmount = widget.coupon!.minOrderAmount != null;
      _hasMaxDiscountAmount = widget.coupon!.maxDiscountAmount != null;
      _hasUsageLimit = widget.coupon!.usageLimit != null;
    }
  }

  @override
  void dispose() {
    _codeController.dispose();
    _descriptionController.dispose();
    _discountValueController.dispose();
    _minOrderAmountController.dispose();
    _maxDiscountAmountController.dispose();
    _usageLimitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.coupon == null ? 'Tạo mã giảm giá' : 'Sửa mã giảm giá'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _codeController,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              decoration: const InputDecoration(
                labelText: 'Mã giảm giá *',
                hintText: 'VD: SUMMER2024',
                prefixIcon: Icon(Icons.confirmation_number),
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.characters,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập mã giảm giá';
                }
                if (value.trim().length < 4) {
                  return 'Mã phải có ít nhất 4 ký tự';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              decoration: const InputDecoration(
                labelText: 'Mô tả *',
                hintText: 'VD: Giảm giá mùa hè',
                prefixIcon: Icon(Icons.description),
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập mô tả';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<CouponType>(
              initialValue: _selectedType,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              dropdownColor: Colors.white,
              decoration: const InputDecoration(
                labelText: 'Loại giảm giá *',
                prefixIcon: Icon(Icons.discount),
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: CouponType.percentage,
                  child: Text('Phần trăm (%)', style: TextStyle(color: Colors.black)),
                ),
                DropdownMenuItem(
                  value: CouponType.fixedAmount,
                  child: Text('Số tiền cố định (₫)', style: TextStyle(color: Colors.black)),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _selectedType = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _discountValueController,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
              ),
              decoration: InputDecoration(
                labelText: _selectedType == CouponType.percentage
                    ? 'Giá trị giảm (%) *'
                    : 'Giá trị giảm (₫) *',
                hintText: _selectedType == CouponType.percentage ? '10' : '50000',
                prefixIcon: const Icon(Icons.money_off),
                border: const OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập giá trị giảm';
                }
                final number = double.tryParse(value);
                if (number == null || number <= 0) {
                  return 'Giá trị phải lớn hơn 0';
                }
                if (_selectedType == CouponType.percentage && number > 100) {
                  return 'Phần trăm không được quá 100';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            if (_selectedType == CouponType.percentage) ...[
              CheckboxListTile(
                title: const Text('Giới hạn số tiền giảm tối đa'),
                value: _hasMaxDiscountAmount,
                onChanged: (value) {
                  setState(() {
                    _hasMaxDiscountAmount = value ?? false;
                    if (!_hasMaxDiscountAmount) {
                      _maxDiscountAmountController.clear();
                    }
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              if (_hasMaxDiscountAmount) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: TextFormField(
                    controller: _maxDiscountAmountController,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Số tiền giảm tối đa (₫)',
                      hintText: '100000',
                      prefixIcon: Icon(Icons.attach_money),
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (_hasMaxDiscountAmount &&
                          (value == null || value.trim().isEmpty)) {
                        return 'Vui lòng nhập số tiền tối đa';
                      }
                      if (value != null && value.trim().isNotEmpty) {
                        final number = double.tryParse(value);
                        if (number == null || number <= 0) {
                          return 'Số tiền phải lớn hơn 0';
                        }
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ],
            CheckboxListTile(
              title: const Text('Đặt giá trị đơn hàng tối thiểu'),
              value: _hasMinOrderAmount,
              onChanged: (value) {
                setState(() {
                  _hasMinOrderAmount = value ?? false;
                  if (!_hasMinOrderAmount) {
                    _minOrderAmountController.clear();
                  }
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            if (_hasMinOrderAmount) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextFormField(
                  controller: _minOrderAmountController,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Giá trị đơn hàng tối thiểu (₫)',
                    hintText: '200000',
                    prefixIcon: Icon(Icons.shopping_cart),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (_hasMinOrderAmount &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Vui lòng nhập giá trị đơn hàng tối thiểu';
                    }
                    if (value != null && value.trim().isNotEmpty) {
                      final number = double.tryParse(value);
                      if (number == null || number <= 0) {
                        return 'Giá trị phải lớn hơn 0';
                      }
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],
            CheckboxListTile(
              title: const Text('Giới hạn số lượt sử dụng'),
              value: _hasUsageLimit,
              onChanged: (value) {
                setState(() {
                  _hasUsageLimit = value ?? false;
                  if (!_hasUsageLimit) {
                    _usageLimitController.clear();
                  }
                });
              },
              controlAffinity: ListTileControlAffinity.leading,
            ),
            if (_hasUsageLimit) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: TextFormField(
                  controller: _usageLimitController,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Số lượt sử dụng tối đa',
                    hintText: '100',
                    prefixIcon: Icon(Icons.people),
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (_hasUsageLimit &&
                        (value == null || value.trim().isEmpty)) {
                      return 'Vui lòng nhập số lượt sử dụng';
                    }
                    if (value != null && value.trim().isNotEmpty) {
                      final number = int.tryParse(value);
                      if (number == null || number <= 0) {
                        return 'Số lượt phải lớn hơn 0';
                      }
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],
            const Divider(thickness: 2),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Ngày bắt đầu'),
              subtitle: Text(DateFormat('dd/MM/yyyy HH:mm').format(_startDate)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _selectStartDate(),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Ngày kết thúc'),
              subtitle: Text(DateFormat('dd/MM/yyyy HH:mm').format(_endDate)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => _selectEndDate(),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _isSaving ? null : _saveCoupon,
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
                  : Text(
                      widget.coupon == null ? 'Tạo mã giảm giá' : 'Cập nhật',
                      style: const TextStyle(fontSize: 16),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectStartDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      if (!mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_startDate),
      );

      if (time != null) {
        setState(() {
          _startDate = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  Future<void> _selectEndDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _endDate,
      firstDate: _startDate,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null) {
      if (!mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_endDate),
      );

      if (time != null) {
        setState(() {
          _endDate = DateTime(
            date.year,
            date.month,
            date.day,
            time.hour,
            time.minute,
          );
        });
      }
    }
  }

  Future<void> _saveCoupon() async {
    if (!_formKey.currentState!.validate()) return;

    if (_startDate.isAfter(_endDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ngày bắt đầu phải trước ngày kết thúc'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final code = _codeController.text.trim().toUpperCase();
    final isUnique = await _couponService.isCouponCodeUnique(
      code,
      excludeId: widget.coupon?.id,
    );

    if (!isUnique) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mã giảm giá đã tồn tại'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() => _isSaving = true);

    try {
      final coupon = Coupon(
        id: widget.coupon?.id,
        code: code,
        description: _descriptionController.text.trim(),
        type: _selectedType,
        discountValue: double.parse(_discountValueController.text),
        minOrderAmount: _hasMinOrderAmount
            ? double.parse(_minOrderAmountController.text)
            : null,
        maxDiscountAmount: _hasMaxDiscountAmount
            ? double.parse(_maxDiscountAmountController.text)
            : null,
        usageLimit:
            _hasUsageLimit ? int.parse(_usageLimitController.text) : null,
        usedCount: widget.coupon?.usedCount ?? 0,
        startDate: _startDate,
        endDate: _endDate,
        status: widget.coupon?.status ?? CouponStatus.active,
        createdAt: widget.coupon?.createdAt ?? DateTime.now(),
      );

      if (widget.coupon == null) {
        await _couponService.createCoupon(coupon);
      } else {
        await _couponService.updateCoupon(widget.coupon!.id!, coupon);
      }

      if (!mounted) return;
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            widget.coupon == null
                ? 'Đã tạo mã giảm giá'
                : 'Đã cập nhật mã giảm giá',
          ),
          backgroundColor: Colors.green,
        ),
      );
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
}
