import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;

class ImageService {
  final ImagePicker _picker = ImagePicker();

  Future<File?> pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      return File(image.path);
    }
    return null;
  }

  Future<File?> applyWatermark(File imageFile, String watermarkText) async {
    // Basic implementation for now
    final bytes = await imageFile.readAsBytes();
    final image = img.decodeImage(bytes);

    if (image == null) return null;

    // Drawing text is complex with the 'image' package depending on fonts
    // For now, we just return the original or a mock-processed file
    // Real implementation would use img.drawString

    final tempDir = await getTemporaryDirectory();
    final resultFile = File('${tempDir.path}/watermarked_${DateTime.now().millisecondsSinceEpoch}.jpg');
    await resultFile.writeAsBytes(img.encodeJpg(image));

    return resultFile;
  }
}
