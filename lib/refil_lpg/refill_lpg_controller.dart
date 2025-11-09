import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class RefillLpgController extends GetxController {
  // Search query
  var searchQuery = ''.obs;

  // Selected filter
  var selectedFilter = 'All'.obs;

  // Filter options
  List<String> filters = ['All', '14KG', '19KG', 'Commercial', 'Domestic'];

  // Loading state
  var isLoading = true.obs;

  // Gas connection details
  var gasConnectionDetails = {}.obs;

  // Error message
  var errorMessage = ''.obs;

  // LPG cylinders data
  var cylinders = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchGasConnectionDetails();
  }

  // Fetch gas connection details from API
  Future<void> fetchGasConnectionDetails() async {
    isLoading(true);
    errorMessage('');
    try {
      final response = await ApiService.getLpgRefillCustomer();

      debugPrint("🔵 API Response: $response");

      if (response['status'] == 1 && response['data'] != null) {
        gasConnectionDetails.value = response['data'];

        // Update cylinders list based on API response
        if (gasConnectionDetails['gas_connection_id'] != null) {
          // Customer has existing gas connection
          cylinders.value = [
            {
              'id': gasConnectionDetails['gas_connection_id'].toString(),
              'name': gasConnectionDetails['name'] ?? 'Domestic LPG Cylinder',
              'description': gasConnectionDetails['description'] ?? 'Standard household LPG cylinder for cooking purposes.',
              'image': 'assets/images/lpg_cylinder.png',
              'type': gasConnectionDetails['cylinder_weight'] ?? '14.2 KG',
              'price': gasConnectionDetails['price'] ?? 1200.00,
              'company': gasConnectionDetails['lpg_company_name'] ?? '',
              'status': gasConnectionDetails['status'] ?? 'Active',
            }
          ];
        } else if (gasConnectionDetails['gas_connection_request_id'] != null) {
          // Customer has applied for new gas connection
          cylinders.value = [
            {
              'id': gasConnectionDetails['gas_connection_id'].toString(),
              'name': gasConnectionDetails['name'] ?? 'Domestic LPG Cylinder',
              'description': gasConnectionDetails['description'] ?? 'Standard household LPG cylinder for cooking purposes.',
              'image': 'assets/images/lpg_cylinder.png',
              'type': gasConnectionDetails['gas_type'] ?? 'LPG',
              'price': 0.0, // Price not available for new connections
              'status': 'Pending',
            }
          ];
        }
      } else {
        // Handle case when no gas connections are found
        errorMessage.value = response['message'] ?? 'No gas connections found';
        cylinders.value = [];
      }
    } catch (e) {
      debugPrint("❌ Error fetching gas connection details: $e");
      errorMessage.value = 'Failed to fetch gas connection details: ${e.toString()}';
      cylinders.value = [];
    } finally {
      isLoading(false);
    }
  }

  // Get filtered cylinders based on search and filter
  List get filteredCylinders {
    if (searchQuery.value.isEmpty && selectedFilter.value == 'All') {
      return cylinders;
    } else {
      return cylinders.where((cylinder) {
        final name = cylinder['name']?.toString() ?? '';
        final description = cylinder['description']?.toString() ?? '';
        final type = cylinder['type']?.toString() ?? '';

        final matchesSearch = name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
            description.toLowerCase().contains(searchQuery.value.toLowerCase());
        final matchesFilter = selectedFilter.value == 'All' ||
            type == selectedFilter.value;
        return matchesSearch && matchesFilter;
      }).toList();
    }
  }

  // Method to handle refill button click
  void onRefillNowClicked(String cylinderId) {
    // Navigate to refill order screen or show bottom sheet
    Get.snackbar(
      'Refill Request',
      'Refill requested for cylinder: $cylinderId',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
    // Add navigation logic here
  }

  // Method to retry fetching gas connection details
  void retryFetch() {
    fetchGasConnectionDetails();
  }
}