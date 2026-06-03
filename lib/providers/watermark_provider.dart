import 'dart:io';
import 'package:flutter/material.dart';
import '../models/watermark_config.dart';
import '../models/watermark_type.dart';
import '../services/image_service.dart';

class WatermarkProvider extends ChangeNotifier {
  final ImageService _imageService = ImageService();

  File? _originalImage;
  File? _processedImage;
  bool _isProcessing = false;

  WatermarkConfig _config = WatermarkConfig(
    type: WatermarkType.text,
    text: "My Watermark",
  );

  File? get originalImage => _originalImage;
  File? get processedImage => _processedImage;
  bool get isProcessing => _isProcessing;
  WatermarkConfig get config => _config;

  Future<void> pickImage() async {
    final image = await _imageService.pickImage();
    if (image != null) {
      _originalImage = image;
      _processedImage = null;
      notifyListeners();
    }
  }

  void updateConfig(WatermarkConfig newConfig) {
    _config = newConfig;
    notifyListeners();
  }

  Future<void> processImage() async {
    if (_originalImage == null) return;

    _isProcessing = true;
    notifyListeners();

    try {
      _processedImage = await _imageService.applyWatermark(_originalImage!, _config.text ?? "");
    } catch (e) {
      debugPrint("Error processing image: $e");
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  void reset() {
    _originalImage = null;
    _processedImage = null;
    notifyListeners();
  }
}
