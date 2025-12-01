import 'package:image_picker/image_picker.dart';

abstract class BaseMediaLocalDataSource {
  Future<XFile?> pickImage(ImageSource source);
}

class MediaLocalDataSource implements BaseMediaLocalDataSource {
  final ImagePicker _picker = ImagePicker();

  @override
  Future<XFile?> pickImage(ImageSource source) async {
    // دي الدالة اللي بتفتح الجاليري أو الكاميرا فعلياً
    final XFile? image = await _picker.pickImage(source: source);
    return image;
  }
}