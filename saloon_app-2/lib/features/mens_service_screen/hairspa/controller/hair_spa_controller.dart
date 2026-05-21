import 'package:get/get.dart';
import '../../../../utils/constants/app_images.dart';

class HairSpaController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;

  final List<String> categories = [
    "All",
    "Hydration",
    "Scalp Care",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Ozone Treatment",
      "rating": "4.8",
      "time": "50 Min",
      "price": "60.00",
      "image": AppImages.ozoneTreatment,
    },
    {
      "name": "Hydration Mask",
      "rating": "4.9",
      "time": "30 Min",
      "price": "40.00",
      "image": AppImages.hydrationMask,
    },
    {
      "name": "Keratin Smooth",
      "rating": "5.0",
      "time": "120 Min",
      "price": "150.00",
      "image": AppImages.keratinSmooth,
    },
    {
      "name": "Hydration Mask",
      "rating": "4.9",
      "time": "30 Min",
      "price": "40.00",
      "image": AppImages.hydrationMask,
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
