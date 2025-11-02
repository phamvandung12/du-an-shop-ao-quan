import 'package:flutter/material.dart';

class BannerCarousel extends StatelessWidget {
  final PageController controller;
  final int currentIndex;
  final List<String> banners;
  final ValueChanged<int> onPageChanged;
  
  const BannerCarousel({
    super.key,
    required this.controller,
    required this.currentIndex,
    required this.banners,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            PageView.builder(
              controller: controller,
              physics: const BouncingScrollPhysics(),
              itemCount: banners.length,
              onPageChanged: onPageChanged,
              itemBuilder: (_, i) => Stack(
                fit: StackFit.expand,
                children: [
                  _buildBannerImage(banners[i]),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.black.withValues(alpha: .20),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 8,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  banners.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    height: 6,
                    width: currentIndex == i ? 18 : 6,
                    decoration: BoxDecoration(
                      color: currentIndex == i
                          ? Colors.black87
                          : Colors.black26,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerImage(String imageUrl) {
    // Check if it's a network image (starts with http)
    if (imageUrl.startsWith('http://') || imageUrl.startsWith('https://')) {
      return Image.network(
        imageUrl,
        fit: BoxFit.cover,
        gaplessPlayback: true,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            color: const Color(0xFFEFEFEF),
            alignment: Alignment.center,
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                  : null,
            ),
          );
        },
        errorBuilder: (_, __, ___) => _buildErrorWidget(),
      );
    }
    
    // Otherwise, use asset image
    return Image.asset(
      imageUrl,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      errorBuilder: (_, __, ___) => _buildErrorWidget(),
    );
  }

  Widget _buildErrorWidget() {
    return Container(
      color: const Color(0xFFEFEFEF),
      alignment: Alignment.center,
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.broken_image_outlined,
            size: 36,
            color: Colors.black26,
          ),
          SizedBox(height: 6),
          Text(
            'Không tìm thấy ảnh',
            style: TextStyle(
              color: Colors.black45,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
