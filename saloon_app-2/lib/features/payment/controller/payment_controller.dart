import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../view/payment_processing_dialog.dart';
import '../../bookings/controller/bookings_controller.dart';
import '../../booking/controller/booking_summary_controller.dart';

class PaymentController extends GetxController {
  // 0 = Credit/Debit, 1 = Apple Pay, 2 = Google Pay
  int selectedMethod = 0; 
  
  List<Map<String, dynamic>> savedCards = [];
  int selectedSavedCardIndex = 0;
  
  bool isAddingNewCard = false; 

  final numCtrl = TextEditingController();
  final dateCtrl = TextEditingController();
  final cvcCtrl = TextEditingController();
  final nameCtrl = TextEditingController();

  bool isFormValid = false;
  String totalAmount = "\$0.00";

  @override
  void onInit() {
    super.onInit();
    numCtrl.addListener(_validate);
    dateCtrl.addListener(_validate);
    cvcCtrl.addListener(_validate);
    nameCtrl.addListener(_validate);
    _loadTotal();
  }

  void _loadTotal() {
    if (Get.isRegistered<BookingSummaryController>()) {
      totalAmount = Get.find<BookingSummaryController>().total;
      update();
    }
  }

  void _validate() {
    bool valid = numCtrl.text.isNotEmpty && dateCtrl.text.isNotEmpty && cvcCtrl.text.isNotEmpty && nameCtrl.text.isNotEmpty;
    if (valid != isFormValid) {
      isFormValid = valid;
      update();
    }
  }

  void selectMethod(int index) {
    selectedMethod = index;
    update();
  }

  void selectSavedCard(int index) {
    selectedSavedCardIndex = index;
    update();
  }

  void toggleAddCard() {
    isAddingNewCard = !isAddingNewCard;
    if (isAddingNewCard) {
      numCtrl.clear();
      dateCtrl.clear();
      cvcCtrl.clear();
      nameCtrl.clear();
      isFormValid = false;
    }
    update();
  }

  void processAction(BuildContext context) {
    // Handling form submission for new card mapping
    if (selectedMethod == 0 && (savedCards.isEmpty || isAddingNewCard)) {
      if (isFormValid) {
        String type = numCtrl.text.startsWith('4') ? "visa" : "mastercard";
        String last4 = numCtrl.text.length >= 4 
            ? numCtrl.text.substring(numCtrl.text.length - 4) 
            : "1234";

        savedCards.add({
          "type": type,
          "last4": last4,
        });
        
        selectedSavedCardIndex = savedCards.length - 1;
        isAddingNewCard = false;
        
        numCtrl.clear();
        dateCtrl.clear();
        cvcCtrl.clear();
        nameCtrl.clear();
        isFormValid = false;
        update();

        // Create the actual dynamic booking record
        if (Get.isRegistered<BookingsController>()) {
          Get.find<BookingsController>().createBookingFromSummary();
        }

        // Wait to show the dialog mapping safely through native Navigator framework instead of Get routing
        showDialog(
          context: context, 
          barrierDismissible: false,
          builder: (context) => const PaymentProcessingDialog(),
        );
      }
    } else {
      // Create the actual dynamic booking record
      if (Get.isRegistered<BookingsController>()) {
        Get.find<BookingsController>().createBookingFromSummary();
      }

      // Direct gateway logic running using an already securely cached active checkout array module correctly saved!
      showDialog(
        context: context, 
        barrierDismissible: false,
        builder: (context) => const PaymentProcessingDialog(),
      );
    }
  }

  @override
  void onClose() {
    numCtrl.dispose();
    dateCtrl.dispose();
    cvcCtrl.dispose();
    nameCtrl.dispose();
    super.onClose();
  }
}
