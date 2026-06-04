import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/selected_photos_provider.dart';
import '../providers/watermark_settings_provider.dart';
import '../providers/watermark_provider.dart';
import '../models/watermark_position.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final photoProvider = context.watch<SelectedPhotosProvider>();
    final settingsProvider = context.watch<WatermarkSettingsProvider>();
    final watermarkProvider = context.watch<WatermarkProvider>();

    final config = settingsProvider.config;

    return Scaffold(
      appBar: AppBar(title: const Text('Preview')),
      body: photoProvider.selectedPhotos.isEmpty
          ? const Center(child: Text('No images selected'))
          : PageView.builder(
              itemCount: photoProvider.selectedPhotos.length,
              itemBuilder: (context, index) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Stack(
                      alignment: _getAlignment(config.position),
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            photoProvider.selectedPhotos[index],
                            fit: BoxFit.contain,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.all(10),
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: config.backgroundColor.withOpacity(config.opacity),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            config.text ?? "",
                            style: TextStyle(
                              color: config.textColor.withOpacity(config.opacity),
                              fontSize: config.fontSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Swipe to see other photos',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              onPressed: watermarkProvider.isProcessing
                  ? null
                  : () async {
                      // Logic to apply watermark to all photos would go here
                      // For now, we simulate with the first one
                      await watermarkProvider.processImage();
                      if (context.mounted) {
                        Navigator.pushNamed(context, '/result');
                      }
                    },
              child: watermarkProvider.isProcessing
                  ? const CircularProgressIndicator()
                  : const Text('Process All Photos'),
            ),
          ],
        ),
      ),
    );
  }

  Alignment _getAlignment(WatermarkPosition pos) {
    switch (pos) {
      case WatermarkPosition.topLeft: return Alignment.topLeft;
      case WatermarkPosition.topRight: return Alignment.topRight;
      case WatermarkPosition.center: return Alignment.center;
      case WatermarkPosition.bottomLeft: return Alignment.bottomLeft;
      case WatermarkPosition.bottomRight: return Alignment.bottomRight;
    }
  }
}
