import 'package:get/get.dart';

class SalonDetailsController extends GetxController {
  Map<String, dynamic>? salonData;
  
  int selectedTabIndex = 0;
  
  void selectTab(int index) {
    selectedTabIndex = index;
    update();
  }

  // Set of selected service indices
  Set<int> selectedServices = {};

  void toggleService(int index) {
    if (selectedServices.contains(index)) {
      selectedServices.remove(index);
    } else {
      selectedServices.add(index);
    }
    update();
  }

  final List<String> tabs = ["Hair Cut", "Hair Styling", "Hair Treatments", "Combo"];

  final List<Map<String, dynamic>> availableServices = [
    {"name": "Hair Cut", "price": "\$10.00", "time": "30 Mins"},
    {"name": "Hair Wash", "price": "\$5.00", "time": "30 Mins"},
    {"name": "Hair Coloring", "price": "\$25.00", "time": "60 Mins"},
  ];
}
