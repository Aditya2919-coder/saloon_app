import 'package:get/get.dart';

class FemaleNailsController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;
  
  final List<String> categories = [
    "All",
    "Manicure",
    "Pedicure",
    "Nail Art",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Classic Pedicure",
      "rating": "4.8",
      "desc": "Professional nail shaping..",
      "time": "30 min",
      "price": "25",
      "image": "assets/images/classic_pedicure_female_img.jpg",
    },
    {
      "name": "Gel Manicure",
      "rating": "4.9",
      "desc": "Long-lasting gel polish with..",
      "time": "45 min",
      "price": "45",
      "image": "assets/images/gel_manicure_female_img.jpg",
    },
    {
      "name": "Premium Nail Art",
      "rating": "5.0",
      "desc": "Custom hand-painted..",
      "time": "60 min",
      "price": "60",
      "image": "assets/images/premium_nail_female_img.jpeg",
    },
    {
      "name": "Paraffin Wax Treatment",
      "rating": "5.0",
      "desc": "Custom hand-painted..",
      "time": "60 min",
      "price": "60",
      "image": "assets/images/paraffin_treatment_female_img.jpeg",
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
