import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:gopokoloko/controllers/authControllers/create_profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocationController extends GetxController {
  final String googlePlace = 'AIzaSyB4wGHBXJ-dChV01-uANEvPUgJD9vGRz8w';
  late GoogleMapController googleMapController;
  Rx<LatLng> currentLocation =
      const LatLng(37.42796133580664, -122.0857449655962).obs;
  RxSet<Marker> markers = <Marker>{}.obs;
  late BitmapDescriptor customMarkerIcon;
  final address = TextEditingController().obs;
  RxBool isLocationSelected = false.obs;
  var locations = <Map<String, String>>[].obs;
  var selectedLocationIndex = 0.obs;
  RxDouble latitude = RxDouble(40.710623);
  RxDouble longitude = RxDouble(-74.005804);

  @override
  void onInit() {
    super.onInit();

    loadCustomMarker();
  }

  Future<void> loadCustomMarker() async {
    try {
      // ignore: deprecated_member_use
      customMarkerIcon = await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(60, 80)),
        'assets/images/marke2.png',
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to load custom marker: $e');
    }
  }

  Future<void> getCurrentLocation({double? lat, double? lng}) async {
    try {
      Position position = await _determinePosition();
      latitude.value = position.latitude;
      longitude.value = position.longitude;
      currentLocation.value = LatLng(position.latitude, position.longitude);
      getAddressFromLatLong(lat: position.latitude, long: position.longitude);
      if (lat != null && lng != null) {
        var selectedValue = LatLng(lat, lng);
        moveCameraToCurrentLocation(selectedValue);
      } else {
        moveCameraToCurrentLocation(currentLocation.value);
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to get location: $e');
    }
  }

  getAddressFromLatLong({required double lat, required double long}) async {
    final pc = Get.put(CreateProfileController());
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        lat,
        long,
      );

      if (placemarks.isNotEmpty) {
        Placemark place = placemarks[0];
        address.value.text =
            '${place.street},${place.subLocality},${place.locality}, ${place.administrativeArea} ${place.postalCode}, ${place.country}';

        isLocationSelected.value = true;
      } else {
        address.value.text = "Address not found";
        isLocationSelected.value = false;
      }
      pc.adress.value.text = address.value.text;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }

    return address.value.text;
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw 'Location services are disabled.';
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw 'Location permissions are denied.';
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw 'Location permissions are permanently denied.';
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  void moveCameraToCurrentLocation(LatLng tappedPoint) {
    latitude.value = tappedPoint.latitude;
    longitude.value = tappedPoint.longitude;
    getAddressFromLatLong(lat: latitude.value, long: longitude.value);
    markers.clear();
    markers.add(
      Marker(
        markerId: const MarkerId('currentLocation'),
        position: tappedPoint,
        icon: customMarkerIcon,
      ),
    );

    googleMapController.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(
          target: tappedPoint,
          zoom: 16.0,
        ),
      ),
    );
  }

  void setGoogleMapController(GoogleMapController controller) {
    googleMapController = controller;
  }
}
