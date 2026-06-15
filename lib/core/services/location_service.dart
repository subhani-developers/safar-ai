import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter/foundation.dart';

class LocationService extends GetxService {
  final Rx<Position?> currentPosition = Rx<Position?>(null);
  final RxString currentAddress = ''.obs;
  final RxString currentCountry = ''.obs;
  final RxBool isLoading = false.obs;
  final RxString _errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with default values
    currentAddress.value = 'Location not available';
    currentCountry.value = 'Unknown';
  }

  Future<bool> requestPermission() async {
    try {
      final status = await Permission.location.request();
      return status.isGranted;
    } catch (e) {
      print('Permission error: $e');
      return false;
    }
  }

  Future<Position?> getCurrentLocation() async {
    final hasPermission = await requestPermission();
    if (!hasPermission) {
      print('⚠️ Location permission denied');
      currentAddress.value = 'Permission denied';
      return null;
    }

    try {
      isLoading.value = true;

      // Check if location services are enabled
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('⚠️ Location services disabled');
        currentAddress.value = 'Enable location services';
        isLoading.value = false;
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 8),
      );

      currentPosition.value = position;

      // Simple coordinate string (no reverse geocoding to avoid errors)
      currentAddress.value = '📍 ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}';
      currentCountry.value = 'Current Location';

      print('📍 Location obtained: ${currentAddress.value}');
      isLoading.value = false;
      return position;
    } catch (e) {
      print('❌ Location error: $e');
      _errorMessage.value = e.toString();
      currentAddress.value = 'Location unavailable';
      isLoading.value = false;
      return null;
    }
  }

  // For backward compatibility - returns coordinates string
  String getLocationString() {
    if (currentPosition.value != null) {
      return '${currentPosition.value!.latitude.toStringAsFixed(4)}, ${currentPosition.value!.longitude.toStringAsFixed(4)}';
    }
    return 'Location unknown';
  }

  // Get formatted address for display
  String getDisplayAddress() {
    if (currentAddress.value.isNotEmpty && currentAddress.value != 'Location not available') {
      return currentAddress.value;
    }
    return '📍 Location ready';
  }

  // Get country name (simplified)
  String getCountryName() {
    if (currentCountry.value != 'Unknown' && currentCountry.value != 'Current Location') {
      return currentCountry.value;
    }
    return 'your location';
  }

  Future<void> refreshLocation() async {
    await getCurrentLocation();
  }

  // Check if location is available
  bool get hasLocation => currentPosition.value != null;

  // Get error message if any
  String? get errorMessage => _errorMessage.value.isEmpty ? null : _errorMessage.value;
}