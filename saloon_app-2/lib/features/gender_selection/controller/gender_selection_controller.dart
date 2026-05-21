import 'package:get/get.dart';
import '../../../../utils/navigation/app_routes.dart';

class GenderSelectionController extends GetxController {
  final RxString selectedGender = ''.obs;

  void selectGender(String gender) {
    selectedGender.value = gender;
  }

  void onContinue(context) {
    if (selectedGender.value == 'Female') {
      Get.toNamed(AppRoutes.femaleServiceScreen); 
    } else if (selectedGender.value == 'Male') {
      Get.toNamed(AppRoutes.homeScreen);
    } else {
      Get.snackbar("Selection Required", "Please select a preference to continue");
    }
  }

  void onSkip(context) {
    // Default fallback, could be homeScreen
    Get.toNamed(AppRoutes.homeScreen);
  }
}
