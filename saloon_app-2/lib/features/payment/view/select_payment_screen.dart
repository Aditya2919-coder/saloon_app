import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/app_colors.dart';
import '../controller/payment_controller.dart';

class SelectPaymentScreen extends StatelessWidget {
  const SelectPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentController());

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFAFAFA),
        elevation: 0,
        centerTitle: false,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          "Select payment method",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: GetBuilder<PaymentController>(
        builder: (_) {
          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 100),
                child: Column(
                  children: [
                    // Bill Summary Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlueColor,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primaryBlueColor.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Total Amount to Pay",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            controller.totalAmount,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Method 1: Credit/Debit Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.02),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => controller.selectMethod(0),
                            child: Row(
                              children: [
                                _buildRadioDot(controller.selectedMethod == 0),
                                const SizedBox(width: 12),
                                const Text(
                                  "Credit/ Debit Card",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (controller.selectedMethod == 0) ...[
                            const SizedBox(height: 16),
                            
                            // Case A: Saved Cards Exist
                            if (controller.savedCards.isNotEmpty) ...[
                              ...List.generate(controller.savedCards.length, (index) {
                                final card = controller.savedCards[index];
                                final isSelectedCard = controller.selectedSavedCardIndex == index;
                                return GestureDetector(
                                  onTap: () => controller.selectSavedCard(index),
                                  child: Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    color: Colors.transparent,
                                    child: Row(
                                      children: [
                                        card['type'] == 'visa' ? _buildVisa() : _buildMastercard(),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            "**** ${card['last4']}",
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                        _buildRadioDot(isSelectedCard),
                                      ],
                                    ),
                                  ),
                                );
                              }),
                              
                              const SizedBox(height: 4),
                              if (!controller.isAddingNewCard)
                                GestureDetector(
                                  onTap: controller.toggleAddCard,
                                  child: const Text(
                                    "+ Add Card",
                                    style: TextStyle(
                                      color: AppColors.primaryBlueColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                            ],

                            // Case B: Emtpy OR explicitly adding new card
                            if (controller.savedCards.isEmpty || controller.isAddingNewCard) ...[
                              if (controller.isAddingNewCard && controller.savedCards.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      "Add New Card",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: controller.toggleAddCard,
                                      child: const Icon(Icons.close, size: 20, color: Colors.black),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                              ],

                              _buildTextField('Card Number', controller.numCtrl),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  Expanded(child: _buildTextField('MM/YY', controller.dateCtrl)),
                                  const SizedBox(width: 12),
                                  Expanded(child: _buildTextField('CVC', controller.cvcCtrl)),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildTextField('Card Holder Name', controller.nameCtrl),
                            ]
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Method 2: Apple Pay
                    GestureDetector(
                      onTap: () => controller.selectMethod(1),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Row(
                          children: [
                            _buildRadioDot(controller.selectedMethod == 1),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text("Apple Pay", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black)),
                            ),
                            _buildApplePayLogo(),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Method 3: Google Pay
                    GestureDetector(
                      onTap: () => controller.selectMethod(2),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Row(
                          children: [
                            _buildRadioDot(controller.selectedMethod == 2),
                            const SizedBox(width: 12),
                            const Expanded(
                              child: Text("Google Pay", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black)),
                            ),
                            _buildGooglePayLogo(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              Positioned(
                bottom: 20, left: 20, right: 20,
                child: Builder(
                  builder: (context) {
                    String baseText = "Pay";
                    bool isButtonActive = false;

                    if (controller.selectedMethod == 0) {
                      if (controller.savedCards.isEmpty) {
                        baseText = "Pay";
                        isButtonActive = controller.isFormValid;
                      } else {
                        if (controller.isAddingNewCard) {
                          baseText = "Save Card";
                          isButtonActive = controller.isFormValid;
                        } else {
                          baseText = "Pay";
                          isButtonActive = true; 
                        }
                      }
                    } else {
                      baseText = "Pay";
                      isButtonActive = true;
                    }

                    String finalButtonText = baseText == "Save Card" ? "Save Card" : "Pay ${controller.totalAmount}";

                    return SizedBox(
                      height: 54,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isButtonActive ? () => controller.processAction(context) : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isButtonActive ? AppColors.primaryBlueColor : Colors.grey[300],
                          disabledBackgroundColor: Colors.grey[300],
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          elevation: 0,
                        ),
                        child: Text(
                          finalButtonText,
                          style: TextStyle(
                            color: isButtonActive ? Colors.white : Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ),
            ],
          );
        }
      ),
    );
  }

  Widget _buildRadioDot(bool isSelected) {
    return Container(
      width: 20, height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSelected ? AppColors.primaryBlueColor : Colors.grey,
          width: isSelected ? 5.5 : 1.5,
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, TextEditingController ctrl) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w400),
          isDense: true,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Widget _buildMastercard() {
    return Container(
      width: 44, height: 28,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey[200]!)
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(left: 8, child: Container(width: 14, height: 14, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFEB001B)))),
          Positioned(right: 8, child: Container(width: 14, height: 14, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFF79E1B)))),
        ],
      )
    );
  }

  Widget _buildVisa() {
    return Container(
      width: 44, height: 28,
      decoration: BoxDecoration(
        color: const Color(0xFF1434CB), 
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: const Text("VISA", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 11, fontStyle: FontStyle.italic)),
    );
  }

  Widget _buildApplePayLogo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(4)),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.apple, color: Colors.white, size: 14),
          Text("Pay", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildGooglePayLogo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: Colors.white, border: Border.all(color: Colors.grey[300]!), borderRadius: BorderRadius.circular(4)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text("G ", style: TextStyle(color: Color(0xFF4285F4), fontWeight: FontWeight.bold, fontSize: 12)),
          Text("Pay", style: TextStyle(color: Colors.grey[600], fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }
}
