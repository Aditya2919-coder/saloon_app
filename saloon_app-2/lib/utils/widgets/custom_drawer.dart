import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:saloon_app/features/mens_service_screen/controller/home_controller.dart';
import 'package:saloon_app/utils/extension/sized_box_extension.dart';
import 'package:saloon_app/utils/navigation/app_routes.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Get.isRegistered<HomeController>()) {
      Get.put(HomeController());
    }
    final GoRouterState state = GoRouterState.of(context);
    final String currentRoute = state.matchedLocation;

    return Drawer(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
              child: Center(
                child: Column(
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFF5EFFF),
                        border: Border.all(color: const Color(0xFFE9D5FF), width: 1.5),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 45,
                        color: Color(0xFF7B5CE5),
                      ),
                    ),
                    20.height,
                    const Text(
                      'Salon App',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              child: Divider(color: Color(0xFFF3F4F6), height: 1),
            ),
            
            20.height,
              
            _buildDrawerItem(
              icon: Icons.person_rounded,
              label: 'Profile',
              isSelected: currentRoute == AppRoutes.profileView,
              onTap: () {
                context.pop();
                context.push(AppRoutes.profileView);
              },
            ),

            GetBuilder<HomeController>(
              builder: (controller) {
                return Column(
                  children: [
                    _buildDrawerItem(
                      icon: Icons.face_3_rounded, // Woman icon
                      label: 'Female',
                      isSelected: controller.selectedGender == 'Female',
                      isGenderItem: true,
                      onTap: () {
                        controller.selectGender('Female');
                        context.pop();
                        context.push(AppRoutes.femaleServiceScreen);
                      },
                    ),
                    
                    _buildDrawerItem(
                      icon: Icons.face_rounded, // Man icon
                      label: 'Male',
                      isSelected: controller.selectedGender == 'Male',
                      isGenderItem: true,
                      onTap: () {
                        controller.selectGender('Male');
                        context.pop();
                        context.push(AppRoutes.homeScreen);
                      },
                    ),
                  ],
                );
              }
            ),

            const Spacer(),

            _buildDrawerItem(
              icon: Icons.logout_rounded,
              label: 'Logout',
              iconColor: const Color(0xFFEF4444),
              textColor: const Color(0xFFEF4444),
              onTap: () =>
                _showLogoutDialog(context)
              
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 10, 24, 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Version 2.4.0',
                    style: TextStyle(
                      color: Color(0xFF9CA3AF),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE5E7EB),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF7B5CE5),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isSelected = false,
    bool isGenderItem = false,
    Widget? trailing,
    Color? iconColor,
    Color? textColor,
  }) {
    // When selected, use a 'dark' theme for prominent gender items or a subtle one for nav items
    final Color selectedBg = isGenderItem 
        ? const Color(0xFF7B5CE5).withValues(alpha: 0.15) // Slightly darker overlay
        : const Color(0xFFF5EFFF);

    final Color primaryColor = const Color(0xFF7B5CE5);
    final Color normalIconColor = iconColor ?? const Color(0xFF4B5563);
    final Color normalTextColor = textColor ?? const Color(0xFF4B5563);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? selectedBg : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            border: isGenderItem && isSelected
                ? Border.all(color: primaryColor.withValues(alpha: 0.3), width: 1.5)
                : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? primaryColor : normalIconColor,
                size: 24,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600, // Extra bold for selected gender
                    color: isSelected ? primaryColor : normalTextColor,
                  ),
                ),
              ),
              if (trailing != null) trailing,
              if (isGenderItem && isSelected)
                const Icon(Icons.check_circle, color: Color(0xFF7B5CE5), size: 18),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Logout',
            style: TextStyle(fontWeight: FontWeight.w700)),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel',
                style: TextStyle(color: Color(0xFF9CA3AF))),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              context.go(AppRoutes.loginScreen);
            },
            child: const Text('Logout',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
