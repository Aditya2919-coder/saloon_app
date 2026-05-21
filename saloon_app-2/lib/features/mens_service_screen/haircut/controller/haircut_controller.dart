import 'package:get/get.dart';
import '../../../../utils/constants/app_images.dart';

class HaircutController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;

  final List<String> categories = [
    "All",
    "Fade",
    "Buzz Trim",
    "Long Hair",
  ].obs;


  // Aligning with SalonDetailsController/BookingSummaryController requirements
  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Classic Fade",
      "rating": "4.9",
      "time": "30 Min",
      "price": "25.00",
      "image": AppImages.classicFade,
    },
    {
      "name": "Scissor Cut",
      "rating": "4.8",
      "time": "45 Min",
      "price": "35.00",
      "image": AppImages.scissorCut,
    },
    {
      "name": "Buzz Cut",
      "rating": "4.7",
      "time": "15 Min",
      "price": "15.00",
      "image": AppImages.buzzCut,
    },
    {
      "name": "central salon",
      "rating": "4.7",
      "time": "15 Min",
      "price": "15.00",
      "image": AppImages.buzzCut,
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

