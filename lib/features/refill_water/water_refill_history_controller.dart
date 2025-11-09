// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import 'package:http/http.dart' as http;
// // import 'dart:convert';
// //
// // class WaterRefillHistoryController extends GetxController {
// //   // Observables
// //   var isLoading = false.obs;
// //   var errorMessage = ''.obs;
// //   var historyList = <Map<String, dynamic>>[].obs;
// //   var filteredHistory = <Map<String, dynamic>>[].obs;
// //   var selectedFilter = 'all'.obs;
// //
// //   // Base URL - Update this with your actual API endpoint
// //   final String baseUrl = 'https://your-api-url.com/api';
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     fetchHistory();
// //   }
// //
// //   // Fetch water refill history from API
// //   Future<void> fetchHistory() async {
// //     try {
// //       isLoading.value = true;
// //       errorMessage.value = '';
// //
// //       // Replace with your actual API endpoint
// //       final response = await http.get(
// //         Uri.parse('$baseUrl/water-refill-history'),
// //         headers: {
// //           'Content-Type': 'application/json',
// //           // Add authorization header if needed
// //           // 'Authorization': 'Bearer YOUR_TOKEN',
// //         },
// //       );
// //
// //       if (response.statusCode == 200) {
// //         final data = json.decode(response.body);
// //
// //         // Assuming the API returns a list of history items
// //         // Adjust based on your actual API response structure
// //         if (data['success'] == true && data['data'] != null) {
// //           historyList.value = List<Map<String, dynamic>>.from(data['data']);
// //           filteredHistory.value = List<Map<String, dynamic>>.from(data['data']);
// //         } else {
// //           errorMessage.value = data['message'] ?? 'Failed to fetch history';
// //         }
// //       } else if (response.statusCode == 401) {
// //         errorMessage.value = 'Session expired. Please login again.';
// //       } else if (response.statusCode == 404) {
// //         // No history found - not an error
// //         historyList.value = [];
// //         filteredHistory.value = [];
// //       } else {
// //         errorMessage.value = 'Failed to fetch history. Please try again.';
// //       }
// //     } catch (e) {
// //       errorMessage.value = 'Network error. Please check your connection.';
// //       print('Error fetching history: $e');
// //     } finally {
// //       isLoading.value = false;
// //     }
// //   }
// //
// //   // Filter history by status
// //   void filterHistory(String filter) {
// //     selectedFilter.value = filter;
// //
// //     if (filter == 'all') {
// //       filteredHistory.value = List<Map<String, dynamic>>.from(historyList);
// //     } else {
// //       filteredHistory.value = historyList.where((order) {
// //         return order['status']?.toString().toLowerCase() == filter.toLowerCase();
// //       }).toList();
// //     }
// //   }
// //
// //   // Sort history
// //   void sortHistory(String sortType) {
// //     if (sortType == 'recent') {
// //       filteredHistory.sort((a, b) {
// //         final dateA = DateTime.tryParse(a['created_at'] ?? '') ?? DateTime.now();
// //         final dateB = DateTime.tryParse(b['created_at'] ?? '') ?? DateTime.now();
// //         return dateB.compareTo(dateA); // Newest first
// //       });
// //     } else if (sortType == 'oldest') {
// //       filteredHistory.sort((a, b) {
// //         final dateA = DateTime.tryParse(a['created_at'] ?? '') ?? DateTime.now();
// //         final dateB = DateTime.tryParse(b['created_at'] ?? '') ?? DateTime.now();
// //         return dateA.compareTo(dateB); // Oldest first
// //       });
// //     }
// //     filteredHistory.refresh();
// //   }
// //
// //   // Cancel an order
// //   Future<void> cancelOrder(int orderId) async {
// //     try {
// //       Get.dialog(
// //         Center(child: CircularProgressIndicator()),
// //         barrierDismissible: false,
// //       );
// //
// //       final response = await http.post(
// //         Uri.parse('$baseUrl/water-refill-cancel/$orderId'),
// //         headers: {
// //           'Content-Type': 'application/json',
// //           // Add authorization header if needed
// //           // 'Authorization': 'Bearer YOUR_TOKEN',
// //         },
// //       );
// //
// //       Get.back(); // Close loading dialog
// //
// //       if (response.statusCode == 200) {
// //         final data = json.decode(response.body);
// //
// //         if (data['success'] == true) {
// //           Get.snackbar(
// //             'Success',
// //             'Order cancelled successfully',
// //             snackPosition: SnackPosition.BOTTOM,
// //             backgroundColor: Colors.green,
// //             colorText: Colors.white,
// //           );
// //
// //           // Refresh the history
// //           await fetchHistory();
// //         } else {
// //           Get.snackbar(
// //             'Error',
// //             data['message'] ?? 'Failed to cancel order',
// //             snackPosition: SnackPosition.BOTTOM,
// //             backgroundColor: Colors.red,
// //             colorText: Colors.white,
// //           );
// //         }
// //       } else {
// //         Get.snackbar(
// //           'Error',
// //           'Failed to cancel order. Please try again.',
// //           snackPosition: SnackPosition.BOTTOM,
// //           backgroundColor: Colors.red,
// //           colorText: Colors.white,
// //         );
// //       }
// //     } catch (e) {
// //       Get.back(); // Close loading dialog
// //       Get.snackbar(
// //         'Error',
// //         'Network error. Please check your connection.',
// //         snackPosition: SnackPosition.BOTTOM,
// //         backgroundColor: Colors.red,
// //         colorText: Colors.white,
// //       );
// //       print('Error cancelling order: $e');
// //     }
// //   }
// //
// //   // Get order status color
// //   Color getStatusColor(String status) {
// //     switch (status.toLowerCase()) {
// //       case 'completed':
// //         return Colors.green;
// //       case 'pending':
// //         return Colors.orange;
// //       case 'cancelled':
// //         return Colors.red;
// //       case 'processing':
// //         return Colors.blue;
// //       default:
// //         return Colors.grey;
// //     }
// //   }
// //
// //   // Get statistics
// //   Map<String, int> getStatistics() {
// //     int total = historyList.length;
// //     int completed = historyList.where((order) =>
// //     order['status']?.toString().toLowerCase() == 'completed'
// //     ).length;
// //     int pending = historyList.where((order) =>
// //     order['status']?.toString().toLowerCase() == 'pending'
// //     ).length;
// //     int cancelled = historyList.where((order) =>
// //     order['status']?.toString().toLowerCase() == 'cancelled'
// //     ).length;
// //
// //     return {
// //       'total': total,
// //       'completed': completed,
// //       'pending': pending,
// //       'cancelled': cancelled,
// //     };
// //   }
// //
// //   @override
// //   void onClose() {
// //     // Clean up resources if needed
// //     super.onClose();
// //   }
// // }
// //
// // // Mock data for testing (remove this when connecting to real API)
// // extension MockData on WaterRefillHistoryController {
// //   void loadMockData() {
// //     historyList.value = [
// //       {
// //         'id': '12345',
// //         'product_name': '20L Water Jar',
// //         'status': 'Completed',
// //         'mobile_number': '9876543210',
// //         'company_name': 'AquaPure',
// //         'service_area': 'Sector 5',
// //         'village': 'Rampur',
// //         'district': 'Moradabad',
// //         'post_office': 'Civil Lines',
// //         'police_station': 'Kotwali',
// //         'price': 50.0,
// //         'created_at': '2025-01-15T10:30:00Z',
// //       },
// //       {
// //         'id': '12344',
// //         'product_name': '25L Water Jar',
// //         'status': 'Pending',
// //         'mobile_number': '9876543210',
// //         'company_name': 'Crystal Water',
// //         'service_area': 'Sector 3',
// //         'village': 'Majhola',
// //         'district': 'Moradabad',
// //         'post_office': 'Majhola',
// //         'police_station': 'Majhola',
// //         'price': 60.0,
// //         'created_at': '2025-01-10T14:20:00Z',
// //       },
// //       {
// //         'id': '12343',
// //         'product_name': '20L Water Jar',
// //         'status': 'Cancelled',
// //         'mobile_number': '9876543210',
// //         'company_name': 'Pure Drop',
// //         'service_area': 'Sector 7',
// //         'village': 'Dilari',
// //         'district': 'Moradabad',
// //         'post_office': 'Dilari',
// //         'police_station': 'Katghar',
// //         'price': 50.0,
// //         'created_at': '2025-01-05T09:15:00Z',
// //       },
// //     ];
// //
// //     filteredHistory.value = List<Map<String, dynamic>>.from(historyList);
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class WaterRefillHistoryController extends GetxController {
//   // Observables
//   var isLoading = false.obs;
//   var errorMessage = ''.obs;
//   var historyList = <Map<String, dynamic>>[].obs;
//   var filteredHistory = <Map<String, dynamic>>[].obs;
//   var selectedFilter = 'all'.obs;
//
//   // Base URL - Update this with your actual API endpoint
//   final String baseUrl = 'https://your-api-url.com/api';
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Load mock data for testing - Remove this line when API is ready
//     loadMockData();
//     // Uncomment below when API is ready
//     // fetchHistory();
//   }
//
//   // Fetch water refill history from API
//   Future<void> fetchHistory() async {
//     try {
//       isLoading.value = true;
//       errorMessage.value = '';
//
//       // Replace with your actual API endpoint
//       final response = await http.get(
//         Uri.parse('$baseUrl/water-refill-history'),
//         headers: {
//           'Content-Type': 'application/json',
//           // Add authorization header if needed
//           // 'Authorization': 'Bearer YOUR_TOKEN',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//
//         // Assuming the API returns a list of history items
//         // Adjust based on your actual API response structure
//         if (data['success'] == true && data['data'] != null) {
//           historyList.value = List<Map<String, dynamic>>.from(data['data']);
//           filteredHistory.value = List<Map<String, dynamic>>.from(data['data']);
//         } else {
//           errorMessage.value = data['message'] ?? 'Failed to fetch history';
//         }
//       } else if (response.statusCode == 401) {
//         errorMessage.value = 'Session expired. Please login again.';
//       } else if (response.statusCode == 404) {
//         // No history found - not an error
//         historyList.value = [];
//         filteredHistory.value = [];
//       } else {
//         errorMessage.value = 'Failed to fetch history. Please try again.';
//       }
//     } catch (e) {
//       errorMessage.value = 'Network error. Please check your connection.';
//       print('Error fetching history: $e');
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   // Filter history by status
//   void filterHistory(String filter) {
//     selectedFilter.value = filter;
//
//     if (filter == 'all') {
//       filteredHistory.value = List<Map<String, dynamic>>.from(historyList);
//     } else {
//       filteredHistory.value = historyList.where((order) {
//         return order['status']?.toString().toLowerCase() == filter.toLowerCase();
//       }).toList();
//     }
//   }
//
//   // Sort history
//   void sortHistory(String sortType) {
//     if (sortType == 'recent') {
//       filteredHistory.sort((a, b) {
//         final dateA = DateTime.tryParse(a['created_at'] ?? '') ?? DateTime.now();
//         final dateB = DateTime.tryParse(b['created_at'] ?? '') ?? DateTime.now();
//         return dateB.compareTo(dateA); // Newest first
//       });
//     } else if (sortType == 'oldest') {
//       filteredHistory.sort((a, b) {
//         final dateA = DateTime.tryParse(a['created_at'] ?? '') ?? DateTime.now();
//         final dateB = DateTime.tryParse(b['created_at'] ?? '') ?? DateTime.now();
//         return dateA.compareTo(dateB); // Oldest first
//       });
//     }
//     filteredHistory.refresh();
//   }
//
//   // Cancel an order
//   Future<void> cancelOrder(int orderId) async {
//     try {
//       Get.dialog(
//         Center(child: CircularProgressIndicator()),
//         barrierDismissible: false,
//       );
//
//       final response = await http.post(
//         Uri.parse('$baseUrl/water-refill-cancel/$orderId'),
//         headers: {
//           'Content-Type': 'application/json',
//           // Add authorization header if needed
//           // 'Authorization': 'Bearer YOUR_TOKEN',
//         },
//       );
//
//       Get.back(); // Close loading dialog
//
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//
//         if (data['success'] == true) {
//           Get.snackbar(
//             'Success',
//             'Order cancelled successfully',
//             snackPosition: SnackPosition.BOTTOM,
//             backgroundColor: Colors.green,
//             colorText: Colors.white,
//           );
//
//           // Refresh the history
//           await fetchHistory();
//         } else {
//           Get.snackbar(
//             'Error',
//             data['message'] ?? 'Failed to cancel order',
//             snackPosition: SnackPosition.BOTTOM,
//             backgroundColor: Colors.red,
//             colorText: Colors.white,
//           );
//         }
//       } else {
//         Get.snackbar(
//           'Error',
//           'Failed to cancel order. Please try again.',
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.back(); // Close loading dialog
//       Get.snackbar(
//         'Error',
//         'Network error. Please check your connection.',
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//       print('Error cancelling order: $e');
//     }
//   }
//
//   // Get order status color
//   Color getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'completed':
//         return Colors.green;
//       case 'pending':
//         return Colors.orange;
//       case 'cancelled':
//         return Colors.red;
//       case 'processing':
//         return Colors.blue;
//       default:
//         return Colors.grey;
//     }
//   }
//
//   // Get statistics
//   Map<String, int> getStatistics() {
//     int total = historyList.length;
//     int completed = historyList.where((order) =>
//     order['status']?.toString().toLowerCase() == 'completed'
//     ).length;
//     int pending = historyList.where((order) =>
//     order['status']?.toString().toLowerCase() == 'pending'
//     ).length;
//     int cancelled = historyList.where((order) =>
//     order['status']?.toString().toLowerCase() == 'cancelled'
//     ).length;
//
//     return {
//       'total': total,
//       'completed': completed,
//       'pending': pending,
//       'cancelled': cancelled,
//     };
//   }
//
//   @override
//   void onClose() {
//     // Clean up resources if needed
//     super.onClose();
//   }
// }
//
// // Mock data for testing (remove this when connecting to real API)
// extension MockData on WaterRefillHistoryController {
//   void loadMockData() {
//     historyList.value = [
//       {
//         'id': '12345',
//         'product_name': '20L Water Jar',
//         'status': 'Completed',
//         'mobile_number': '9876543210',
//         'company_name': 'AquaPure',
//         'service_area': 'Sector 5',
//         'village': 'Rampur',
//         'district': 'Moradabad',
//         'post_office': 'Civil Lines',
//         'police_station': 'Kotwali',
//         'price': 50.0,
//         'created_at': '2025-01-15T10:30:00Z',
//       },
//       {
//         'id': '12344',
//         'product_name': '25L Water Jar',
//         'status': 'Pending',
//         'mobile_number': '9876543210',
//         'company_name': 'Crystal Water',
//         'service_area': 'Sector 3',
//         'village': 'Majhola',
//         'district': 'Moradabad',
//         'post_office': 'Majhola',
//         'police_station': 'Majhola',
//         'price': 60.0,
//         'created_at': '2025-01-10T14:20:00Z',
//       },
//       {
//         'id': '12343',
//         'product_name': '20L Water Jar',
//         'status': 'Cancelled',
//         'mobile_number': '9876543210',
//         'company_name': 'Pure Drop',
//         'service_area': 'Sector 7',
//         'village': 'Dilari',
//         'district': 'Moradabad',
//         'post_office': 'Dilari',
//         'police_station': 'Katghar',
//         'price': 50.0,
//         'created_at': '2025-01-05T09:15:00Z',
//       },
//     ];
//
//     filteredHistory.value = List<Map<String, dynamic>>.from(historyList);
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class WaterRefillHistoryController extends GetxController {
  // Observables
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  var historyList = <Map<String, dynamic>>[].obs;
  var filteredHistory = <Map<String, dynamic>>[].obs;
  var selectedFilter = 'all'.obs;

  // Base URL - Update this with your actual API endpoint
  final String baseUrl = 'https://your-api-url.com/api';

  @override
  void onInit() {
    super.onInit();
    // Load mock data for testing - Remove this line when API is ready
    loadMockData();
    // Uncomment below when API is ready
    // fetchHistory();
  }

  // Fetch water refill history from API
  Future<void> fetchHistory() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Replace with your actual API endpoint
      final response = await http.get(
        Uri.parse('$baseUrl/water-refill-history'),
        headers: {
          'Content-Type': 'application/json',
          // Add authorization header if needed
          // 'Authorization': 'Bearer YOUR_TOKEN',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Assuming the API returns a list of history items
        // Adjust based on your actual API response structure
        if (data['success'] == true && data['data'] != null) {
          historyList.value = List<Map<String, dynamic>>.from(data['data']);
          filteredHistory.value = List<Map<String, dynamic>>.from(data['data']);
        } else {
          errorMessage.value = data['message'] ?? 'Failed to fetch history';
        }
      } else if (response.statusCode == 401) {
        errorMessage.value = 'Session expired. Please login again.';
      } else if (response.statusCode == 404) {
        // No history found - not an error
        historyList.value = [];
        filteredHistory.value = [];
      } else {
        errorMessage.value = 'Failed to fetch history. Please try again.';
      }
    } catch (e) {
      errorMessage.value = 'Network error. Please check your connection.';
      print('Error fetching history: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // Filter history by status
  void filterHistory(String filter) {
    selectedFilter.value = filter;

    if (filter == 'all') {
      filteredHistory.value = List<Map<String, dynamic>>.from(historyList);
    } else {
      filteredHistory.value = historyList.where((order) {
        return order['status']?.toString().toLowerCase() == filter.toLowerCase();
      }).toList();
    }
  }

  // Sort history
  void sortHistory(String sortType) {
    if (sortType == 'recent') {
      filteredHistory.sort((a, b) {
        final dateA = DateTime.tryParse(a['created_at'] ?? '') ?? DateTime.now();
        final dateB = DateTime.tryParse(b['created_at'] ?? '') ?? DateTime.now();
        return dateB.compareTo(dateA); // Newest first
      });
    } else if (sortType == 'oldest') {
      filteredHistory.sort((a, b) {
        final dateA = DateTime.tryParse(a['created_at'] ?? '') ?? DateTime.now();
        final dateB = DateTime.tryParse(b['created_at'] ?? '') ?? DateTime.now();
        return dateA.compareTo(dateB); // Oldest first
      });
    }
    filteredHistory.refresh();
  }

  // Cancel an order
  Future<void> cancelOrder(int orderId) async {
    try {
      Get.dialog(
        Center(child: CircularProgressIndicator()),
        barrierDismissible: false,
      );

      final response = await http.post(
        Uri.parse('$baseUrl/water-refill-cancel/$orderId'),
        headers: {
          'Content-Type': 'application/json',
          // Add authorization header if needed
          // 'Authorization': 'Bearer YOUR_TOKEN',
        },
      );

      Get.back(); // Close loading dialog

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['success'] == true) {
          Get.snackbar(
            'Success',
            'Order cancelled successfully',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );

          // Refresh the history
          await fetchHistory();
        } else {
          Get.snackbar(
            'Error',
            data['message'] ?? 'Failed to cancel order',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } else {
        Get.snackbar(
          'Error',
          'Failed to cancel order. Please try again.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.back(); // Close loading dialog
      Get.snackbar(
        'Error',
        'Network error. Please check your connection.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print('Error cancelling order: $e');
    }
  }

  // Get order status color
  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      case 'processing':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  // Get statistics
  Map<String, dynamic> getStatistics() {
    int total = historyList.length;
    int completed = historyList.where((order) =>
    order['status']?.toString().toLowerCase() == 'completed'
    ).length;
    int pending = historyList.where((order) =>
    order['status']?.toString().toLowerCase() == 'pending'
    ).length;
    int cancelled = historyList.where((order) =>
    order['status']?.toString().toLowerCase() == 'cancelled'
    ).length;

    // Calculate total amounts
    double totalRevenue = 0;
    double totalPaid = 0;
    double totalDue = 0;
    int totalBottlesDue = 0;

    for (var order in historyList) {
      double orderTotal = (order['price'] ?? 0).toDouble();
      double orderPaid = (order['paid_amount'] ?? 0).toDouble();
      totalRevenue += orderTotal;
      totalPaid += orderPaid;
      totalDue += (orderTotal - orderPaid);

      int quantityOrdered = order['quantity'] ?? 0;
      int emptyBottlesSubmitted = order['empty_bottles_submitted'] ?? 0;
      totalBottlesDue += (quantityOrdered - emptyBottlesSubmitted);
    }

    return {
      'total': total,
      'completed': completed,
      'pending': pending,
      'cancelled': cancelled,
      'totalRevenue': totalRevenue,
      'totalPaid': totalPaid,
      'totalDue': totalDue,
      'totalBottlesDue': totalBottlesDue,
    };
  }

  @override
  void onClose() {
    // Clean up resources if needed
    super.onClose();
  }
}

// Mock data for testing (remove this when connecting to real API)
extension MockData on WaterRefillHistoryController {
  void loadMockData() {
    historyList.value = [
      {
        'id': '12345',
        'product_name': '20L Water Jar',
        'status': 'Completed',
        'mobile_number': '9876543210',
        'company_name': 'AquaPure',
        'service_area': 'Sector 5',
        'village': 'Rampur',
        'district': 'Moradabad',
        'post_office': 'Civil Lines',
        'police_station': 'Kotwali',
        'price': 100.0,
        'paid_amount': 100.0,
        'quantity': 5,
        'empty_bottles_submitted': 5,
        'created_at': '2025-01-15T10:30:00Z',
      },
      {
        'id': '12344',
        'product_name': '25L Water Jar',
        'status': 'Pending',
        'mobile_number': '9876543210',
        'company_name': 'Crystal Water',
        'service_area': 'Sector 3',
        'village': 'Majhola',
        'district': 'Moradabad',
        'post_office': 'Majhola',
        'police_station': 'Majhola',
        'price': 150.0,
        'paid_amount': 100.0, // 50 rupees due
        'quantity': 5,
        'empty_bottles_submitted': 4, // 1 bottle due
        'created_at': '2025-01-10T14:20:00Z',
      },
      {
        'id': '12343',
        'product_name': '20L Water Jar',
        'status': 'Completed',
        'mobile_number': '9876543210',
        'company_name': 'Pure Drop',
        'service_area': 'Sector 7',
        'village': 'Dilari',
        'district': 'Moradabad',
        'post_office': 'Dilari',
        'police_station': 'Katghar',
        'price': 200.0,
        'paid_amount': 150.0, // 50 rupees due
        'quantity': 10,
        'empty_bottles_submitted': 8, // 2 bottles due
        'created_at': '2025-01-05T09:15:00Z',
      },
      {
        'id': '12342',
        'product_name': '20L Water Jar',
        'status': 'Processing',
        'mobile_number': '9876543210',
        'company_name': 'Fresh Water Co.',
        'service_area': 'Sector 2',
        'village': 'Pakbara',
        'district': 'Moradabad',
        'post_office': 'Pakbara',
        'police_station': 'Pakbara',
        'price': 80.0,
        'paid_amount': 0.0, // Full amount due
        'quantity': 4,
        'empty_bottles_submitted': 0, // All bottles due
        'created_at': '2025-01-20T16:45:00Z',
      },
      {
        'id': '12341',
        'product_name': '25L Water Jar',
        'status': 'Cancelled',
        'mobile_number': '9876543210',
        'company_name': 'Blue Water',
        'service_area': 'Sector 1',
        'village': 'Lakri',
        'district': 'Moradabad',
        'post_office': 'Lakri',
        'police_station': 'Lakri',
        'price': 120.0,
        'paid_amount': 60.0,
        'quantity': 6,
        'empty_bottles_submitted': 3,
        'created_at': '2024-12-28T11:00:00Z',
      },
    ];

    filteredHistory.value = List<Map<String, dynamic>>.from(historyList);
  }
}

/*
API INTEGRATION NOTES:
====================

When integrating with your actual API, your backend should return data in this format:

Response Format:
{
  "success": true,
  "message": "History fetched successfully",
  "data": [
    {
      "id": "12345",
      "product_name": "20L Water Jar",
      "status": "Completed",
      "mobile_number": "9876543210",
      "company_name": "AquaPure",
      "service_area": "Sector 5",
      "village": "Rampur",
      "district": "Moradabad",
      "post_office": "Civil Lines",
      "police_station": "Kotwali",
      "price": 100.0,                        // Total amount
      "paid_amount": 50.0,                   // Amount paid
      "quantity": 5,                         // Number of bottles ordered
      "empty_bottles_submitted": 4,          // Number of empty bottles returned
      "created_at": "2025-01-15T10:30:00Z"
    }
  ]
}

Key Fields to Include:
- price: Total amount for the order
- paid_amount: Amount already paid by customer
- quantity: Number of bottles ordered
- empty_bottles_submitted: Number of empty bottles customer has returned

Calculations (done automatically in the UI):
- due_amount = price - paid_amount
- bottles_due = quantity - empty_bottles_submitted
*/