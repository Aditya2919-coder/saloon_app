import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/navigation/app_routes.dart';
import '../../../../utils/widgets/premium_image.dart';
import '../controller/bookings_controller.dart';
import '../model/booking_model.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<BookingsController>() 
        ? Get.find<BookingsController>() 
        : Get.put(BookingsController());

    return GetBuilder<BookingsController>(
      builder: (_) {
        return Scaffold(
          backgroundColor: const Color(0xFFFAFAFA),
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Header Section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                           // Navigate to Home tab in CustomBottomNav
                           // Need to trigger changeBottomNavIndex(0) on HomeController?
                           // Actually, just standard pop or use goRouter
                            Navigator.of(context).pop();
                        },
                        child: const Icon(Icons.arrow_back_ios_new, size: 20, color: Colors.black),
                      ),
                      const SizedBox(width: 16),
                      const Text(
                        "Bookings",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                // 2. Tab Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildTabItem(controller, 0, "Upcoming"),
                      _buildTabItem(controller, 1, "Completed"),
                      _buildTabItem(controller, 2, "Cancelled"),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                Expanded(
                  child: _buildBookingsList(controller, context),
                ),
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildTabItem(BookingsController controller, int index, String label) {
    bool isSelected = controller.selectedTabIndex == index;
    return GestureDetector(
      onTap: () => controller.selectTab(index),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: isSelected ? AppColors.primaryBlueColor : Colors.grey,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            width: 80, 
            color: isSelected ? AppColors.primaryBlueColor : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildBookingsList(BookingsController controller, BuildContext context) {
    List<BookingModel> filteredList;
    switch (controller.selectedTabIndex) {
      case 0:
        filteredList = controller.upcomingBookings;
        break;
      case 1:
        filteredList = controller.completedBookings;
        break;
      case 2:
        filteredList = controller.cancelledBookings;
        break;
      default:
        filteredList = [];
    }

    if (filteredList.isEmpty) {
      return const Center(child: Text("No bookings found", style: TextStyle(color: Colors.grey)));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: filteredList.length,
      itemBuilder: (context, index) {
        final booking = filteredList[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: _buildBookingCard(context, controller, booking),
        );
      },
    );
  }

  Widget _buildBookingCard(BuildContext context, BookingsController controller, BookingModel booking) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          // Date, Time and optional status text
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${booking.date} - ${booking.time}",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              if (booking.status == BookingStatus.cancelled)
                const Text(
                  "Cancelled",
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Salon Info Row
          Row(
            children: [
              CommonNetworkImage(
                imageUrl: booking.imageUrl,
                width: 70,
                height: 70,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.salonName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      booking.location,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                        children: [
                          const TextSpan(text: "Services: "),
                          TextSpan(
                            text: booking.servicesString,
                            style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.normal),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Action Buttons
          Row(
            children: [
              if (booking.status == BookingStatus.upcoming) ...[
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: OutlinedButton(
                      onPressed: () => controller.cancelBooking(booking.id),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFE0E0E0)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text("Cancel Booking", style: TextStyle(color: AppColors.primaryBlueColor, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () {
                         context.push(AppRoutes.receiptScreen);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlueColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text("View Receipt", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ] else ...[
                // For completed or cancelled, just full width View Receipt if available
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: ElevatedButton(
                      onPressed: () {
                        context.push(AppRoutes.receiptScreen);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlueColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text("View Receipt", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
