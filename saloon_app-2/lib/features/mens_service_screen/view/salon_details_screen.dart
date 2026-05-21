import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/navigation/app_routes.dart';
import '../../../../utils/widgets/premium_image.dart';
import '../controller/salon_details_controller.dart';
import '../controller/home_controller.dart';

class SalonDetailsScreen extends StatelessWidget {
  final Map<String, dynamic>? salonData;
  const SalonDetailsScreen({super.key, this.salonData});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SalonDetailsController());
    final homeController = Get.isRegistered<HomeController>() ? Get.find<HomeController>() : Get.put(HomeController());
    controller.salonData = salonData;

    // Determine info (fallback to mockup data if null layout)
    final title = salonData?['title'] ?? "Hair Avenue";
    final imageUrl = salonData?['imageUrl'] ?? '';
    final location = salonData?['location'] ?? "No 03,Kadalana Road, Kadalana, Moratuwa";
    final rating = salonData?['rating'] ?? "4.7";
    final reviews = salonData?['reviews'] ?? "(312)";

    return GetBuilder<SalonDetailsController>(
      builder: (_) {
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFA),
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nav Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildIconButton(Icons.arrow_back_ios_new, () => Navigator.of(context).pop()),
                        GetBuilder<HomeController>(
                          builder: (hCtrl) {
                            bool isFav = hCtrl.isFavorite(salonData);
                            return _buildIconButton(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              () => hCtrl.toggleFavorite(salonData),
                              color: isFav ? Colors.red : Colors.black,
                            );
                          }
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    
                    // Hero Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: CommonNetworkImage(
                        imageUrl: imageUrl,
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    // Info Section
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on_outlined, color: Colors.grey, size: 18),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            location,
                            style: const TextStyle(color: Colors.grey, fontSize: 13, height: 1.3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.access_time_outlined, color: Colors.grey, size: 18),
                        const SizedBox(width: 6),
                        const Text(
                          "9AM-10PM, Mon -Sun",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber, size: 18),
                        const SizedBox(width: 6),
                        Text(
                          "$rating $reviews",
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    // Description
                    const Text(
                      "Hair Avenue provides expert haircuts, styling, along with services like facials, cleanups, skincare and makeup to keep you looking your best.",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Tabs
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(controller.tabs.length, (index) {
                          final isSelected = controller.selectedTabIndex == index;
                          return GestureDetector(
                            onTap: () => controller.selectTab(index),
                            child: Container(
                              padding: const EdgeInsets.only(bottom: 8),
                              margin: const EdgeInsets.only(right: 24),
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: isSelected ? AppColors.primaryBlueColor : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                              ),
                              child: Text(
                                controller.tabs[index],
                                style: TextStyle(
                                  color: isSelected ? AppColors.primaryBlueColor : Colors.grey[500],
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    
                    // Divider
                    Container(
                      height: 1,
                      color: Colors.grey.withOpacity(0.1),
                      margin: const EdgeInsets.only(bottom: 24),
                    ),
                    
                    // Services List
                    Column(
                      children: List.generate(controller.availableServices.length, (index) {
                        final service = controller.availableServices[index];
                        final isSelected = controller.selectedServices.contains(index);
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _buildServiceItem(
                            service['name'], 
                            service['price'], 
                            service['time'],
                            isSelected,
                            () => controller.toggleService(index),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: controller.selectedServices.isNotEmpty 
            ? Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        context.push(AppRoutes.stylistSelectScreen);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlueColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: Text(
                        "Continue (${controller.selectedServices.length})",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : const SizedBox.shrink(),
        );
      }
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap, {Color color = Colors.black}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.withOpacity(0.15)),
        ),
        child: Icon(icon, size: 20, color: color),
      ),
    );
  }

  Widget _buildServiceItem(String name, String price, String time, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primaryBlueColor.withOpacity(0.3) : Colors.transparent,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      price,
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Icon(Icons.access_time_outlined, color: Colors.grey, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      time,
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            isSelected 
              ? const Icon(Icons.check_circle, size: 24, color: AppColors.primaryBlueColor)
              : Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 1.5),
                  ),
                  child: const Icon(Icons.add, size: 16, color: Colors.black),
                ),
          ],
        ),
      ),
    );
  }
}
