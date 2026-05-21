import 'package:get/get.dart';
import '../../../../utils/constants/app_images.dart';

class HairstylingController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;

  final List<String> categories = [
    "Styling",
    "Wash & Style",
    "Formal",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Premium Styling",
      "rating": "5.0",
      "time": "60 Min",
      "price": "45.00",
      "image": AppImages.premiumStyling,
    },
    {
      "name": "Classic Blowout",
      "rating": "4.9",
      "time": "40 Min",
      "price": "30.00",
      "image": AppImages.classicBlowout,
    },
    {
      "name": "Trend Styling",
      "rating": "4.8",
      "time": "75 Min",
      "price": "55.00",
      "image": AppImages.trendStyling,
    },
    {
      "name": "Trend Styling",
      "rating": "4.8",
      "time": "75 Min",
      "price": "55.00",
      "image": AppImages.trendStyling,
    },
  ].obs;

  void selectCategory(int index) {
    selectedCategoryIndex.value = index;
  }

  void toggleService(int index) {
    if (selectedIndices.contains(index)) {
      selectedIndices.remove(index);
    } else {
      selectedIndices.add(index);
    }
    selectedIndices.refresh();
  }
}
