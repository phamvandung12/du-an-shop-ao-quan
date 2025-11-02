import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../../data/models/flash_sale.dart';
import '../../../providers/flash_sale_provider.dart';

/// Admin Tab - Quản lý Flash Sale
class FlashSaleTab extends StatefulWidget {
  const FlashSaleTab({super.key});

  @override
  State<FlashSaleTab> createState() => _FlashSaleTabState();
}

class _FlashSaleTabState extends State<FlashSaleTab> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _discountController;
  late TextEditingController _minPriceController;
  
  DateTime? _startTime;
  DateTime? _endTime;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _discountController = TextEditingController();
    _minPriceController = TextEditingController();
    
    // Load current Flash Sale data
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCurrentData();
    });
  }

  void _loadCurrentData() {
    final provider = context.read<FlashSaleProvider>();
    final flashSale = provider.flashSale;
    
    if (flashSale != null) {
      _titleController.text = flashSale.title;
      _descriptionController.text = flashSale.description ?? '';
      _discountController.text = flashSale.discountPercent.toString();
      _minPriceController.text = flashSale.minPriceThreshold.toString();
      _startTime = flashSale.startTime;
      _endTime = flashSale.endTime;
      setState(() {});
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _discountController.dispose();
    _minPriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FlashSaleProvider>(
      builder: (context, provider, _) {
        final flashSale = provider.flashSale;
        final isEnabled = flashSale?.isEnabled ?? false;
        final isRunning = flashSale?.isRunning ?? false;

        return Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status Card
                _buildStatusCard(provider, flashSale, isEnabled, isRunning),
                
                const SizedBox(height: 24),
                
                // Configuration Form
                _buildConfigurationForm(provider, flashSale),
                
                const SizedBox(height: 24),
                
                // Save Button
                _buildSaveButton(provider, flashSale),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatusCard(FlashSaleProvider provider, FlashSale? flashSale, bool isEnabled, bool isRunning) {
    // If Flash Sale doesn't exist, show init button
    if (flashSale == null) {
      return Card(
        elevation: 2,
        color: Colors.orange.shade50,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.info_outline, color: Colors.orange.shade700),
                  const SizedBox(width: 8),
                  const Text(
                    'Flash Sale chưa được khởi tạo',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Bấm nút bên dưới để tạo cấu hình Flash Sale mới với giá trị mặc định.',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    try {
                      await provider.initializeIfNeeded();
                      await Future.delayed(const Duration(milliseconds: 500));
                      _loadCurrentData();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('✅ Flash Sale đã được khởi tạo'),
                            backgroundColor: Colors.green,
                          ),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('❌ Lỗi: $e'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Khởi tạo Flash Sale'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    
    // Normal status card when Flash Sale exists
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Flash Sale Status',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Switch(
                  value: isEnabled,
                  onChanged: (value) async {
                    try {
                      await provider.toggleFlashSale(value);
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(value ? '✅ Flash Sale đã BẬT' : '⛔ Flash Sale đã TẮT'),
                            backgroundColor: value ? Colors.green : Colors.orange,
                          ),
                        );
                      }
                    } catch (e) {
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Lỗi: $e'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // Status indicators
            Row(
              children: [
                Icon(
                  isEnabled ? Icons.check_circle : Icons.cancel,
                  color: isEnabled ? Colors.green : Colors.grey,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  isEnabled ? 'Đã bật' : 'Đã tắt',
                  style: TextStyle(
                    color: isEnabled ? Colors.green : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 16),
                Icon(
                  isRunning ? Icons.play_circle_filled : Icons.pause_circle_filled,
                  color: isRunning ? Colors.orange : Colors.grey,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  isRunning ? 'Đang chạy' : 'Chưa bắt đầu / Đã kết thúc',
                  style: TextStyle(
                    color: isRunning ? Colors.orange : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            if (isRunning) ...[
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.timer, color: Colors.orange),
                  const SizedBox(width: 8),
                  const Text('Thời gian còn lại: '),
                  Text(
                    provider.remainingTimeFormatted,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ],
              ),
            ],
            
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            Text(
              'Giảm giá: ${flashSale.discountPercent}% cho sản phẩm từ ${flashSale.minPriceThreshold}₫',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfigurationForm(FlashSaleProvider provider, FlashSale? flashSale) {
    // Don't show form if Flash Sale doesn't exist
    if (flashSale == null) {
      return const SizedBox.shrink();
    }
    
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Cấu hình Flash Sale',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Title
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Tiêu đề',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title, color: Colors.black54),
                  labelStyle: TextStyle(color: Colors.black87),
                ),
                style: const TextStyle(color: Colors.black),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tiêu đề';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 16),
              
              // Description
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Mô tả',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description, color: Colors.black54),
                  labelStyle: TextStyle(color: Colors.black87),
                ),
                style: const TextStyle(color: Colors.black),
                maxLines: 3,
              ),
              
              const SizedBox(height: 16),
              
              // Discount Percent
              TextFormField(
                controller: _discountController,
                decoration: const InputDecoration(
                  labelText: 'Phần trăm giảm giá',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.percent, color: Colors.black54),
                  suffix: Text('%', style: TextStyle(color: Colors.black)),
                  labelStyle: TextStyle(color: Colors.black87),
                ),
                style: const TextStyle(color: Colors.black),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập phần trăm giảm giá';
                  }
                  final number = int.tryParse(value);
                  if (number == null || number < 0 || number > 100) {
                    return 'Giá trị phải từ 0 đến 100';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 16),
              
              // Min Price Threshold
              TextFormField(
                controller: _minPriceController,
                decoration: const InputDecoration(
                  labelText: 'Giá tối thiểu',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money, color: Colors.black54),
                  prefix: Text('\$', style: TextStyle(color: Colors.black)),
                  labelStyle: TextStyle(color: Colors.black87),
                ),
                style: const TextStyle(color: Colors.black),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập giá tối thiểu';
                  }
                  final number = int.tryParse(value);
                  if (number == null || number < 0) {
                    return 'Giá trị phải lớn hơn 0';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 16),
              
              // Start Time
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today),
                title: const Text('Thời gian bắt đầu'),
                subtitle: Text(
                  _startTime != null
                      ? DateFormat('dd/MM/yyyy HH:mm').format(_startTime!)
                      : 'Chưa chọn',
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _selectDateTime(context, isStartTime: true),
              ),
              
              const Divider(),
              
              // End Time
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.event),
                title: const Text('Thời gian kết thúc'),
                subtitle: Text(
                  _endTime != null
                      ? DateFormat('dd/MM/yyyy HH:mm').format(_endTime!)
                      : 'Chưa chọn',
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _selectDateTime(context, isStartTime: false),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSaveButton(FlashSaleProvider provider, FlashSale? flashSale) {
    if (flashSale == null) return const SizedBox.shrink();
    
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: () => _saveFlashSale(provider, flashSale),
        icon: const Icon(Icons.save),
        label: const Text('Lưu cấu hình'),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
      ),
    );
  }

  Future<void> _selectDateTime(BuildContext context, {required bool isStartTime}) async {
    final currentDateTime = isStartTime ? _startTime : _endTime;
    
    // Pick date
    final date = await showDatePicker(
      context: context,
      initialDate: currentDateTime ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (date == null || !mounted) return;
    
    // Pick time - context is safe to use here as widget is still mounted
    // ignore_for_file: use_build_context_synchronously
    final time = await showTimePicker(
      context: context,
      initialTime: currentDateTime != null
          ? TimeOfDay.fromDateTime(currentDateTime)
          : TimeOfDay.now(),
    );
    
    if (time == null) return;
    
    final dateTime = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    
    setState(() {
      if (isStartTime) {
        _startTime = dateTime;
      } else {
        _endTime = dateTime;
      }
    });
  }

  Future<void> _saveFlashSale(FlashSaleProvider provider, FlashSale? currentFlashSale) async {
    if (!_formKey.currentState!.validate()) return;
    
    if (_startTime == null || _endTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng chọn thời gian bắt đầu và kết thúc'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    if (_endTime!.isBefore(_startTime!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Thời gian kết thúc phải sau thời gian bắt đầu'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    try {
      final newFlashSale = FlashSale(
        id: currentFlashSale?.id,
        isEnabled: currentFlashSale?.isEnabled ?? false,
        discountPercent: int.parse(_discountController.text),
        minPriceThreshold: int.parse(_minPriceController.text),
        startTime: _startTime!,
        endTime: _endTime!,
        title: _titleController.text,
        description: _descriptionController.text.isNotEmpty ? _descriptionController.text : null,
        createdAt: currentFlashSale?.createdAt,
      );
      
      await provider.saveFlashSale(newFlashSale);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Cấu hình Flash Sale đã được lưu'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
