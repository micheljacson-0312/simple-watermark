import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/selected_photos_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final photoProvider = context.watch<SelectedPhotosProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple Watermark'),
        actions: [
          IconButton(
            icon: const Icon(Icons.workspace_premium),
            onPressed: () => Navigator.pushNamed(context, '/premium'),
          ),
        ],
      ),
      body: photoProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : photoProvider.selectedPhotos.isEmpty
              ? _buildEmptyState(context)
              : _buildPhotoList(context, photoProvider),
      bottomNavigationBar: photoProvider.selectedPhotos.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/settings'),
                child: const Text('Configure Watermark'),
              ),
            ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.add_photo_alternate, size: 100, color: Colors.grey),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => context.read<SelectedPhotosProvider>().pickPhotos(),
            child: const Text('Select Photos'),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Select up to 50 photos to watermark at once.',
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoList(BuildContext context, SelectedPhotosProvider provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Selected: ${provider.totalCount} / ${SelectedPhotosProvider.maxFreePhotos}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () => provider.pickPhotos(),
                child: const Text('Add More'),
              ),
            ],
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: provider.selectedPhotos.length,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        provider.selectedPhotos[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => provider.removePhoto(index),
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: const BoxDecoration(
                          color: Colors.black54,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
