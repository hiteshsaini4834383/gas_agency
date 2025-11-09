import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LpgRefillAgentController extends GetxController {
  // Text Controllers
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController serviceAreaController = TextEditingController();
  final TextEditingController villageController = TextEditingController();
  final TextEditingController postOfficeController = TextEditingController();
  final TextEditingController policeStationController = TextEditingController();
  final TextEditingController districtController = TextEditingController();

  // Agent Details (Observable)
  final agentName = 'Aarav Mankolia'.obs;
  final agentMobile = '+91 88888 88888'.obs;

  // Loading state
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadAgentData();
  }

  void loadAgentData() {
    // Load agent data from API or local storage
    // Example:
    // mobileController.text = '88888 88888';
    // serviceAreaController.text = 'Sample Area';
  }

  bool validateInputs() {
    if (mobileController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter mobile number',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      return false;
    }

    if (mobileController.text.trim().length != 10) {
      Get.snackbar(
        'Error',
        'Please enter valid 10 digit mobile number',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      return false;
    }

    if (serviceAreaController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter service area',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      return false;
    }

    if (villageController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter village',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      return false;
    }

    if (postOfficeController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter post office',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      return false;
    }

    if (policeStationController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter police station',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      return false;
    }

    if (districtController.text.trim().isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter district',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      return false;
    }

    return true;
  }

  Future<void> confirmOrder() async {
    if (!validateInputs()) return;

    try {
      isLoading.value = true;

      // Prepare order data
      final orderData = {
        'agentName': agentName.value,
        'agentMobile': agentMobile.value,
        'customerMobile': mobileController.text.trim(),
        'serviceArea': serviceAreaController.text.trim(),
        'village': villageController.text.trim(),
        'postOffice': postOfficeController.text.trim(),
        'policeStation': policeStationController.text.trim(),
        'district': districtController.text.trim(),
        'timestamp': DateTime.now().toIso8601String(),
      };

      // TODO: Send order data to API
      // Example:
      // final response = await ApiService.createOrder(orderData);

      // Simulate API call
      await Future.delayed(Duration(seconds: 1));

      print('Order Data: $orderData');

      isLoading.value = false;

      // Show success message
      Get.snackbar(
        'Success',
        'Order confirmed successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
        colorText: Colors.green.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
        icon: Icon(Icons.check_circle, color: Colors.green.shade900),
      );

      // Clear form after successful submission
      clearForm();

      // Navigate to next screen or back after delay
      Future.delayed(Duration(seconds: 2), () {
        // Get.back();
        // or
        // Get.offNamed('/order-confirmation', arguments: orderData);
      });

    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Failed to confirm order. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(16),
        borderRadius: 8,
        duration: Duration(seconds: 2),
      );
      print('Error confirming order: $e');
    }
  }

  void editAgentDetails() {
    // Navigate to edit agent screen
    // Get.toNamed('/edit-agent');
    Get.snackbar(
      'Info',
      'Edit agent details',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue.shade100,
      colorText: Colors.blue.shade900,
      margin: EdgeInsets.all(16),
      borderRadius: 8,
      duration: Duration(seconds: 2),
    );
  }

  void clearForm() {
    mobileController.clear();
    serviceAreaController.clear();
    villageController.clear();
    postOfficeController.clear();
    policeStationController.clear();
    districtController.clear();
  }

  @override
  void onClose() {
    // Dispose controllers
    mobileController.dispose();
    serviceAreaController.dispose();
    villageController.dispose();
    postOfficeController.dispose();
    policeStationController.dispose();
    districtController.dispose();
    super.onClose();
  }
}