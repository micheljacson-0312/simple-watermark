import 'dart:io';
import 'package:flutter/material.dart';
import '../services/photo_selection_service.dart';

class SelectedPhotosProvider extends ChangeNotifier {
  final PhotoSelectionService _photoSelectionService = PhotoSelectionService();

  List<File> _selectedPhotos = [];
  bool _isLoading = false;
  static const int maxFreePhotos = 50;

  List<File> get selectedPhotos => _selectedPhotos;
  bool get isLoading => _isLoading;
  int get totalCount => _selectedPhotos.length;

  Future<void> pickPhotos() async {
    _isLoading = true;
    notifyListeners();

    try {
      final hasPermission = await _photoSelectionService.requestPermissions();
      if (!hasPermission) {
        _isLoading = false;
        notifyListeners();
        return;
      }

      final newPhotos = await _photoSelectionService.pickMultipleImages();
      if (newPhotos.isEmpty) {
        _isLoading = false;
        notifyListeners();
        return;
      }

      final combined = [..._selectedPhotos, ...newPhotos];

      if (combined.length > maxFreePhotos) {
        _selectedPhotos = combined.sublist(0, maxFreePhotos);
      } else {
        _selectedPhotos = combined;
      }
    } catch (e) {
      debugPrint("Error picking photos: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void removePhoto(int index) {
    if (index >= 0 && index < _selectedPhotos.length) {
      _selectedPhotos.removeAt(index);
      notifyListeners();
    }
  }

  void clearPhotos() {
    _selectedPhotos = [];
    notifyListeners();
  }
}
