import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:permission_handler/permission_handler.dart';

class AppBarController extends GetxController {
  RxString locationText = 'Namaste Guest'.obs;
  RxString searchQuery = ''.obs;

  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    print(locationText.value);
    _getCurrentLocation(); // Fetch location when the controller is initialized
  }

  Future<void> _getCurrentLocation() async {
    try {
      // Request permission explicitly
      if (await Permission.location.request().isDenied) {
        locationText.value = 'Namaste Guest';
        return;
      }

      // If permanently denied, open settings
      if (await Permission.location.isPermanentlyDenied) {
        locationText.value = 'Namaste Guest';
        openAppSettings();
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Reverse geocode
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks.first;
        String address = [
          place.locality,
          place.postalCode,
          place.country
        ].where((e) => e != null && e.isNotEmpty).join(', ');

        locationText.value = '$address';
      } else {
        print(locationText.value);
        locationText.value = 'Namaste Guest';

      }
    } catch (e) {
      print(locationText.value);

    locationText.value = 'Namaste Guest';
      print('Location Error: $e');
    }
  }
  void updateSearchQuery(String value) {
    searchQuery.value = value;
  }

  void updateLocation(String newLocation) {
    locationText.value = newLocation;
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}