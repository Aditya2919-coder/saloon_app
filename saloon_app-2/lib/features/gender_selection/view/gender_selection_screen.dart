import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/navigation/app_routes.dart';
import '../controller/gender_selection_controller.dart';

class GenderSelectionScreen extends GetView<GenderSelectionController> {
  const GenderSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          "GlowUp",
          style: TextStyle(
            color: AppColors.primaryBlueColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Who are we pampering\ntoday?",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF2C3258),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Select your preference for personalized\nservices.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 40),

              // Cards
              Obx(() => _buildSelectionCard(
                    title: "Female",
                    icon: Icons.face_3,
                    isSelected: controller.selectedGender.value == "Female",
                    onTap: () => controller.selectGender("Female"),
                  )),
              const SizedBox(height: 20),
              Obx(() => _buildSelectionCard(
                    title: "Male",
                    icon: Icons.face,
                    isSelected: controller.selectedGender.value == "Male",
                    onTap: () => controller.selectGender("Male"),
                  )),

              const Spacer(),

              // Bottom Actions
              TextButton(
                onPressed: () {
                  context.push(AppRoutes.homeScreen);
                },
                child: const Text(
                  "Skip for now",
                  style: TextStyle(
                    color: AppColors.primaryBlueColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: Obx(() => ElevatedButton(
                  onPressed: controller.selectedGender.value.isEmpty 
                    ? null 
                    : () {
                        if (controller.selectedGender.value == 'Female') {
                          context.push(AppRoutes.femaleServiceScreen);
                        } else {
                          context.push(AppRoutes.homeScreen);
                        }
                      },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlueColor,
                    disabledBackgroundColor: Colors.grey[300],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Continue",
                        style: TextStyle(
                          color: controller.selectedGender.value.isEmpty ? Colors.grey[500] : Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward,
                        color: controller.selectedGender.value.isEmpty ? Colors.grey[500] : Colors.white,
                        size: 20,
                      )
                    ],
                  ),
                )),
              ),
              const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSelectionCard({
    required String title,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppColors.primaryBlueColor : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.05),
              blurRadius: 15,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFF1EFFF), // Light purple
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.primaryBlueColor, size: 36),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF2C3258),
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
