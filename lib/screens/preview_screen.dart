import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/watermark_provider.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WatermarkProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Preview')),
      body: Center(
        child: provider.originalImage == null
            ? const Text('No image selected')
            : Stack(
                alignment: Alignment.center,
                children: [
                  Image.file(provider.originalImage!),
                  Text(
                    provider.config.text ?? "",
                    style: TextStyle(
                      color: provider.config.color.withOpacity(0.5),
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: provider.isProcessing
              ? null
              : () async {
                  await provider.processImage();
                  if (provider.processedImage != null && context.mounted) {
                    Navigator.pushNamed(context, '/result');
                  }
                },
          child: provider.isProcessing
              ? const CircularProgressIndicator()
              : const Text('Apply Watermark'),
        ),
      ),
    );
  }
}
