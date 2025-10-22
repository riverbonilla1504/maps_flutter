import 'dart:io';
import '../../core/config/supabase_config.dart';

class StorageService {
  static const String _bucketName = 'map_images';

  // Upload a single image
  static Future<String> uploadImage({
    required String filePath,
    required String fileName,
  }) async {
    try {
      final file = File(filePath);
      final fileBytes = await file.readAsBytes();

      await SupabaseConfig.client.storage
          .from(_bucketName)
          .uploadBinary(fileName, fileBytes);

      final publicUrl = SupabaseConfig.client.storage
          .from(_bucketName)
          .getPublicUrl(fileName);

      return publicUrl;
    } catch (e) {
      throw Exception('Error uploading image: $e');
    }
  }

  // Upload multiple images
  static Future<List<String>> uploadImages({
    required List<String> filePaths,
    required String reportId,
  }) async {
    try {
      final List<String> uploadedUrls = [];

      for (int i = 0; i < filePaths.length; i++) {
        final fileName =
            '${reportId}_${DateTime.now().millisecondsSinceEpoch}_$i.jpg';
        final url = await uploadImage(
          filePath: filePaths[i],
          fileName: fileName,
        );
        uploadedUrls.add(url);
      }

      return uploadedUrls;
    } catch (e) {
      throw Exception('Error uploading images: $e');
    }
  }

  // Delete an image
  static Future<void> deleteImage(String fileName) async {
    try {
      await SupabaseConfig.client.storage.from(_bucketName).remove([fileName]);
    } catch (e) {
      throw Exception('Error deleting image: $e');
    }
  }

  // Delete multiple images
  static Future<void> deleteImages(List<String> fileNames) async {
    try {
      await SupabaseConfig.client.storage.from(_bucketName).remove(fileNames);
    } catch (e) {
      throw Exception('Error deleting images: $e');
    }
  }

  // Get public URL for an image
  static String getPublicUrl(String fileName) {
    return SupabaseConfig.client.storage
        .from(_bucketName)
        .getPublicUrl(fileName);
  }
}
