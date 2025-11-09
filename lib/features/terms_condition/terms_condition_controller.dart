import 'package:get/get.dart';
import '../../core/api_service.dart';

import 'package:flutter/material.dart';

class TermsConditionController extends GetxController {
  var isLoading = true.obs;
  var termsConditionList = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchTermsCondition();
  }

  Future<void> fetchTermsCondition() async {
    try {
      isLoading.value = true;
      final result = await ApiService.getTermsCondition();

      if (result['success']) {
        termsConditionList.value = List<Map<String, dynamic>>.from(result['data']);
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
