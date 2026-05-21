import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import '../../../../utils/constants/app_colors.dart';
import '../../../../utils/navigation/app_routes.dart';
import '../../../../utils/widgets/premium_image.dart';
import '../../../../utils/widgets/custom_drawer.dart';
import '../../mens_service_screen/controller/home_controller.dart';
import '../controller/female_controller.dart';
import '../../../../utils/widgets/custom_bottom_nav.dart';
import '../../bookings/view/bookings_view.dart';
import '../../profile/view/profile_view.dart';

class FemaleScreen extends StatelessWidget {
  const FemaleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FemaleController());
    final homeController = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    return GetBuilder<HomeController>(
      builder: (hCtrl) => Scaffold(
        backgroundColor: Colors.white,
        drawer: const CustomDrawer(),
        bottomNavigationBar: CustomBottomNav(
          currentIndex: hCtrl.currentIndex,
          onTap: hCtrl.changeBottomNavIndex,
          favoritesCount: hCtrl.favoriteSalons.length,
        ),
        body: switch (hCtrl.currentIndex) {
          1 => SafeArea(
              child: BookingsView(
                showBackButton: true,
                onBack: () => hCtrl.changeBottomNavIndex(0),
              ),
            ),
          2 => _FavoritesView(controller: hCtrl),
          3 => const SafeArea(child: ProfileView()),
          _ => _HomeBody(controller: controller, homeController: hCtrl),
        },
      ),
    );
  }
}

class _HomeBody extends StatelessWidget {
  const _HomeBody({required this.controller, required this.homeController});

  final FemaleController controller;
  final HomeController homeController;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _Header(),
            const SizedBox(height: 24),
            const _SearchBar(),
            const SizedBox(height: 24),
            const _PromoBanner(),
            const SizedBox(height: 32),
            _SectionHeader(title: "Our Services", onSeeAll: () {}),
            const SizedBox(height: 16),
            _ServicesList(controller: controller),
            const SizedBox(height: 32),
            const _NearbySalonsHeader(),
            const SizedBox(height: 16),
            _SalonList(controller: controller, homeController: homeController),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Builder(
              builder: (ctx) => GestureDetector(
                onTap: () => Scaffold.of(ctx).openDrawer(),
                child: const Icon(Icons.menu, color: AppColors.primaryBlueColor),
              ),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "YOUR LOCATION",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  "Lakewood, California",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFEEEBFF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.notifications, size: 24, color: Color(0xFF7B5CE5)),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.15)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey, size: 22),
          SizedBox(width: 12),
          Text("Search services or stylists", style: TextStyle(color: Colors.grey, fontSize: 14)),
        ],
      ),
    );
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0052D4), Color(0xFF4364F7)],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              bottom: -20,
              child: Opacity(
                opacity: 0.2,
                child: Icon(Icons.spa, size: 200, color: Colors.white),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "LIMITED OFFER",
                      style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "New Client\nSpecial!",
                    style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, height: 1.1),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Get 25% OFF your first\nBalayage or Spa Day.",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF0052D4),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: const Text("Book Now", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.onSeeAll});

  final String title;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        // if (onSeeAll != null)
        //   GestureDetector(
        //     onTap: onSeeAll,
        //     child: const Text(
        //       "View All",
        //       style: TextStyle(color: AppColors.primaryBlueColor, fontSize: 12, fontWeight: FontWeight.bold),
        //     ),
        //   ),
      ],
    );
  }
}

class _NearbySalonsHeader extends StatelessWidget {
  const _NearbySalonsHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text("Nearby Salons", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        GestureDetector(
          onTap: () => context.push(AppRoutes.mapScreen),
          child: const Row(
            children: [
              Icon(Icons.location_on_outlined, color: AppColors.primaryBlueColor, size: 16),
              SizedBox(width: 4),
              Text(
                "View on Map",
                style: TextStyle(color: AppColors.primaryBlueColor, fontSize: 13, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ServicesList extends StatelessWidget {
  const _ServicesList({required this.controller});

  final FemaleController controller;

  static const _routeMap = {
    'haircut': AppRoutes.femaleHaircutScreen,
    'hair cut': AppRoutes.femaleHaircutScreen,
    'haircuts': AppRoutes.femaleHaircutScreen,
    'massage': AppRoutes.femaleWellnessScreen,
    'wax': AppRoutes.femaleHairstylingScreen,
    'waxin': AppRoutes.femaleHairstylingScreen,
    'facial': AppRoutes.femaleFacialScreen,
    'facials': AppRoutes.femaleFacialScreen,
    'nails': AppRoutes.femaleNailsScreen,
    'nail': AppRoutes.femaleNailsScreen,
  };

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: controller.services.map((service) {
          final route = _routeMap[service['title'].toString().toLowerCase()];
          return Padding(
            padding: const EdgeInsets.only(right: 20),
            child: GestureDetector(
              onTap: route != null ? () => context.push(route) : null,
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: service['color'],
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Icon(
                        service['icon'] ?? Icons.miscellaneous_services,
                        color: service['iconColor'] ?? Colors.white,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    service['title'],
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _SalonList extends StatelessWidget {
  const _SalonList({required this.controller, required this.homeController});

  final FemaleController controller;
  final HomeController homeController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: controller.topRatedSalons
          .map((salon) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _SalonCard(salon: salon),
              ))
          .toList(),
    );
  }
}

class _SalonCard extends StatelessWidget {
  const _SalonCard({required this.salon});

  final Map<String, dynamic> salon;

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (hCtrl) {
        final isFav = hCtrl.isFavorite(salon);
        return GestureDetector(
          onTap: () => context.push(AppRoutes.salonDetailsScreen, extra: salon),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: CommonNetworkImage(
                    imageUrl: salon['imageUrl'],
                    width: 90,
                    height: 90,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            salon['title'],
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          GestureDetector(
                            onTap: () => hCtrl.toggleFavorite(salon),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              size: 20,
                              color: isFav ? Colors.red : Colors.grey[300],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.location_on, size: 14, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(salon['location'], style: const TextStyle(color: Colors.grey, fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.star, size: 16, color: Colors.amber),
                              const SizedBox(width: 4),
                              Text(salon['rating'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              const SizedBox(width: 4),
                              Text(salon['reviews'], style: const TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEEBFF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              "Book",
                              style: TextStyle(color: Color(0xFF7B5CE5), fontSize: 12, fontWeight: FontWeight.bold),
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
      },
    );
  }
}

class _FavoritesView extends StatelessWidget {
  const _FavoritesView({required this.controller});

  final HomeController controller;

  Future<bool?> _confirmRemove(BuildContext context, String name) {
    return showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 24),
            const Text("Remove from Favorites", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Divider(height: 1),
            const SizedBox(height: 16),
            const Text("Are you sure you want to remove this?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Text(
              "Removing this salon will delete it from your saved favourites list.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 32),
            _sheetButton(
              label: "Yes, Remove Salon",
              outlined: true,
              onTap: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: 12),
            _sheetButton(
              label: "Keep in Favorites",
              onTap: () => Navigator.of(context).pop(false),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _sheetButton({required String label, required VoidCallback onTap, bool outlined = false}) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: outlined
          ? OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFE0E0E0)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(label, style: const TextStyle(color: AppColors.primaryBlueColor, fontSize: 16, fontWeight: FontWeight.bold)),
            )
          : ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlueColor,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(label, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => controller.changeBottomNavIndex(0),
                  child: const Icon(Icons.arrow_back_ios_new, size: 20),
                ),
                const SizedBox(width: 16),
                const Text("Favourites", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: controller.favoriteSalons.isEmpty
                ? const Center(child: Text("No favourites yet", style: TextStyle(color: Colors.grey)))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    itemCount: controller.favoriteSalons.length,
                    itemBuilder: (context, index) {
                      final salon = controller.favoriteSalons[index];
                      return Dismissible(
                        key: Key(salon['title'] ?? index.toString()),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (_) => _confirmRemove(context, salon['title'] ?? ""),
                        onDismissed: (_) => controller.toggleFavorite(salon),
                        background: Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEBEE),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.delete_outline, color: Colors.red, size: 28),
                              SizedBox(height: 4),
                              Text("Remove", style: TextStyle(color: Colors.red, fontSize: 12, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: _SalonCard(salon: salon),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}