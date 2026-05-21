import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';
import '../../../utils/constants/app_images.dart';
import '../../maps/service/location_service.dart';

class HomeController extends GetxController {
  final LocationService _locationService = LocationService();
  final Dio _dio = Dio();
  final Distance _distance = const Distance();

  int currentIndex = 0;
  int selectedServiceIndex = 0;
  String selectedGender = 'Female'; 
  
  Rx<LatLng?> currentPosition = Rx<LatLng?>(null);
  RxList<Map<String, dynamic>> nearbySalons = <Map<String, dynamic>>[].obs;
  RxBool isLoading = false.obs;
  String currentLocationName = "Locating...";

  @override
  void onInit() {
    super.onInit();
    getUserLocation();
  }

  void changeBottomNavIndex(int index) {
    currentIndex = index;
    update();
  }

  void selectGender(String gender) {
    selectedGender = gender;
    update();
  }

  void selectService(int index) {
    selectedServiceIndex = index;
    update();
  }

  final List<Map<String, dynamic>> services = [
    {"title": "Hair Cut", "icon": Icons.content_cut},
    {"title": "Hair Styling", "icon": Icons.face},
    {"title": "hair spa", "icon": Icons.brush},
    {"title": "Massage", "icon": Icons.spa},
  ];

  Future<void> getUserLocation() async {
    try {
      isLoading.value = true;
      final position = await _locationService.getCurrentLocation();
      if (position != null) {
        currentPosition.value = LatLng(position.latitude, position.longitude);
        await getAddressFromCoords(position.latitude, position.longitude);
        await fetchNearbySalons();
      }
    } catch (e) {
      print("Location error: $e");
    } finally {
      isLoading.value = false;
      update();
    }
  }

  Future<void> getAddressFromCoords(double lat, double lon) async {
    try {
      final response = await _dio.get(
        'https://nominatim.openstreetmap.org/reverse',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'format': 'json',
        },
        options: Options(headers: {'User-Agent': 'SaloonApp/1.0'}),
      );
      if (response.data != null) {
        final address = response.data['address'];
        currentLocationName = address['city'] ?? address['town'] ?? address['suburb'] ?? "Unknown Location";
      }
    } catch (e) {
      print("Geocoding error: $e");
    }
  }

  Future<void> fetchNearbySalons() async {
    if (currentPosition.value == null) return;

    try {
      final lat = currentPosition.value!.latitude;
      final lon = currentPosition.value!.longitude;
      
      // Fetch POIs (Salons) within a bounding box approx 20km
      final response = await _dio.get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {
          'q': 'beauty salon',
          'format': 'json',
          'lat': lat,
          'lon': lon,
          'addressdetails': 1,
          'limit': 25,
        },
        options: Options(headers: {'User-Agent': 'SaloonApp/1.0'}),
      );

      if (response.data is List) {
        final List results = response.data;
        List<Map<String, dynamic>> detectedSalons = [];

        for (var item in results) {
          final salonLat = double.parse(item['lat']);
          final salonLon = double.parse(item['lon']);
          final salonPos = LatLng(salonLat, salonLon);
          
          final double distKm = _distance.as(LengthUnit.Kilometer, currentPosition.value!, salonPos);

          // Filter by 20km radius
          if (distKm <= 20.0) {
            detectedSalons.add({
              "title": item['display_name'].split(',')[0],
              "location": item['address']['suburb'] ?? item['address']['neighbourhood'] ?? item['address']['city'] ?? "Nearby",
              "rating": (4.0 + (salonLat % 1.0)).toStringAsFixed(1), // Mock rating based on coord for variety
              "reviews": "(${(salonLon * 100).toInt() % 500})",
              "distance": "${distKm.toStringAsFixed(1)} km",
              "imageUrl": _getRandomSalonImage(item['display_name']),
              "lat": salonLat,
              "lng": salonLon,
            });
          }
        }

        // Sort by nearest first
        detectedSalons.sort((a, b) => double.parse(a['distance'].split(' ')[0]).compareTo(double.parse(b['distance'].split(' ')[0])));
        
        nearbySalons.value = detectedSalons;
      }
    } catch (e) {
      print("Fetching salons error: $e");
    }
  }

  String _getRandomSalonImage(String seed) {
    final images = [
      AppImages.hairAvenue,
      AppImages.centralSalon,
      AppImages.styleStudio,
      AppImages.urbanBeauty,
    ];
    return images[seed.length % images.length];
  }

  // Specific Favourites payload cache natively handling UI persistence strictly locally
  List<Map<String, dynamic>> favoriteSalons = [];

  void toggleFavorite(Map<String, dynamic>? salon) {
    if (salon == null) return;
    int index = favoriteSalons.indexWhere((s) => s['title'] == salon['title']);
    if (index >= 0) {
      favoriteSalons.removeAt(index);
    } else {
      favoriteSalons.add(salon);
    }
    update();
  }

  bool isFavorite(Map<String, dynamic>? salon) {
    if (salon == null) return false;
    return favoriteSalons.any((s) => s['title'] == salon['title']);
  }
}
