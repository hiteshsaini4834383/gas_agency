import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class PrivacyPolicyController extends GetxController {
  var isLoading = false.obs;
  var privacyPolicyList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchPrivacyPolicy();
  }

  void fetchPrivacyPolicy() async {
    isLoading.value = true;

    final result = await ApiService.getPrivacyPolicy();

    if (result["success"]) {
      privacyPolicyList.value = List<Map<String, dynamic>>.from(result["data"]);
    } else {
      Get.snackbar(
        "Error",
        result["message"],
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFFFFE0E0),
        colorText: const Color(0xFFB00020),
        margin: const EdgeInsets.all(16),
      );
    }

    isLoading.value = false;
  }
}
