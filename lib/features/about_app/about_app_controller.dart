import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class AboutAppController extends GetxController {
  var isLoading = true.obs;
  var aboutAppList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchAboutApp();
  }

  Future<void> fetchAboutApp() async {
    try {
      isLoading.value = true;
      final result = await ApiService.getAboutApp();

      if (result['success']) {
        aboutAppList.value = List<Map<String, dynamic>>.from(result['data']);
      } else {
        Get.snackbar("Error", result['message'],
            backgroundColor: Colors.red.shade100,
            colorText: Colors.red.shade900,
            snackPosition: SnackPosition.BOTTOM);
      }
    } finally {
      isLoading.value = false;
    }
  }
}
