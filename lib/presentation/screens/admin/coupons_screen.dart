import 'package:flutter/material.dart';
import 'tabs/coupons_tab.dart';

/// Standalone Coupons Management Screen
class CouponsScreen extends StatelessWidget {
  const CouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quản lý mã giảm giá'),
        backgroundColor: const Color(0xFFDB5D00),
      ),
      body: const CouponsTab(),
    );
  }
}
