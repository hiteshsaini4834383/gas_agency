import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class RefillWaterController extends GetxController {
  // Search query
  var searchQuery = ''.obs;

  // Selected filter
  var selectedFilter = 'All'.obs;

  // Filter options
  List<String> filters = ['All', '20L', '10L', '5L'];

  // Loading state
  var isLoading = true.obs;

  // Error message
  var errorMessage = ''.obs;

  // Water refill data
  var waterRefills = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchWaterRefillDetails();
  }

  // Fetch water refill details from API
  Future<void> fetchWaterRefillDetails() async {
    isLoading(true);
    errorMessage('');
    try {
      final response = await ApiService.getWaterRefillCustomer();

      debugPrint("🔵 Water API Response: $response");

      if (response['status'] == 1 && response['data'] != null) {
        // Update water refills list based on API response
        List<dynamic> data = response['data'];
        waterRefills.value = data.map((item) {
          // Extract first image if available
          String imageUrl = 'assets/images/water_jar.png'; // Default image
          if (item['images'] != null && item['images'].isNotEmpty) {
            imageUrl = item['images'][0]['image'] ?? imageUrl;
          }

          return {
            'id': item['water_refill_id'].toString(),
            'name': item['name'] ?? 'Water Jar',
            'description': item['description'] ?? 'Fresh purified drinking water',
            'image': imageUrl,
            'type': item['bottle_liters'] ?? '20 L',
            'price': item['price'] ?? 0.0,
            'status': item['status'] ?? 'Active',
            'images': item['images'] ?? [],
          };
        }).toList();
      } else {
        // Handle case when no water refills are found
        errorMessage.value = response['message'] ?? 'No water refills found';
        waterRefills.value = [];
      }
    } catch (e) {
      debugPrint("❌ Error fetching water refill details: $e");
      errorMessage.value = 'Failed to fetch water refill details: ${e.toString()}';
      waterRefills.value = [];
    } finally {
      isLoading(false);
    }
  }

  // Get filtered water refills based on search and filter
  List get filteredWaterRefills {
    if (searchQuery.value.isEmpty && selectedFilter.value == 'All') {
      return waterRefills;
    } else {
      return waterRefills.where((item) {
        final name = item['name']?.toString() ?? '';
        final description = item['description']?.toString() ?? '';
        final type = item['type']?.toString() ?? '';

        final matchesSearch = name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
            description.toLowerCase().contains(searchQuery.value.toLowerCase());
        final matchesFilter = selectedFilter.value == 'All' ||
            type.toString().contains(selectedFilter.value);
        return matchesSearch && matchesFilter;
      }).toList();
    }
  }

  // Method to handle refill button click
  void onRefillNowClicked(String waterRefillId) {
    // Navigate to refill order screen or show bottom sheet
    Get.snackbar(
      'Water Refill Request',
      'Refill requested for water jar: $waterRefillId',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue,
      colorText: Colors.white,
    );
    // Add navigation logic here
  }

  // Method to retry fetching water refill details
  void retryFetch() {
    fetchWaterRefillDetails();
  }
}