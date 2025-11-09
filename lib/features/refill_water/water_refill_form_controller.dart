import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';
import 'dart:developer' as developer;

class WaterRefillFormController extends GetxController {
  // Form fields
  var waterRefillId = 0.obs;
  var agentId = 0.obs;
  var mobileNumber = ''.obs;
  var companyName = ''.obs;
  var serviceArea = ''.obs;
  var village = ''.obs;
  var postOffice = ''.obs;
  var policeStation = ''.obs;
  var district = ''.obs;

  // Loading state
  var isLoading = false.obs;

  // Snackbar message and type
  var snackbarMessage = ''.obs;
  var isSnackbarSuccess = true.obs;

  // Context for navigation
  BuildContext? context;

  // Initialize form with data
  void initializeForm({
    required int waterRefillId,
    required int agentId,
    String? mobileNumber,
    String? companyName,
    String? serviceArea,
    String? village,
    String? postOffice,
    String? policeStation,
    String? district,
    BuildContext? context,
  }) {
    this.waterRefillId.value = waterRefillId;
    this.agentId.value = agentId;
    this.mobileNumber.value = mobileNumber ?? '';
    this.companyName.value = companyName ?? '';
    this.serviceArea.value = serviceArea ?? '';
    this.village.value = village ?? '';
    this.postOffice.value = postOffice ?? '';
    this.policeStation.value = policeStation ?? '';
    this.district.value = district ?? '';
    this.context = context;
  }

  // Form validation
  bool validateForm() {
    if (mobileNumber.value.isEmpty || mobileNumber.value.length != 10) {
      _showErrorSnackbar('Please enter a valid 10-digit mobile number');
      return false;
    }
    if (companyName.value.isEmpty) {
      _showErrorSnackbar('Please enter company name');
      return false;
    }
    if (serviceArea.value.isEmpty) {
      _showErrorSnackbar('Please enter service area');
      return false;
    }
    if (village.value.isEmpty) {
      _showErrorSnackbar('Please enter village');
      return false;
    }
    if (postOffice.value.isEmpty) {
      _showErrorSnackbar('Please enter post office');
      return false;
    }
    if (policeStation.value.isEmpty) {
      _showErrorSnackbar('Please enter police station');
      return false;
    }
    if (district.value.isEmpty) {
      _showErrorSnackbar('Please enter district');
      return false;
    }
    return true;
  }

  // Submit form
  void submitForm() async {
    if (!validateForm()) return;

    isLoading(true);

    // Prepare request data
    final requestData = {
      'waterRefillId': waterRefillId.value,
      'agentId': agentId.value,
      'mobileNumber': mobileNumber.value,
      'companyName': companyName.value,
      'serviceArea': serviceArea.value,
      'village': village.value,
      'postOffice': postOffice.value,
      'policeStation': policeStation.value,
      'district': district.value,
    };

    // Log request data
    developer.log('REQUEST DATA: $requestData', name: 'WATER_REFILL_REQUEST');

    try {
      final response = await ApiService.waterRefillRequestCustomer(
        waterRefillId: waterRefillId.value,
        agentId: agentId.value,
        mobileNumber: mobileNumber.value,
        companyName: companyName.value,
        serviceArea: serviceArea.value,
        village: village.value,
        postOffice: postOffice.value,
        policeStation: policeStation.value,
        district: district.value,
      );

      // Log response data
      developer.log('RESPONSE DATA: $response', name: 'WATER_REFILL_RESPONSE');

      if (response['status'] == 1) {
        _showSuccessSnackbar(response['message'] ?? 'Water refill request submitted successfully');
        // Use Navigator.pop instead of Get.back
        if (context != null) {
          Navigator.pop(context!);
          // Go back one more time to return to the product list
          Navigator.pop(context!);
        }
      } else {
        _showErrorSnackbar(response['message'] ?? 'Failed to submit water refill request');
      }
    } catch (e) {
      developer.log('API ERROR: $e', name: 'WATER_REFILL_ERROR', error: e);
      _showErrorSnackbar('An error occurred: ${e.toString()}');
    } finally {
      isLoading(false);
    }
  }

  // Helper methods for snackbars
  void _showSuccessSnackbar(String message) {
    snackbarMessage.value = message;
    isSnackbarSuccess.value = true;
  }

  void _showErrorSnackbar(String message) {
    snackbarMessage.value = message;
    isSnackbarSuccess.value = false;
  }
}