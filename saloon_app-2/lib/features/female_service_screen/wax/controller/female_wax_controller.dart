import 'package:get/get.dart';

class FemaleHairstylingController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;
  
  final List<String> categories = [
    "All Styles",
    "Formal",
    "Casual",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Full Honey Waxing",
      "rating": "5.0",
      "time": "60 Min",
      "price": "55.00",
      "image": "assets/images/full_honey_waxing_female_img.jpg",
    },
    {
      "name": "Rica Brazilian Waxing",
      "rating": "4.9",
      "time": "90 Min",
      "price": "85.00",
      "image": "assets/images/rica_brazillian_waxing_female_img.jpg",
    },
    {
      "name": "Full Arms & Legs Combo",
      "rating": "5.0",
      "time": "120 Min",
      "price": "120.00",
      "image": "assets/images/full_arm_and_leg_wax_combo_img.jpg",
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
  }
}
