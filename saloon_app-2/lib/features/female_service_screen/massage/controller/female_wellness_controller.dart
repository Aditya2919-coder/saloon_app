import 'package:get/get.dart';

class FemaleWellnessController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;
  
  final List<String> categories = [
    "Relaxation",
    "Deep Tissue",
    "Body Care",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Swedish Aromatherapy",
      "rating": "4.8",
      "time": "90 Min \n• Light Pressure",
      "price": "120.00",
      "image": "assets/images/swedish_aromatherapy_massage_female_img.jpg",
    },
    {
      "name": "Deep Tissue Therapy",
      "rating": "4.9",
      "time": "60 Min \n• Essential Oils",
      "price": "95.00",
      "image": "assets/images/deep_tisshu_therapy_female_img.jpg",
    },
    {
      "name": "Full Body Glow Scrub",
      "rating": "5.0",
      "time": "90 Min \n• Deep Muscle Relaxation using smooth",
      "price": "150.00",
      "image": "assets/images/full_body_scrubs_female_img.jpg",
    },
    {
      "name": "Foot Reflexology",
      "rating": "5.0",
      "time": "90 Min \n• foot massage.",
      "price": "150.00",
      "image": "assets/images/foot-reflexology_massage_female_img.jpeg",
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
