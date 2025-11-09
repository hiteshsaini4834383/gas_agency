
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/api_service.dart';
import 'order_model.dart';
// Import your API service and models
// import 'api_service.dart';
// import 'order_model.dart';

class MyOrdersController extends GetxController {
  final pageController = PageController(viewportFraction: 0.75);
  final currentSlideIndex = 0.obs;
  final RxList<Order> topOrders = <Order>[].obs;

  // Loading state
  final isLoading = false.obs;

  // Search query
  var searchQuery = ''.obs;

  // Filter options
  final filters = ['All', 'Pending', 'On Process', 'Delivered'];
  var selectedFilter = 'All'.obs;

  // Category filter
  var selectedCategory = 'LPG'.obs;

  final deliveredCount = 0.obs;
  final paidAmount = 0.obs;
  final duesAmount = 0.obs;

  // Order list from API
  final orders = <Order>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();

    // Auto-slide setup
    ever(currentSlideIndex, (_) {
      Future.delayed(const Duration(seconds: 3), () {
        if (pageController.hasClients && topOrders.isNotEmpty) {
          int next = (currentSlideIndex.value + 1) % topOrders.length;
          pageController.animateToPage(
            next,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeInOut,
          );
          currentSlideIndex.value = next;
        }
      });
    });

    currentSlideIndex.value = 0;
  }

  // 📡 Fetch orders from API
  Future<void> fetchOrders() async {
    try {
      isLoading.value = true;

      // Call API
      final response = await ApiService.getCustomerMyOrders();

      if (response['success']) {
        final List<dynamic> data = response['data'];
        orders.value = data.map((json) => Order.fromJson(json)).toList();

        // Calculate totals
        calculateTotals();

        // Get.snackbar(
        //   'Success',
        //   response['message'],
        //   snackPosition: SnackPosition.BOTTOM,
        //   backgroundColor: Colors.green,
        //   colorText: Colors.white,
        //   duration: const Duration(seconds: 2),
        // );
      } else {
        Get.snackbar(
          'Error',
          response['message'],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch orders: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Calculate totals for delivered orders
  void calculateTotals() {
    final delivered = orders.where((o) => o.status == OrderStatus.delivered).toList();

    deliveredCount.value = delivered.length;

    double totalPaid = 0;
    double totalDues = 0;

    for (var order in delivered) {
      totalPaid += double.tryParse(order.paidAmount ?? '0') ?? 0;
      totalDues += double.tryParse(order.dueAmount ?? '0') ?? 0;
    }

    paidAmount.value = totalPaid.toInt();
    duesAmount.value = totalDues.toInt();
  }

  // Filtered orders based on category, status, and search
  List<Order> get filteredOrders {
    var filtered = orders.where((order) {
      // Category filter (checkout_type)
      final matchesCategory = selectedCategory.value.toUpperCase() == 'OTHER' ||
          order.checkoutType.toUpperCase() == selectedCategory.value.toUpperCase();

      // Status filter
      final matchesStatus = selectedFilter.value == 'All' ||
          (selectedFilter.value == 'On Process' && order.status == OrderStatus.onProcess) ||
          (selectedFilter.value == 'Pending' && order.status == OrderStatus.pending) ||
          (selectedFilter.value == 'Delivered' && order.status == OrderStatus.delivered);

      // Search filter
      final matchesSearch = searchQuery.value.isEmpty ||
          order.productName.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          order.productDescription.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
          order.orderUniqueId.toLowerCase().contains(searchQuery.value.toLowerCase());

      return matchesCategory && matchesStatus && matchesSearch;
    }).toList();

    // Sort by date (newest first)
    filtered.sort((a, b) => b.orderDate.compareTo(a.orderDate));

    return filtered;
  }

  // Get status text
  String getStatusText(OrderStatus status) {
    switch (status) {
      case OrderStatus.onProcess:
        return 'On Process';
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.delivered:
        return 'Delivered';
    }
  }

  // Get status color
  Color getStatusColor(OrderStatus status) {
    switch (status) {
      case OrderStatus.onProcess:
        return const Color(0xFFFF6B45);
      case OrderStatus.pending:
        return const Color(0xFFFFA726);
      case OrderStatus.delivered:
        return const Color(0xFF4CAF50);
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}