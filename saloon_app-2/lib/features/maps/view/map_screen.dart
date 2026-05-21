import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../controller/map_controller.dart';
import '../../../../utils/constants/app_colors.dart';
import 'package:go_router/go_router.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SaloonMapController());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Map View (Free)",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: controller.mapController,
            options: MapOptions(
              initialCenter: SaloonMapController.initialCenter,
              initialZoom: 13,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.all,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.saloon_app.app',
              ),
              Obx(() => MarkerLayer(
                markers: [
                  // User current location marker
                  if (controller.currentPosition.value != null)
                    Marker(
                      point: controller.currentPosition.value!,
                      width: 40,
                      height: 40,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Icon(Icons.my_location, color: Colors.blue, size: 24),
                        ),
                      ),
                    ),
                  
                  // Search result marker (Red pin)
                  if (controller.searchResultPosition.value != null)
                    Marker(
                      point: controller.searchResultPosition.value!,
                      width: 50,
                      height: 50,
                      child: const Icon(Icons.location_pin, color: Colors.red, size: 50),
                    ),
                  
                  // Filtered Salon markers
                  ..._buildFilteredSalonMarkers(controller),
                ],
              )),
            ],
          ),
          
          // Search & Suggestions Section
          Obx(() => Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.search, color: AppColors.primaryBlueColor),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: controller.searchController,
                          decoration: const InputDecoration(
                            hintText: "Search location...",
                            border: InputBorder.none,
                            hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                          onChanged: controller.onSearchChanged,
                          onSubmitted: (val) => controller.searchLocation(val),
                        ),
                      ),
                      if (controller.isSearching.value)
                        const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      else if (controller.searchController.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.grey),
                          onPressed: () => controller.clearSearch(),
                        )
                      else
                        IconButton(
                          icon: const Icon(Icons.tune, color: Colors.grey),
                          onPressed: () => _showFilterBottomSheet(context, controller),
                        ),
                    ],
                  ),
                ),

                // Suggestions Dropdown
                if (controller.suggestions.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10),
                      ],
                    ),
                    constraints: const BoxConstraints(maxHeight: 250),
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemCount: controller.suggestions.length,
                      separatorBuilder: (context, index) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final suggestion = controller.suggestions[index];
                        return ListTile(
                          leading: const Icon(Icons.location_on_outlined, color: Colors.grey, size: 20),
                          title: Text(
                            suggestion['display_name'].split(',')[0],
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(
                            suggestion['display_name'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          onTap: () => controller.selectLocation(suggestion),
                        );
                      },
                    ),
                  ),
              ],
            ),
          )),

          Obx(() => controller.errorMessage.value.isNotEmpty
            ? Positioned(
                bottom: 110,
                left: 20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    controller.errorMessage.value,
                    style: const TextStyle(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            : const SizedBox.shrink()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controller.getUserLocation,
        backgroundColor: AppColors.primaryBlueColor,
        child: const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }

  List<Marker> _buildFilteredSalonMarkers(SaloonMapController controller) {
    return controller.filteredSalons.map((salon) {
      return Marker(
        point: LatLng(salon['lat'], salon['lng']),
        width: 60,
        height: 60,
        child: GestureDetector(
          onTap: () {
            Get.bottomSheet(_buildSalonInfoCard(salon), backgroundColor: Colors.transparent);
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.location_on, color: AppColors.primaryBlueColor, size: 45),
              Positioned(
                top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                  child: const Icon(Icons.cut, color: AppColors.primaryBlueColor, size: 15),
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  void _showFilterBottomSheet(BuildContext context, SaloonMapController controller) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 20),
            const Text("Filters", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            const Text("Sort by", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Obx(() => Column(
              children: [
                _buildSortOption("Nearest", controller),
                _buildSortOption("Top Rated", controller),
                _buildSortOption("Price low to high", controller),
                _buildSortOption("Price high to low", controller),
              ],
            )),
            const SizedBox(height: 24),
            const Text("Service Availability", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Obx(() => Row(
              children: [
                _buildGenderChip("All", controller),
                const SizedBox(width: 12),
                _buildGenderChip("Male only", controller),
                const SizedBox(width: 12),
                _buildGenderChip("Female Only", controller),
              ],
            )),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                controller.applyFilters();
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlueColor,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Apply", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String label, SaloonMapController controller) {
    return InkWell(
      onTap: () => controller.selectedSort.value = label,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(
              controller.selectedSort.value == label ? Icons.radio_button_checked : Icons.radio_button_off,
              color: controller.selectedSort.value == label ? AppColors.primaryBlueColor : Colors.grey,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildGenderChip(String label, SaloonMapController controller) {
    bool isSelected = controller.selectedGender.value == label;
    return InkWell(
      onTap: () => controller.selectedGender.value = label,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryBlueColor : Colors.grey[100],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.grey[600], fontSize: 13, fontWeight: FontWeight.w500)),
      ),
    );
  }

  Widget _buildSalonInfoCard(Map<String, dynamic> salon) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(salon['title'], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              IconButton(onPressed: () => Get.back(), icon: const Icon(Icons.close)),
            ],
          ),
          const Text("Open now • 9:00 AM - 10:00 PM", style: TextStyle(color: Colors.green, fontSize: 13)),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.amber, size: 18),
              const SizedBox(width: 4),
              Text("${salon['rating']} (120 reviews)"),
              const Spacer(),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlueColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Book Now", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
