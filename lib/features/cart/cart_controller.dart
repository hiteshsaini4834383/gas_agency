// //
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../core/api_service.dart';
//
// class CartController extends GetxController {
//   var lpgItems = <Map<String, dynamic>>[].obs;
//   var waterItems = <Map<String, dynamic>>[].obs;
//   var groceryItems = <Map<String, dynamic>>[].obs;
//
//   // 👇 Store agent details for each category
//   var lpgAgent = Rxn<Map<String, dynamic>>();
//   var waterAgent = Rxn<Map<String, dynamic>>();
//   var groceryAgent = Rxn<Map<String, dynamic>>();
//
//   var selectedCategory = "LPG Product".obs;
//   var isLoading = false.obs;
//   var errorMessage = ''.obs;
//
//   List<Map<String, dynamic>> get currentCategoryItems {
//     switch (selectedCategory.value) {
//       case "LPG Product":
//         return lpgItems;
//       case "Water":
//         return waterItems;
//       case "Grocery":
//         return groceryItems;
//       default:
//         return [];
//     }
//   }
//
//   // ✅ Return agent details based on current category
//   Map<String, dynamic>? get currentAgent {
//     switch (selectedCategory.value) {
//       case "LPG Product":
//         return lpgAgent.value;
//       case "Water":
//         return waterAgent.value;
//       case "Grocery":
//         return groceryAgent.value;
//       default:
//         return null;
//     }
//   }
//
//   double get totalAmount {
//     double total = 0;
//     for (var item in currentCategoryItems) {
//       final price = item['product']?['mrp_price']?.toDouble() ?? 0.0;
//       final quantity = item['quantity']?.toInt() ?? 0;
//       total += price * quantity;
//     }
//     return total;
//   }
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchCartItems();
//   }
//
//   Future<void> fetchCartItems() async {
//     try {
//       isLoading(true);
//       errorMessage('');
//
//       final response = await ApiService.viewCart();
//
//       if (response['status'] == 1) {
//         // Extract each section safely
//         final lpgSection = response['lpg'] ?? {};
//         final waterSection = response['water'] ?? {};
//         final grocerySection = response['grocery'] ?? {};
//
//         // ✅ Extract "items"
//         final List<dynamic> lpgData = lpgSection['items'] ?? [];
//         final List<dynamic> waterData = waterSection['items'] ?? [];
//         final List<dynamic> groceryData = grocerySection['items'] ?? [];
//
//         // ✅ Extract "agent_details"
//         lpgAgent.value = lpgSection['agent_details'];
//         waterAgent.value = waterSection['agent_details'];
//         groceryAgent.value = grocerySection['agent_details'];
//
//         // Assign items
//         lpgItems.assignAll(lpgData.map<Map<String, dynamic>>((e) => e).toList());
//         waterItems.assignAll(waterData.map<Map<String, dynamic>>((e) => e).toList());
//         groceryItems.assignAll(groceryData.map<Map<String, dynamic>>((e) => e).toList());
//       } else {
//         errorMessage(response['message'] ?? 'Failed to fetch cart items');
//       }
//     } catch (e) {
//       errorMessage('Network error: Unable to fetch cart items');
//       debugPrint('❌ Error fetching cart items: $e');
//     } finally {
//       isLoading(false);
//     }
//   }
//
//
//   // void removeFromCart(int cartId) async {
//   //   try {
//   //     isLoading.value = true;
//   //     // Remove from the appropriate category list
//   //     lpgItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
//   //     waterItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
//   //     groceryItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
//   //   } catch (e) {
//   //     Get.snackbar("Error", "Failed to delete item: $e");
//   //   } finally {
//   //     isLoading.value = false;
//   //   }
//   // }
//   void removeFromCart(int cartId, int productId) async {
//     try {
//       isLoading.value = true;
//
//       final result = await ApiService.removeCartItem(productId: productId);
//
//       if (result["success"]) {
//         // Remove locally
//         lpgItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
//         waterItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
//         groceryItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
//
//         Get.snackbar(
//           "Removed",
//           result["message"],
//           backgroundColor: Colors.green,
//           colorText: Colors.white,
//         );
//       } else {
//         Get.snackbar(
//           "Error",
//           result["message"],
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Failed to remove item: $e",
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   // Update quantity in the appropriate list
//   void updateQuantity(int id, int newQuantity) {
//     if (newQuantity < 1) return;
//
//     _updateInList(lpgItems, id, newQuantity);
//     _updateInList(waterItems, id, newQuantity);
//     _updateInList(groceryItems, id, newQuantity);
//   }
//
//   void _updateInList(RxList<Map<String, dynamic>> list, int id, int newQuantity) {
//     final index = list.indexWhere((item) => item['add_to_cart_id'] == id);
//     if (index != -1) {
//       list[index]['quantity'] = newQuantity;
//       list.refresh();
//     }
//   }
//
//   // Increment quantity
//   // void incrementQuantity(int id) {
//   //   _incrementInList(lpgItems, id);
//   //   _incrementInList(waterItems, id);
//   //   _incrementInList(groceryItems, id);
//   // }
//
//   void _incrementInList(RxList<Map<String, dynamic>> list, int id) {
//     final index = list.indexWhere((item) => item['add_to_cart_id'] == id);
//     if (index != -1) {
//       int currentQuantity = list[index]['quantity'] as int;
//       list[index]['quantity'] = currentQuantity + 1;
//       list.refresh();
//     }
//   }
//
//   // Decrement quantity
//   // void decrementQuantity(int id) {
//   //   _decrementInList(lpgItems, id);
//   //   _decrementInList(waterItems, id);
//   //   _decrementInList(groceryItems, id);
//   // }
//
//   void _decrementInList(RxList<Map<String, dynamic>> list, int id) {
//     final index = list.indexWhere((item) => item['add_to_cart_id'] == id);
//     if (index != -1) {
//       int currentQuantity = list[index]['quantity'] as int;
//       if (currentQuantity > 1) {
//         list[index]['quantity'] = currentQuantity - 1;
//         list.refresh();
//       }
//     }
//   }
//
//   // Change selected category
//   // void changeCategory(String category) {
//   //   selectedCategory.value = category;
//   // }
// // Change selected category and refetch items from API
//   void changeCategory(String category) async {
//     if (selectedCategory.value == category) return; // Avoid duplicate calls
//
//     selectedCategory.value = category;
//     await fetchCartItems(); // 🔁 Call API again when category changes
//   }
//
//   // Increment quantity
//   void incrementQuantity(int cartId) async {
//     _changeQuantity(cartId, increase: true);
//   }
//
// // Decrement quantity
//   void decrementQuantity(int cartId) async {
//     _changeQuantity(cartId, increase: false);
//   }
//
// // 🔁 Combined method for both increment & decrement
// //   Future<void> _changeQuantity(int cartId, {required bool increase}) async {
// //     try {
// //       // Find item
// //       final list = [
// //         ...lpgItems,
// //         ...waterItems,
// //         ...groceryItems,
// //       ];
// //       final item = list.firstWhereOrNull((e) => e['add_to_cart_id'] == cartId);
// //       if (item == null) return;
// //
// //       final product = item['product'] as Map<String, dynamic>;
// //       final currentQty = item['quantity'] as int;
// //       final productId = product['id'] ?? 0;
// //
// //       int newQty = increase ? currentQty + 1 : currentQty - 1;
// //       if (newQty < 1) return;
// //
// //       // 🟠 Update locally first for smooth UX
// //       updateQuantity(cartId, newQty);
// //
// //       // 🟢 Call API
// //       final result = await ApiService.updateCartQuantity(
// //         productId: productId,
// //         quantity: newQty,
// //       );
// //
// //       if (result["success"]) {
// //         debugPrint("✅ Quantity updated successfully.");
// //         await fetchCartItems(); // 🔁 Refresh cart from API
// //       } else {
// //         Get.snackbar("Error", result["message"],
// //             snackPosition: SnackPosition.BOTTOM,
// //             backgroundColor: Colors.redAccent,
// //             colorText: Colors.white);
// //       }
// //     } catch (e) {
// //       Get.snackbar("Error", "Something went wrong: $e",
// //           snackPosition: SnackPosition.BOTTOM,
// //           backgroundColor: Colors.redAccent,
// //           colorText: Colors.white);
// //     }
// //   }
//   Future<void> _changeQuantity(int cartId, {required bool increase}) async {
//     try {
//       // Find the item from all category lists
//       final list = [
//         ...lpgItems,
//         ...waterItems,
//         ...groceryItems,
//       ];
//       final item = list.firstWhereOrNull((e) => e['add_to_cart_id'] == cartId);
//       if (item == null) return;
//
//       // 🟢 Get correct product ID
//       final int? productId = item['product_id'] ?? item['product']?['id'];
//       if (productId == null || productId == 0) {
//         debugPrint("❌ Invalid product_id for cartId: $cartId");
//         Get.snackbar(
//           "Error",
//           "Invalid product ID",
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//         return;
//       }
//
//       final int currentQty = item['quantity'] as int;
//       int newQty = increase ? currentQty + 1 : currentQty - 1;
//       if (newQty < 1) return;
//
//       // 🟠 Update locally for smooth UX
//       updateQuantity(cartId, newQty);
//
//       // 🟢 Call API with correct product ID
//       final result = await ApiService.updateCartQuantity(
//         productId: productId,
//         quantity: newQty,
//       );
//
//       if (result["success"]) {
//         debugPrint("✅ Quantity updated successfully for product ID $productId");
//         await fetchCartItems(); // 🔁 Refresh cart from API
//       } else {
//         Get.snackbar(
//           "Error",
//           result["message"],
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Something went wrong: $e",
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//       );
//     }
//   }
//
//
// }
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/api_service.dart';

class CartController extends GetxController {
  var lpgItems = <Map<String, dynamic>>[].obs;
  var waterItems = <Map<String, dynamic>>[].obs;
  var groceryItems = <Map<String, dynamic>>[].obs;

  // 👇 Store agent details for each category
  var lpgAgent = Rxn<Map<String, dynamic>>();
  var waterAgent = Rxn<Map<String, dynamic>>();
  var groceryAgent = Rxn<Map<String, dynamic>>();

  var selectedCategory = "LPG Product".obs;
  var isLoading = false.obs;
  var isRefreshing = false.obs; // 🆕 For pull-to-refresh
  var errorMessage = ''.obs;

  List<Map<String, dynamic>> get currentCategoryItems {
    switch (selectedCategory.value) {
      case "LPG Product":
        return lpgItems;
      case "Water":
        return waterItems;
      case "Grocery":
        return groceryItems;
      default:
        return [];
    }
  }

  // ✅ Return agent details based on current category
  Map<String, dynamic>? get currentAgent {
    switch (selectedCategory.value) {
      case "LPG Product":
        return lpgAgent.value;
      case "Water":
        return waterAgent.value;
      case "Grocery":
        return groceryAgent.value;
      default:
        return null;
    }
  }

  double get totalAmount {
    double total = 0;
    for (var item in currentCategoryItems) {
      final price = item['product']?['mrp_price']?.toDouble() ?? 0.0;
      final quantity = item['quantity']?.toInt() ?? 0;
      total += price * quantity;
    }
    return total;
  }

  @override
  void onInit() {
    super.onInit();
    fetchCartItems();
  }

  // 🔄 Main method to fetch cart items
  Future<void> fetchCartItems({bool isRefresh = false}) async {
    try {
      if (isRefresh) {
        isRefreshing(true);
      } else {
        isLoading(true);
      }
      errorMessage('');

      final response = await ApiService.viewCart();

      if (response['status'] == 1) {
        // Extract each section safely
        final lpgSection = response['lpg'] ?? {};
        final waterSection = response['water'] ?? {};
        final grocerySection = response['grocery'] ?? {};

        // ✅ Extract "items"
        final List<dynamic> lpgData = lpgSection['items'] ?? [];
        final List<dynamic> waterData = waterSection['items'] ?? [];
        final List<dynamic> groceryData = grocerySection['items'] ?? [];

        // ✅ Extract "agent_details"
        lpgAgent.value = lpgSection['agent_details'];
        waterAgent.value = waterSection['agent_details'];
        groceryAgent.value = grocerySection['agent_details'];

        // Assign items
        lpgItems.assignAll(lpgData.map<Map<String, dynamic>>((e) => e).toList());
        waterItems.assignAll(waterData.map<Map<String, dynamic>>((e) => e).toList());
        groceryItems.assignAll(groceryData.map<Map<String, dynamic>>((e) => e).toList());
      } else {
        errorMessage(response['message'] ?? 'Failed to fetch cart items');
      }
    } catch (e) {
      errorMessage('Network error: Unable to fetch cart items');
      debugPrint('❌ Error fetching cart items: $e');
    } finally {
      if (isRefresh) {
        isRefreshing(false);
      } else {
        isLoading(false);
      }
    }
  }

  // 🆕 Pull-to-refresh handler
  Future<void> onRefresh() async {
    await fetchCartItems(isRefresh: true);
  }

  void removeFromCart(int cartId, int productId) async {
    try {
      isLoading.value = true;

      final result = await ApiService.removeCartItem(productId: productId);

      if (result["success"]) {
        // Remove locally
        lpgItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
        waterItems.removeWhere((item) => item['add_to_cart_id'] == cartId);
        groceryItems.removeWhere((item) => item['add_to_cart_id'] == cartId);

        Get.snackbar(
          "Removed",
          result["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // 🔄 Refresh cart after removal
        await fetchCartItems();
      } else {
        Get.snackbar(
          "Error",
          result["message"],
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to remove item: $e",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Update quantity in the appropriate list
  void updateQuantity(int id, int newQuantity) {
    if (newQuantity < 1) return;

    _updateInList(lpgItems, id, newQuantity);
    _updateInList(waterItems, id, newQuantity);
    _updateInList(groceryItems, id, newQuantity);
  }

  void _updateInList(RxList<Map<String, dynamic>> list, int id, int newQuantity) {
    final index = list.indexWhere((item) => item['add_to_cart_id'] == id);
    if (index != -1) {
      list[index]['quantity'] = newQuantity;
      list.refresh();
    }
  }

  void _incrementInList(RxList<Map<String, dynamic>> list, int id) {
    final index = list.indexWhere((item) => item['add_to_cart_id'] == id);
    if (index != -1) {
      int currentQuantity = list[index]['quantity'] as int;
      list[index]['quantity'] = currentQuantity + 1;
      list.refresh();
    }
  }

  void _decrementInList(RxList<Map<String, dynamic>> list, int id) {
    final index = list.indexWhere((item) => item['add_to_cart_id'] == id);
    if (index != -1) {
      int currentQuantity = list[index]['quantity'] as int;
      if (currentQuantity > 1) {
        list[index]['quantity'] = currentQuantity - 1;
        list.refresh();
      }
    }
  }

  // Change selected category and refetch items from API
  void changeCategory(String category) async {
    if (selectedCategory.value == category) return; // Avoid duplicate calls

    selectedCategory.value = category;
    await fetchCartItems(); // 🔁 Call API again when category changes
  }

  // Increment quantity
  void incrementQuantity(int cartId) async {
    _changeQuantity(cartId, increase: true);
  }

  // Decrement quantity
  void decrementQuantity(int cartId) async {
    _changeQuantity(cartId, increase: false);
  }

  // 🔁 Combined method for both increment & decrement
  Future<void> _changeQuantity(int cartId, {required bool increase}) async {
    try {
      // Find the item from all category lists
      final list = [
        ...lpgItems,
        ...waterItems,
        ...groceryItems,
      ];
      final item = list.firstWhereOrNull((e) => e['add_to_cart_id'] == cartId);
      if (item == null) return;

      // 🟢 Get correct product ID
      final int? productId = item['product_id'] ?? item['product']?['id'];
      if (productId == null || productId == 0) {
        debugPrint("❌ Invalid product_id for cartId: $cartId");
        Get.snackbar(
          "Error",
          "Invalid product ID",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        return;
      }

      final int currentQty = item['quantity'] as int;
      int newQty = increase ? currentQty + 1 : currentQty - 1;
      if (newQty < 1) return;

      // 🟠 Update locally for smooth UX
      updateQuantity(cartId, newQty);

      // 🟢 Call API with correct product ID
      final result = await ApiService.updateCartQuantity(
        productId: productId,
        quantity: newQty,
      );

      if (result["success"]) {
        debugPrint("✅ Quantity updated successfully for product ID $productId");
        await fetchCartItems(); // 🔁 Refresh cart from API
      } else {
        // Revert local change if API fails
        updateQuantity(cartId, currentQty);
        Get.snackbar(
          "Error",
          result["message"],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    }
  }
}