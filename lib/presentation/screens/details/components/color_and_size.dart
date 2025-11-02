import 'package:flutter/material.dart';
import 'package:shopquanaohd/constants.dart';
import 'package:shopquanaohd/data/models/product.dart' as m;

/// Hiển thị cố định 4 cột: S, M, L, XL (1 hàng).
/// - Size có hàng: bấm chọn được, tô viền đậm khi chọn.
/// - Size hết hàng: ô mờ + vẽ chữ X đỏ, KHÔNG bấm được.
class ColorAndSize extends StatefulWidget {
  final m.Product product;
  final String? initialSize;
  final ValueChanged<String>? onSizeChanged;

  const ColorAndSize({
    super.key,
    required this.product,
    this.initialSize,
    this.onSizeChanged,
  });

  @override
  State<ColorAndSize> createState() => _ColorAndSizeState();
}

class _ColorAndSizeState extends State<ColorAndSize> {
  static const _ordered = ['S', 'M', 'L', 'XL'];
  late String _selected;
  late Set<String> _available;

  @override
  void initState() {
    super.initState();
    _available = {};
    
    for (var size in widget.product.availableSizes) {
      final sizeUpper = size.toUpperCase();
      if (widget.product.isAvailableForSize(size)) {
        _available.add(sizeUpper);
      }
    }

    // Chọn size đầu tiên CÒN HÀNG, không chọn size hết hàng
    _selected = _ordered.firstWhere((s) => _available.contains(s), orElse: () => 'S');
    
    // Nếu initialSize được truyền vào và còn hàng thì dùng
    if (widget.initialSize != null && _available.contains(widget.initialSize!.toUpperCase())) {
      _selected = widget.initialSize!.toUpperCase();
    }
  }

  void _pick(String s) {
    if (!_available.contains(s)) {
      // Hiển thị thông báo khi người dùng CHỦ ĐỘNG bấm vào size hết hàng
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Size $s tạm thời hết hàng'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return; // hết hàng -> bỏ qua
    }
    setState(() => _selected = s);
    widget.onSizeChanged?.call(s);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPaddin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Size", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          SizedBox(
            height: 46, // cố định để không bị cắt
            child: Row(
              children: _ordered.map((s) {
                final has = _available.contains(s);
                final selected = has && s == _selected;
                final stock = widget.product.getStockForSize(s);

                return Expanded(
                  child: GestureDetector(
                    onTap: () => _pick(s),
                    behavior: HitTestBehavior.opaque,
                    child: _SizeTile(
                      label: s,
                      available: has,
                      selected: selected,
                      stock: stock,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SizeTile extends StatelessWidget {
  final String label;
  final bool available;
  final bool selected;
  final int stock;

  const _SizeTile({
    required this.label,
    required this.available,
    required this.selected,
    required this.stock,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = available
  ? (selected ? kTextColor : kTextColor.withValues(alpha: .25))
  : Colors.grey.withValues(alpha: .25);

    final textColor = available
        ? (selected ? kTextColor : Colors.black87)
        : Colors.grey;

    return Container(
      margin: const EdgeInsets.only(right: 10),
      height: 46,
      alignment: Alignment.center,
      decoration: BoxDecoration(
  color: selected && available ? kTextColor.withValues(alpha: .08) : null,
        border: Border.all(color: borderColor, width: selected ? 1.8 : 1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: TextStyle(fontWeight: FontWeight.w700, color: textColor),
                ),
                if (available && stock > 0)
                  Text(
                    '($stock)',
                    style: TextStyle(
                      fontSize: 12,
                      color: textColor.withValues(alpha: 0.6),
                    ),
                  ),
              ],
            ),
          ),

          if (!available)
            CustomPaint(
              painter: _RedXPainter(),
            ),
        ],
      ),
    );
  }
}

/// Vẽ chữ X đỏ đè lên ô size (hai đường chéo)
class _RedXPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.redAccent
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final inset = 6.0; // chừa viền trong
    final p1 = Offset(inset, inset);
    final p2 = Offset(size.width - inset, size.height - inset);
    final p3 = Offset(size.width - inset, inset);
    final p4 = Offset(inset, size.height - inset);

    canvas.drawLine(p1, p2, paint);
    canvas.drawLine(p3, p4, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
