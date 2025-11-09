import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class Product {
  final int id;
  final String productName;
  final String description;
  final String category;
  final String productType;
  final String measuringUnit;
  final double measurement;
  final double wholesalePrice;
  final double mrpPrice;
  final int stockQuantity;
  final String status;
  final List<String> mediaLinks;

  Product({
    required this.id,
    required this.productName,
    required this.description,
    required this.category,
    required this.productType,
    required this.measuringUnit,
    required this.measurement,
    required this.wholesalePrice,
    required this.mrpPrice,
    required this.stockQuantity,
    required this.status,
    required this.mediaLinks,
  });
}

class GasProductController extends GetxController {
  var searchQuery = ''.obs;
  var selectedFilter = 'All'.obs;
  var selectedCategory = 'All'.obs;

  var products = <Product>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  var selectedProductId = 0.obs;
  var selectedProductName = ''.obs;

  // Removed filters list as requested
  // List<String> categories = ['All', 'LPG', 'Water', 'Grocery'];
  List<String> categories = [ 'LPG', ];
  @override
  void onInit() {
    super.onInit();
    fetchProductList();
  }

  /// Fetch product list from API
  Future<void> fetchProductList() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await ApiService.getAllProductListCustomer();
      isLoading.value = false;

      // Log the full API response
      debugPrint("🟩 Full API Response: $result");

      if (result['status'] == 1 && result['data'] != null) {
        final Map<String, dynamic> data = result['data'];
        List<Product> allProducts = [];

        // Process LPG products
        if (data['lpg_products'] != null) {
          final List lpgProducts = data['lpg_products'];
          allProducts.addAll(lpgProducts.map((item) => _parseProduct(item)).toList());
        }

        // Process Water products
        if (data['water_products'] != null) {
          final List waterProducts = data['water_products'];
          allProducts.addAll(waterProducts.map((item) => _parseProduct(item)).toList());
        }

        // Process Grocery products
        if (data['grocery_products'] != null) {
          final List groceryProducts = data['grocery_products'];
          allProducts.addAll(groceryProducts.map((item) => _parseProduct(item)).toList());
        }

        products.value = allProducts;
        debugPrint("✅ Products Loaded: ${products.length}");
      } else {
        errorMessage.value = result['message'] ?? 'Failed to load products';
        debugPrint("⚠️ Failed: ${result['message']}");
      }
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Error fetching products: ${e.toString()}';
      debugPrint("❌ Error fetching products: $e");
    }
  }

  Product _parseProduct(Map<String, dynamic> item) {
    // Extract media links
    List<String> mediaLinks = [];
    if (item['medias'] != null) {
      for (var media in item['medias']) {
        if (media['media_link'] != null) {
          // Fix: Unescape the URL string
          String mediaLink = media['media_link'];
          // Replace escaped characters with normal ones
          mediaLink = mediaLink.replaceAll(r'\/', '/');
          debugPrint("Fixed media URL: $mediaLink");
          mediaLinks.add(mediaLink);
        }
      }
    }

    return Product(
      id: item['product_id'],
      productName: item['product_name'] ?? 'No Name',
      description: item['description'] ?? 'No Description',
      category: item['category'] ?? 'Other',
      productType: item['product_type'] ?? 'Other',
      measuringUnit: item['measuring_unit'] ?? 'unit',
      measurement: (item['measurement'] ?? 0).toDouble(),
      wholesalePrice: (item['wholesale_price'] ?? 0).toDouble(),
      mrpPrice: (item['mrp_price'] ?? 0).toDouble(),
      stockQuantity: item['stock_quantity'] ?? 0,
      status: item['status'] ?? 'Unknown',
      mediaLinks: mediaLinks,
    );
  }

  /// Filter & search functionality
  // List<Product> get filteredProducts {
  //   return products.where((product) {
  //     final matchesSearch = product.productName
  //         .toLowerCase()
  //         .contains(searchQuery.value.toLowerCase()) ||
  //         product.description
  //             .toLowerCase()
  //             .contains(searchQuery.value.toLowerCase());
  //
  //     final matchesFilter = selectedFilter.value == 'All' ||
  //         product.productType.toLowerCase() == selectedFilter.value.toLowerCase();
  //
  //     final matchesCategory = selectedCategory.value == 'All' ||
  //         // product.category.toLowerCase() == selectedCategory.value.toLowerCase();
  //         product.productType.toLowerCase() == selectedCategory.value.toLowerCase();
  //
  //
  //     return matchesSearch && matchesFilter && matchesCategory;
  //   }).toList();
  // }

  /// ✅ Fixed filter logic here
  List<Product> get filteredProducts {
    return products.where((product) {
      final matchesSearch = product.productName
          .toLowerCase()
          .contains(searchQuery.value.toLowerCase()) ||
          product.description
              .toLowerCase()
              .contains(searchQuery.value.toLowerCase());

      // ✅ Filter by productType instead of category
      final matchesCategory = selectedCategory.value == 'All' ||
          product.productType.toLowerCase() ==
              selectedCategory.value.toLowerCase();

      return matchesSearch && matchesCategory;
    }).toList();
  }

  /// Retry fetching products
  void retryFetch() {
    fetchProductList();
  }
}