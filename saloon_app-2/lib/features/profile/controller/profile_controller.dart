import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProfileController extends GetxController {
  final ImagePicker _picker = ImagePicker();
  String? profileImagePath;

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        profileImagePath = image.path;
        update();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to pick image: $e");
    }
  }

  void logout() {
    // Clear user data logic would go here
    Get.offAllNamed('/login'); // Assuming /login exists, but using GoRouter might be better if that's the main router
  }
}
