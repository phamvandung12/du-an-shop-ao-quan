import 'package:cloudinary_public/cloudinary_public.dart';
import 'package:flutter/foundation.dart';

class CloudinaryService {
  // TODO: Thay đổi các giá trị này với thông tin Cloudinary của bạn
  static const String _cloudName = 'dzdrftosy'; // Thay bằng Cloud Name của bạn
  static const String _uploadPreset = 'flutter_products'; // Thay bằng Upload Preset của bạn
  
  late final CloudinaryPublic _cloudinary;

  CloudinaryService() {
    _cloudinary = CloudinaryPublic(_cloudName, _uploadPreset, cache: false);
  }

  /// Upload ảnh lên Cloudinary
  /// [imagePath]: đường dẫn file ảnh local
  /// [folder]: thư mục lưu trên Cloudinary (mặc định: 'products')
  /// Returns: URL của ảnh đã upload
  Future<String?> uploadImage(String imagePath, {String folder = 'products'}) async {
    try {
      debugPrint('[Cloudinary] Uploading image: $imagePath');
      
      final response = await _cloudinary.uploadFile(
        CloudinaryFile.fromFile(
          imagePath,
          folder: folder,
          resourceType: CloudinaryResourceType.Image,
        ),
      );

      final url = response.secureUrl;
      debugPrint('[Cloudinary] Upload success: $url');
      return url;
    } catch (e) {
      debugPrint('[Cloudinary] Upload failed: $e');
      return null;
    }
  }

  /// Upload nhiều ảnh cùng lúc
  Future<List<String>> uploadMultipleImages(
    List<String> imagePaths, {
    String folder = 'products',
  }) async {
    final urls = <String>[];
    
    for (final path in imagePaths) {
      final url = await uploadImage(path, folder: folder);
      if (url != null) {
        urls.add(url);
      }
    }
    
    return urls;
  }

  /// Xóa ảnh từ Cloudinary
  /// Note: Xóa ảnh cần API Secret, không thể làm từ client
  /// Nên xóa thủ công trên Cloudinary Dashboard hoặc dùng backend
  Future<bool> deleteImage(String publicId) async {
    debugPrint('[Cloudinary] Delete image cần API Secret, không thể làm từ client');
    debugPrint('[Cloudinary] Vui lòng xóa thủ công trên dashboard: https://cloudinary.com/console/media_library');
    return false;
  }

  /// Lấy public ID từ URL Cloudinary
  /// Example: https://res.cloudinary.com/demo/image/upload/v1234567890/products/abc123.jpg
  /// Returns: products/abc123
  String? getPublicIdFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      final pathSegments = uri.pathSegments;
      
      // Tìm vị trí của 'upload'
      final uploadIndex = pathSegments.indexOf('upload');
      if (uploadIndex == -1) return null;
      
      // Lấy các phần sau 'upload', bỏ version nếu có
      final relevantSegments = pathSegments.skip(uploadIndex + 1).toList();
      if (relevantSegments.isEmpty) return null;
      
      // Bỏ version number (vXXXXXX)
      if (relevantSegments.first.startsWith('v')) {
        relevantSegments.removeAt(0);
      }
      
      // Join lại và bỏ extension
      final publicId = relevantSegments.join('/');
      return publicId.replaceAll(RegExp(r'\.[^.]+$'), '');
    } catch (e) {
      debugPrint('[Cloudinary] Failed to extract public ID: $e');
      return null;
    }
  }
}
