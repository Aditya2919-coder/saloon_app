import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import '../service/location_service.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:dio/dio.dart';
import 'dart:async';

class SaloonMapController extends GetxController {
  final LocationService _locationService = LocationService();
  final MapController mapController = MapController();
  final TextEditingController searchController = TextEditingController();
  final Dio _dio = Dio();
  Timer? _debounce;
  final Distance distanceCalculator = const Distance();
  
  Rx<LatLng?> currentPosition = Rx<LatLng?>(null);
  Rx<LatLng?> searchResultPosition = Rx<LatLng?>(null);
  RxList<Map<String, dynamic>> suggestions = <Map<String, dynamic>>[].obs;
  
  // Filter States
  RxString selectedSort = "Nearest".obs;
  RxString selectedGender = "All".obs;
  RxList<Map<String, dynamic>> allSalons = <Map<String, dynamic>>[].obs;
  RxList<Map<String, dynamic>> filteredSalons = <Map<String, dynamic>>[].obs;

  RxBool isLoading = true.obs;
  RxBool isSearching = false.obs;
  RxString errorMessage = "".obs;

  static const LatLng initialCenter = LatLng(19.5761, 74.2070); // Sangamner, India

  @override
  void onInit() {
    super.onInit();
    _loadSalons();
  }

  @override
  void onReady() {
    super.onReady();
    getUserLocation();
  }

  @override
  void onClose() {
    searchController.dispose();
    _debounce?.cancel();
    super.onClose();
  }

  void _loadSalons() {
    allSalons.value = [
      {
        "title": "Hair Avenue",
        "lat": 19.5781,
        "lng": 74.2090,
        "location": "Sangamner, Maharashtra",
        "rating": 4.8,
        "price": 200,
        "gender": "All",
      },
      {
        "title": "Style Studio",
        "lat": 19.5801,
        "lng": 74.2150,
        "location": "Sangamner, Maharashtra",
        "rating": 4.5,
        "price": 150,
        "gender": "Male only",
      },
      {
        "title": "Urban Beauty",
        "lat": 19.5721,
        "lng": 74.2020,
        "location": "Sangamner, Maharashtra",
        "rating": 4.9,
        "price": 500,
        "gender": "Female Only",
      },
      {
        "title": "Central Salon",
        "lat": 19.5741,
        "lng": 74.2050,
        "location": "Sangamner, Maharashtra",
        "rating": 4.2,
        "price": 100,
        "gender": "All",
      }
    ];
    // Initial filter without camera move to prevent crash
    applyFilters(moveCamera: false);
  }

  void applyFilters({bool moveCamera = true}) {
    List<Map<String, dynamic>> temp = List.from(allSalons);

    // 1. Gender Filter
    if (selectedGender.value != "All") {
      temp = temp.where((s) => s['gender'] == selectedGender.value).toList();
    }

    // 2. Sorting
    if (selectedSort.value == "Nearest" && currentPosition.value != null) {
      temp.sort((a, b) {
        double distA = distanceCalculator.as(LengthUnit.Meter, currentPosition.value!, LatLng(a['lat'], a['lng']));
        double distB = distanceCalculator.as(LengthUnit.Meter, currentPosition.value!, LatLng(b['lat'], b['lng']));
        return distA.compareTo(distB);
      });
    } else if (selectedSort.value == "Top Rated") {
      temp.sort((a, b) => (b['rating'] as double).compareTo(a['rating']));
    } else if (selectedSort.value == "Price low to high") {
      temp.sort((a, b) => (a['price'] as int).compareTo(b['price']));
    } else if (selectedSort.value == "Price high to low") {
      temp.sort((a, b) => (b['price'] as int).compareTo(a['price']));
    }

    filteredSalons.value = temp;

    // Google Maps feature: Move camera to the best result found
    if (moveCamera && temp.isNotEmpty) {
      safeMove(LatLng(temp[0]['lat'], temp[0]['lng']), 15);
    }
  }

  void safeMove(LatLng position, double zoom) {
    try {
      // Delay to ensure MapController is attached to the widget
      Future.delayed(const Duration(milliseconds: 100), () {
        mapController.move(position, zoom);
      });
    } catch (e) {
      print("Map move error: $e");
    }
  }

  void clearSearch() {
    searchController.clear();
    suggestions.clear();
    searchResultPosition.value = null;
  }

  void onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.length > 2) {
        fetchSuggestions(query);
      } else {
        suggestions.clear();
      }
    });
  }

  Future<void> fetchSuggestions(String query) async {
    try {
      final response = await _dio.get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {
          'q': query,
          'format': 'json',
          'limit': 5,
        },
        options: Options(headers: {'User-Agent': 'SaloonApp/1.0'}),
      );
      if (response.data is List) {
        suggestions.value = List<Map<String, dynamic>>.from(response.data);
      }
    } catch (e) {
      print("Suggestion error: $e");
    }
  }

  Future<void> selectLocation(Map<String, dynamic> location) async {
    final lat = double.parse(location['lat']);
    final lon = double.parse(location['lon']);
    final newPos = LatLng(lat, lon);
    
    searchController.text = location['display_name'].split(',')[0];
    suggestions.clear();
    searchResultPosition.value = newPos;
    safeMove(newPos, 15);
  }

  Future<void> searchLocation(String query) async {
    if (query.isEmpty) return;
    try {
      isSearching.value = true;
      final response = await _dio.get(
        'https://nominatim.openstreetmap.org/search',
        queryParameters: {'q': query, 'format': 'json', 'limit': 1},
        options: Options(headers: {'User-Agent': 'SaloonApp/1.0'}),
      );

      if (response.data is List && (response.data as List).isNotEmpty) {
        final location = response.data[0];
        final newPos = LatLng(double.parse(location['lat']), double.parse(location['lon']));
        searchResultPosition.value = newPos;
        safeMove(newPos, 15);
      }
    } catch (e) {
      errorMessage.value = "Search failed.";
    } finally {
      isSearching.value = false;
      suggestions.clear();
    }
  }

  Future<void> getUserLocation() async {
    try {
      isLoading.value = true;
      final position = await _locationService.getCurrentLocation();
      if (position != null) {
        currentPosition.value = LatLng(position.latitude, position.longitude);
        applyFilters(moveCamera: false); 
        safeMove(currentPosition.value!, 14);
      }
    } catch (e) {
      errorMessage.value = "Could not get your location.";
    } finally {
      isLoading.value = false;
    }
  }
}
