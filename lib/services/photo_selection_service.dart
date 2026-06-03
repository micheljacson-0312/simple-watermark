import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';

class PhotoSelectionService {
  final ImagePicker _picker = ImagePicker();

  Future<bool> requestPermissions() async {
    if (kIsWeb) return true;

    if (Platform.isAndroid) {
      // Permission handler for modern Android images
      final status = await Permission.photos.request();
      if (status.isGranted) return true;

      // Fallback for older Android
      final storageStatus = await Permission.storage.request();
      return storageStatus.isGranted;
    } else if (Platform.isIOS) {
      return (await Permission.photos.request()).isGranted;
    }
    return true;
  }

  Future<List<File>> pickMultipleImages() async {
    try {
      final List<XFile> images = await _picker.pickMultiImage();
      final allowedExtensions = ['.jpg', '.jpeg', '.png'];

      return images
          .where((image) {
            final path = image.path.toLowerCase();
            return allowedExtensions.any((ext) => path.endsWith(ext));
          })
          .map((image) => File(image.path))
          .toList();
    } catch (e) {
      debugPrint("Error in PhotoSelectionService: $e");
      return [];
    }
  }
}
