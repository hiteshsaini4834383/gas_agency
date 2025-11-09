
import 'package:flutter/material.dart';
import 'package:gas_agency/features/new_connection/new_connection_screen.dart';
import 'package:gas_agency/refil_lpg/refill_lpg_screen.dart';
import 'package:gas_agency/water_bottel_packets/water_bottel_packets_screen.dart';

import '../../core/api_service.dart';
import '../../open_quiz/open_quiz_screen.dart';
import '../../real_time_quiz/real_time_quiz_screen.dart';
import '../../repair/repair_screen.dart';
import '../gas_product/gas_products_screen.dart';
import '../notifications/notifications_screen.dart';
import '../refill_water/refill_water_screen.dart';

class HomeController {
  // Text editing controller for search
  final TextEditingController searchController = TextEditingController();

  // Dynamic data from API
  List<Map<String, dynamic>> homepageItems = [];
  List<Map<String, dynamic>> groceryProducts = [];
  int notificationCount = 0; // ✅ NEW VARIABLE

  // Loading state
  bool isLoading = false;
  String errorMessage = '';

  // // Categorized items
  // List<Map<String, dynamic>> get lpgItems {
  //   return homepageItems.where((item) {
  //     final title = item['title'] as String;
  //     return title == "New Connection" ||
  //         title == "Refill" ||
  //         title == "Repair" ||
  //         title == "GAS Product";
  //   }).toList();
  // }
  List<Map<String, dynamic>> get lpgItems {
    return homepageItems.where((item) {
      final title = item['title']?.toString() ?? '';
      return title == "New Connection" ||
          title == "Refill" ||
          title == "Repair" ||
          title == "GAS Product";
    }).toList();
  }

  // List<Map<String, dynamic>> get waterItems {
  //   return homepageItems.where((item) {
  //     final title = item['title'] as String;
  //     return title == "Refill Water Bottle" || title == "Water Bottle Packets";
  //   }).toList();
  // }
  //
  // List<Map<String, dynamic>> get quizItems {
  //   return homepageItems.where((item) {
  //     final title = item['title'] as String;
  //     return title == "Real Time Quiz" || title == "Open Quiz";
  //   }).toList();
  // }
  List<Map<String, dynamic>> get waterItems {
    return homepageItems.where((item) {
      final title = item['title']?.toString() ?? '';
      return title == "Refill Water Bottle" || title == "Water Bottle Packets";
    }).toList();
  }

  List<Map<String, dynamic>> get quizItems {
    return homepageItems.where((item) {
      final title = item['title']?.toString() ?? '';
      return title == "Real Time Quiz" || title == "Open Quiz";
    }).toList();
  }

  List<Map<String, dynamic>> get bannerItems {
    return homepageItems.where((item) {
      final type = item['type']?.toString() ?? '';
      return type == "banner";
    }).toList();
  }

  // Fetch home page data
  Future<void> fetchHomePageData() async {
    try {
      isLoading = true;
      errorMessage = '';

      final response = await ApiService.getCustomerHomePage();

      if (response['status'] == 1) {
        homepageItems = List<Map<String, dynamic>>.from(
          response['homepage_items'] ?? [],
        );
        groceryProducts = List<Map<String, dynamic>>.from(
          response['grocery_products'] ?? [],
        );
        notificationCount = response['notification_count'] ?? 0; // ✅ GET COUNT HERE
      } else {
        errorMessage = response['message'] ?? 'Failed to fetch data';
      }
    } catch (e) {
      errorMessage = 'Error: $e';
      print('❌ Error fetching home page data: $e');
    } finally {
      isLoading = false;
    }
  }

  // LPG category tap handler
  void onLPGCategoryTap(BuildContext context, String category) {
    print('LPG Category tapped: $category');

    switch (category) {
      case "New Connection":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => NewConnectionScreen()),
        );
        break;
      case "Refill":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RefillLpgScreen()),
        );
        break;
      case "Repair":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RepairScreen()),
        );
        break;
      case "GAS Product":
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => GasProductsScreen()),
        // );
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => GasProductsScreen(showOnlyLpg: true),
        //   ),
        // );
      // ✅ Show only LPG products
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GasProductsScreen(
              productType: 'LPG',
              screenTitle: 'LPG Products',
            ),
          ),
        );
        break;
      default:
        print("No screen assigned for this category.");
    }
  }

  // Water category tap handler
  void onWaterCategoryTap(BuildContext context, String category) {
    print('Water Category tapped: $category');

    switch (category) {
      case "Refill Water Bottle":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RefillWaterScreen()),
        );
        break;
      case "Water Bottle Packets":
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(builder: (context) => WaterBottelPacketsScreen()),
        // );
      case "Water Bottle Packets":
      // ✅ Show only Water products
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GasProductsScreen(
              productType: 'Water',
              screenTitle: 'Water Products',
            ),
          ),
        );
        break;
      default:
        print("No screen assigned for this category.");
    }
  }

  // Quiz category tap handler
  void onQuizCategoryTap(BuildContext context, String category) {
    print('Quiz Category tapped: $category');

    switch (category) {
      case "Real Time Quiz":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RealTimeQuizScreen()),
        );
        break;

      case "Open Quiz":
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const OpenQuizScreen()),
        );
        break;

      default:
        print("No screen assigned for this category.");
    }
  }

  // Product tap handler
  void onProductTap(Map<String, dynamic> product) {
    print('Product tapped: ${product['product_name']}');
    // Add your navigation or business logic here
  }

  // See more tap handler
  // void onSeeMoreTap(BuildContext context, String category) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => GasProductsScreen(showOnlyLpg: true),
  //     ),
  //   );
  // }
  // ✅ See more tap handler - shows Grocery products
  void onSeeMoreTap(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GasProductsScreen(
          productType: 'Grocery',
          screenTitle: 'Grocery Products',
        ),
      ),
    );
  }

  // Search handler
  void onSearchChanged(String query) {
    print('Search query: $query');
    // Implement search logic here
  }

  // Notification tap handler
  void onNotificationTap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => NotificationScreen()),
    );
  }



  // Dispose resources
  void dispose() {
    searchController.dispose();
  }
}