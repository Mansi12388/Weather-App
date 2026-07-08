import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherController extends GetxController {
  // TextField Controller
  final TextEditingController cityController = TextEditingController();

  // Weather Service
  final WeatherService service = WeatherService();

  // Observable Weather Data
  Rxn<WeatherModel> weather = Rxn<WeatherModel>();

  // Loading Indicator
  RxBool loading = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Automatically fetch current location weather
    getCurrentLocationWeather();
  }

  // ===========================
  // Search Weather by City
  // ===========================
  Future<void> searchWeather() async {
    if (cityController.text.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter a city name",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    loading.value = true;

    weather.value = await service.getWeather(cityController.text.trim());

    loading.value = false;

    if (weather.value == null) {
      Get.snackbar(
        "Not Found",
        "City not found.",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    if (weather.value != null) {
      cityController.clear();
    }
  }

  // ===========================
  // Current Location Weather
  // ===========================
  Future<void> getCurrentLocationWeather() async {
    try {
      loading.value = true;

      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        Get.snackbar(
          "Location Disabled",
          "Please enable location service.",
          snackPosition: SnackPosition.BOTTOM,
        );

        loading.value = false;
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        loading.value = false;

        Get.snackbar(
          "Permission Denied",
          "Location permission denied.",
          snackPosition: SnackPosition.BOTTOM,
        );

        return;
      }

      if (permission == LocationPermission.deniedForever) {
        loading.value = false;

        Get.snackbar(
          "Permission Denied",
          "Location permission permanently denied.",
          snackPosition: SnackPosition.BOTTOM,
        );

        return;
      }

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      weather.value = await service.getWeatherByLocation(
        position.latitude,
        position.longitude,
      );
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      loading.value = false;
    }
  }

  @override
  void onClose() {
    cityController.dispose();
    super.onClose();
  }
}
