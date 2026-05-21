import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/widgets/premium_image.dart';
import '../controller/profile_controller.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/navigation/app_routes.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<ProfileController>() 
        ? Get.find<ProfileController>() 
        : Get.put(ProfileController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: GetBuilder<ProfileController>(
        builder: (_) {
          return SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                
                const Text(
                  "Profile",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 24),
                
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    PremiumImage(
                      fileImagePath: controller.profileImagePath,
                      width: 110,
                      height: 110,
                      isCircular: true,
                      placeholder: Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[100],
                          border: Border.all(color: AppColors.primaryBlueColor, width: 3),
                        ),
                        child: const Icon(Icons.person, size: 50, color: Colors.grey),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => _showImageSourceBottomSheet(context, controller),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryBlueColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.edit, size: 16, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  "Aditya Sharma",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                const SizedBox(height: 4),
                const Text(
                  "aditya.mali@example.com",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 32),

            // 2. Profile Options List
            _buildProfileOption(
              icon: Icons.person_outline, 
              title: "Edit Profile", 
              onTap: () {
                Get.snackbar("Profile", "Edit Profile feature coming soon!");
              },
            ),
            _buildProfileOption(
              icon: Icons.calendar_today_outlined, 
              title: "My Booking", 
              onTap: () {
                context.push(AppRoutes.bookingsScreen);
              },
            ),
            _buildProfileOption(
              icon: Icons.notifications_none, 
              title: "Notification", 
              onTap: () {
                Get.snackbar("Notifications", "You have 2 new notifications.");
              },
              badgeCount: 2,
            ),
            _buildProfileOption(
              icon: Icons.payment_outlined, 
              title: "Payment Methods", 
              onTap: () {
                context.push(AppRoutes.selectPaymentScreen);
              },
            ),
            _buildProfileOption(
              icon: Icons.security_outlined, 
              title: "Security", 
              onTap: () {
                Get.snackbar("Security", "Security settings coming soon!");
              },
            ),
            _buildProfileOption(
              icon: Icons.language_outlined, 
              title: "Language", 
              onTap: () {
                // Should show language select bottom sheet or screen
                Get.snackbar("Language", "Language settings coming soon!");
              },
              trailing: "English (US)",
            ),
            _buildProfileOption(
              icon: Icons.info_outline, 
              title: "Help & Support", 
              onTap: () {
                Get.snackbar("Support", "Connecting to support...");
              },
            ),
            _buildProfileOption(
              icon: Icons.logout, 
              title: "Logout", 
              onTap: () => _showLogoutConfirmDialog(context),
              textColor: Colors.redAccent,
              iconColor: Colors.redAccent,
              showDivider: false,
            ),
            
            const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showLogoutConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                context.go(AppRoutes.loginScreen);
              },
              child: const Text("Logout", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }


  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    String? trailing,
    int? badgeCount,
    Color textColor = Colors.black,
    Color iconColor = Colors.grey,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (badgeCount != null)
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryBlueColor,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    badgeCount.toString(),
                    style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              if (trailing != null)
                Text(
                  trailing,
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Divider(color: Colors.grey[200], height: 1),
          ),
      ],
    );
  }

  void _showImageSourceBottomSheet(BuildContext context, ProfileController controller) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Profile Photo",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildSourceIcon(
                    icon: Icons.camera_alt,
                    label: "Camera",
                    onTap: () {
                      Navigator.pop(context);
                      controller.pickImage(ImageSource.camera);
                    },
                  ),
                  _buildSourceIcon(
                    icon: Icons.photo_library,
                    label: "Gallery",
                    onTap: () {
                      Navigator.pop(context);
                      controller.pickImage(ImageSource.gallery);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSourceIcon({required IconData icon, required String label, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primaryBlueColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryBlueColor, size: 30),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
