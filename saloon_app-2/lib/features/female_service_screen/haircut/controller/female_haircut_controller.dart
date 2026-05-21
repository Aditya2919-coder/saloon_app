import 'package:get/get.dart';

class FemaleHaircutController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;
  
  final List<String> categories = [
    "All Styles",
    "Short",
    "Medium",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Signature Haircut",
      "rating": "4.9",
      "time": "45 Min",
      "price": "40.00",
      "image": "assets/images/bridal_female_img.jpg",
    },
    {
      "name": "Hair Coloring & Highlights",
      "rating": "4.8",
      "time": "150 Min",
      "price": "55.00",
      "image": "assets/images/engagement_makeup_female_img.jpg",
    },
    {
      "name": "Deep Conditioning Spa",
      "rating": "5.0",
      "time": "40 Min",
      "price": "45.00",
      "image": "assets/images/party_makup_female_img.jpg",
    },
    {
      "name": "Keratin Treatment",
      "rating": "5.0",
      "time": "40 Min",
      "price": "45.00",
      "image": "assets/images/bridal_female_img.jpg",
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
