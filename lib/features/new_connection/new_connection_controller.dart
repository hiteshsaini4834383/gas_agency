
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/api_service.dart';

class GasCylinder {
  final int id;
  final String name;
  final String description;
  final String? image;
  final double? price;
  final String? gasType;
  final String? cylinderWeight;

  GasCylinder({
    required this.id,
    required this.name,
    required this.description,
    this.image,
    this.price,
    this.gasType,
    this.cylinderWeight,
  });
}

class NewConnectionController extends GetxController {
  var searchQuery = ''.obs;
  var selectedFilter = 'All'.obs;

  var cylinders = <GasCylinder>[].obs;
  var isLoading = false.obs;

  // ✅ Add these two reactive variables
  var selectedGasConnectionId = 0.obs;
  var selectedGasCompany = ''.obs;

  List<String> filters = ['All']; // Default filter

  @override
  void onInit() {
    super.onInit();
    fetchGasConnections();
  }

  /// Fetch gas connections from API
  Future<void> fetchGasConnections() async {
    isLoading.value = true;

    try {
      final result = await ApiService.getGasConnections();
      isLoading.value = false;

      // 🔍 Log the full API response here
      debugPrint("🟩 Full API Response: $result");

      if (result['status'] == 1) {
        final List data = result['data'];
        debugPrint("✅ API returned ${data.length} gas connections");

        cylinders.value = data.map((item) {
          // Pick first image if available
          String? img;
          if (item['images'] != null && item['images'].isNotEmpty) {
            img = item['images'][0]['image'];
          }

          return GasCylinder(
            id: item['gas_connection_id'],
            name: item['name'] ?? 'No Name',
            description: item['description'] ?? 'No Description',
            image: img,
            price: item['price'] != null ? double.tryParse(item['price'].toString()) : null,
            gasType: item['gas_type'],
            cylinderWeight: item['cylinder_weight'],
          );
        }).toList();

        debugPrint("✅ Gas Connections Loaded: ${cylinders.length}");
      } else {
        debugPrint("⚠️ Failed: ${result['message']}");
      }
    } catch (e) {
      isLoading.value = false;
      debugPrint("❌ Error fetching gas connections: $e");
    }
  }

  /// Filter & search functionality
  List<GasCylinder> get filteredCylinders {
    if (searchQuery.value.isEmpty && selectedFilter.value == 'All') {
      return cylinders;
    } else {
      return cylinders.where((cylinder) {
        final matchesSearch = cylinder.name
            .toLowerCase()
            .contains(searchQuery.value.toLowerCase());
        final matchesFilter = selectedFilter.value == 'All' ||
            cylinder.name.contains(selectedFilter.value);
        return matchesSearch && matchesFilter;
      }).toList();
    }
  }
}