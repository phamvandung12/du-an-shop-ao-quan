import 'package:flutter/material.dart';
import 'package:shopquanaohd/constants.dart';

/// Card hiển thị mã giảm giá với notch style
class CouponCard extends StatelessWidget {
  final String code;
  final int percent;
  final String title;
  final String tag;
  final VoidCallback onApply;

  const CouponCard({
    super.key,
    required this.code,
    required this.percent,
    required this.title,
    required this.tag,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFBEEBFF),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Left notch
          Container(
            width: 12,
            height: 120,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
            ),
          ),
          
          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    code,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      color: kTextColor,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: const TextStyle(color: kTextLightColor),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tag,
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: onApply,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 12.0,
                        horizontal: 20,
                      ),
                      child: Text('APPLY CODE'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Right notch
          Container(
            width: 12,
            height: 120,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(8),
                bottomRight: Radius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
