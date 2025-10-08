import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

class AddressController extends GetxController {
  var addressList = [
    {
      'name': 'John Doe',
      'address': '123 Main Street, New York, NY 10001',
      'phone': '+1 123 456 7890',
    },
    {
      'name': 'Jane Smith',
      'address': '456 Market Street, San Francisco, CA 94111',
      'phone': '+1 987 654 3210',
    },
  ].obs;

  var selectedAddressIndex = 0.obs;

  void selectAddress(int index) {
    selectedAddressIndex.value = index;
  }

  void addAddress(Map<String, String> newAddress) {
    addressList.add(newAddress);
  }



  // location work

  RxBool isLoading = false.obs;
  RxString currentAddress = ''.obs;

  Future<void> fetchCurrentLocation() async {
    isLoading.value = true;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar('Permission Denied', 'Location permission is required.');
        isLoading.value = false;
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar('Permission Denied',
          'Location permission is permanently denied. Please enable it from settings.');
      isLoading.value = false;
      return;
    }

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        currentAddress.value =
        '${place.name}, ${place.street}, ${place.locality}, ${place.postalCode}, ${place.country}';
      }
    } catch (e) {
      print(e);
      Get.snackbar('Error', 'Unable to fetch location.');
    }

    isLoading.value = false;
  }
}
