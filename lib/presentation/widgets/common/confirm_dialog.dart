import 'package:flutter/material.dart';

/// Hiển thị dialog confirm đơn giản
class ConfirmDialog {
  static Future<bool> show({
    required BuildContext context,
    required String message,
    String? title,
    String confirmText = 'Đồng ý',
    String cancelText = 'Hủy',
    Color? confirmColor,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: title != null ? Text(title) : null,
        contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, height: 1.35),
        ),
        actionsPadding: EdgeInsets.zero,
        actions: [
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.of(ctx).pop(false),
                  child: Text(cancelText),
                ),
              ),
              const SizedBox(width: 1),
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  style: TextButton.styleFrom(
                    foregroundColor: confirmColor ?? Colors.red,
                  ),
                  child: Text(confirmText),
                ),
              ),
            ],
          ),
        ],
      ),
    );
    return result ?? false;
  }
}
