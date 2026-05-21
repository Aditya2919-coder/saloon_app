import 'package:get/get.dart';
import '../../../../utils/constants/app_images.dart';

class MassageController extends GetxController {
  final RxInt selectedCategoryIndex = 0.obs;

  final List<String> categories = [
    "Swedish",
    "Deep Tissue",
    "Hot Stone",
  ].obs;

  final RxSet<int> selectedIndices = <int>{}.obs;

  final RxList<Map<String, dynamic>> availableServices = <Map<String, dynamic>>[
    {
      "name": "Full Body Swedish",
      "rating": "4.9",
      "time": "60 Min",
      "price": "80.00",
      "image": AppImages.swedishMassage,
    },
    {
      "name": "Deep Tissue",
      "rating": "5.0",
      "time": "90 Min",
      "price": "110.00",
      "image": AppImages.deepTissueMassage,
    },
    {
      "name": "Neck & Shoulders",
      "rating": "4.7",
      "time": "30 Min",
      "price": "40.00",
      "image": AppImages.neckShoulderMassage,
    },
    {
      "name": "Full Body Swedish",
      "rating": "4.9",
      "time": "60 Min",
      "price": "80.00",
      "image": AppImages.swedishMassage,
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
