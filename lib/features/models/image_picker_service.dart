import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ImagePickerService {
  static final ImagePicker _picker = ImagePicker();

  static Future<String?> pickAndSaveImage() async {
    final XFile? pickedImage = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedImage == null) {
      return null;
    }
    final directory = await getApplicationDocumentsDirectory();
    final extention = p.extension(pickedImage.path);
    final imageName =
        'contact_${DateTime.now().microsecondsSinceEpoch}$extention';
    final savedImagePath = p.join(directory.path, imageName);
    final savedImage = await File(pickedImage.path).copy(savedImagePath);
    return savedImage.path;
  }
}
