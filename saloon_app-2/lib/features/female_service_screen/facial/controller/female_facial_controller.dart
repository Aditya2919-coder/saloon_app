import 'package:get/get.dart';

class FemaleFacialController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;
  
  final List<String> categories = [
    "All",
    "Anti-Aging",
    "Hydration",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "HydraFacial Elite",
      "rating": "4.9",
      "desc": "Deep cleansing and intensive hydration.",
      "time": "60 MIN",
      "price": "150",
      "image": "assets/images/hydrafacial_female_img.jpg",
    },
    {
      "name": "Deep Cleansing Detox",
      "rating": "4.8",
      "desc": "Skin resurfacing for a brighter complexion.",
      "time": "45 MIN",
      "price": "120",
      "image": "assets/images/deep_cleansing_female_img.jpg",
    },
    {
      "name": "Vitamin C Brightening",
      "rating": "5.0",
      "desc": "Luxurious rejuvenation for glowing skin.",
      "time": "90 MIN",
      "price": "200",
      "image": "assets/images/vitaminC_female_img.jpg",
    },
    {
      "name": "Sculpting Gua Sha Facial",
      "rating": "5.0",
      "desc": "Luxurious rejuvenation for glowing skin.",
      "time": "90 MIN",
      "price": "200",
      "image": "assets/images/sculpiting_gua_sha_facial_femal_img.jpeg",
    },
    {
      "name": "Organic Soothing Facial",
      "rating": "5.0",
      "desc": "Luxurious rejuvenation for glowing skin.",
      "time": "90 MIN",
      "price": "200",
      "image": "assets/images/organic_soothing_female_img.jpg",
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
