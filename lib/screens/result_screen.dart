import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/watermark_provider.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WatermarkProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Result'),
        leading: IconButton(
          icon: const Icon(Icons.home),
          onPressed: () {
            provider.reset();
            Navigator.popUntil(context, (route) => route.isFirst);
          },
        ),
      ),
      body: Center(
        child: provider.processedImage == null
            ? const Text('Processing failed')
            : Image.file(provider.processedImage!),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: () {
            // Save logic here
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Image saved to gallery (Mock)')),
            );
          },
          child: const Text('Save to Gallery'),
        ),
      ),
    );
  }
}
