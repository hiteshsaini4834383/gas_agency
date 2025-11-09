// // // import 'package:get/get.dart';
// // //
// // // class OrderSummaryController extends GetxController {
// // //   var addressName = "Hitesh".obs;
// // //   var addressDetails =
// // //       "Village Chandseena pin 251201, Village Chandseena, KHATAULI 251201".obs;
// // //   var phoneNumber = "7895887593".obs;
// // //
// // //   var products = [
// // //
// // //     {
// // //       "title": "Aashirvaad Atta 10kg",
// // //       "details": "Whole wheat flour - fresh and soft rotis",
// // //       "price": "₹420",
// // //       "originalPrice": "₹480",
// // //       "discount": "12%",
// // //       "rating": "4.6",
// // //       "reviews": "2,310",
// // //       "delivery": "Nov 7, Thu",
// // //       "image":
// // //       "https://rukminim2.flixcart.com/image/416/416/kvtule80/flour/w/t/s/10-atta-aashirvaad-original-imag8nyhhjzgkxkz.jpeg?q=70",
// // //     },
// // //     {
// // //       "title": "Indane LPG Cylinder Refill",
// // //       "details": "14.2 kg domestic cylinder refill",
// // //       "price": "₹980",
// // //       "originalPrice": "₹1,050",
// // //       "discount": "6%",
// // //       "rating": "4.8",
// // //       "reviews": "4,250",
// // //       "delivery": "Nov 8, Fri",
// // //       "image":
// // //       "https://rukminim2.flixcart.com/image/416/416/xif0q/gas-cylinder/l/p/n/14-2-kg-lpg-cylinder-domestic-original-imagkz3sd9k8p2cx.jpeg?q=70",
// // //     },
// // //   ].obs;
// // // }
// // // order_summary_controller.dart
// //
// // import 'package:get/get.dart';
// // import '../../core/api_service.dart';
// //
// // class OrderSummaryController extends GetxController {
// //   var isLoading = false.obs;
// //   var addressName = "Hitesh".obs;
// //   var addressDetails =
// //       "Village Chandseena pin 251201, Village Chandseena, KHATAULI 251201".obs;
// //   var phoneNumber = "7895887593".obs;
// //
// //   var products = <Map<String, dynamic>>[].obs;
// //   var grandTotal = 0.0.obs;
// //
// //   /// 🚀 Fetch checkout details
// //   Future<void> loadCheckoutData(String productType) async {
// //     try {
// //       isLoading.value = true;
// //
// //       final result = await ApiService.fetchCheckoutDetails(productType: productType);
// //
// //       if (result["success"]) {
// //         final data = result["data"];
// //         products.clear();
// //
// //         for (var item in data["items"]) {
// //           final productDetails = item["product_details"];
// //           // products.add({
// //           //   "title": productDetails["product_name"],
// //           //   "details": productDetails["description"],
// //           //   "price": "₹${item["subtotal"]}",
// //           //   "quantity": item["quantity"], // ✅ dynamic quantity
// //           //   "delivery": "Tomorrow",
// //           //   "image": (productDetails["product_media"]?.isNotEmpty ?? false)
// //           //       ? productDetails["product_media"][0]["media_link"]
// //           //       : "https://via.placeholder.com/150",
// //           // });
// //           products.add({
// //             "title": productDetails["product_name"],
// //             "details": productDetails["description"],
// //             "price": "₹${item["subtotal"]}",
// //             "quantity": item["quantity"], // ✅ dynamic quantity
// //             "unitPrice": item["unit_price"],
// //             "delivery": "Tomorrow",
// //             "image": (productDetails["product_media"]?.isNotEmpty ?? false)
// //                 ? productDetails["product_media"][0]["media_link"]
// //                 : "https://via.placeholder.com/150",
// //           });
// //         }
// //
// //         grandTotal.value = double.tryParse(data["grand_total"].toString()) ?? 0.0;
// //       } else {
// //         Get.snackbar("Error", result["message"] ?? "Something went wrong");
// //       }
// //     } catch (e) {
// //       Get.snackbar("Error", "Failed to load checkout data: $e");
// //     } finally {
// //       isLoading.value = false;
// //     }
// //   }
// // }
// import 'package:get/get.dart';
// import '../../core/api_service.dart';
//
// class OrderSummaryController extends GetxController {
//   var isLoading = false.obs;
//
//   // 🏠 Address fields
//   var addressName = "".obs;
//   var addressDetails = "".obs;
//   var phoneNumber = "".obs;
//
//   var products = <Map<String, dynamic>>[].obs;
//   var grandTotal = 0.0.obs;
//
//   /// 🚀 Fetch checkout details
//   Future<void> loadCheckoutData(String productType) async {
//     try {
//       isLoading.value = true;
//
//       final result = await ApiService.fetchCheckoutDetails(productType: productType);
//
//       if (result["success"]) {
//         final data = result["data"];
//
//         // ✅ Parse product list
//         products.clear();
//         for (var item in data["items"]) {
//           final productDetails = item["product_details"];
//           products.add({
//             "title": productDetails["product_name"],
//             "details": productDetails["description"],
//             "price": "₹${item["subtotal"]}",
//             "quantity": item["quantity"],
//             "unitPrice": item["unit_price"],
//             "delivery": "Tomorrow",
//             "image": (productDetails["product_media"]?.isNotEmpty ?? false)
//                 ? productDetails["product_media"][0]["media_link"]
//                 : "https://via.placeholder.com/150",
//           });
//         }
//
//         // ✅ Parse total
//         grandTotal.value = double.tryParse(data["grand_total"].toString()) ?? 0.0;
//
//         // ✅ Parse delivery address (first one if available)
//         if (data["delivery_addresses"] != null &&
//             (data["delivery_addresses"] as List).isNotEmpty) {
//           final addr = data["delivery_addresses"][0];
//           addressName.value = addr["name"] ?? "Customer"; // default fallback
//           addressDetails.value =
//           "${addr["house_no"] ?? ""}, ${addr["building_name"] ?? ""}, ${addr["area"] ?? ""}, ${addr["district"] ?? ""}, ${addr["state"] ?? ""}, ${addr["pincode"] ?? ""}";
//           phoneNumber.value = addr["phone_number"] ?? "";
//         } else {
//           addressName.value = "No address found";
//           addressDetails.value = "";
//           phoneNumber.value = "";
//         }
//       } else {
//         Get.snackbar("Error", result["message"] ?? "Something went wrong");
//       }
//     } catch (e) {
//       Get.snackbar("Error", "Failed to load checkout data: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../core/api_service.dart';
//
// class OrderSummaryController extends GetxController {
//   var isLoading = false.obs;
//   var isPlacingOrder = false.obs;
//
//   // 🏠 Address fields
//   var addressName = "".obs;
//   var addressDetails = "".obs;
//   var phoneNumber = "".obs;
//   var saveAddressId = 0.obs;
//
//   // 🚚 Agent and checkout details
//   var agentId = 0.obs;
//   var checkoutType = "".obs;
//
//   var products = <Map<String, dynamic>>[].obs;
//   var grandTotal = 0.0.obs;
//   /// 🚀 Fetch checkout details
//   Future<void> loadCheckoutData(
//       String productType, {
//         int? passedAgentId, // ✅ Accept agentId from screen
//       }) async {
//     try {
//       isLoading.value = true;
//       checkoutType.value = productType;
//
//       final result = await ApiService.fetchCheckoutDetails(productType: productType);
//
//       if (result["success"]) {
//         final data = result["data"];
//
//         // ✅ Parse product list
//         products.clear();
//         for (var item in data["items"]) {
//           final productDetails = item["product_details"];
//           products.add({
//             "title": productDetails["product_name"],
//             "details": productDetails["description"],
//             "price": "₹${item["subtotal"]}",
//             "quantity": item["quantity"],
//             "unitPrice": item["unit_price"],
//             "product_id": item["product_id"],
//             "delivery": "Tomorrow",
//             "image": (productDetails["product_media"]?.isNotEmpty ?? false)
//                 ? productDetails["product_media"][0]["media_link"]
//                 : "https://via.placeholder.com/150",
//           });
//         }
//
//         // ✅ Parse total
//         grandTotal.value = double.tryParse(data["grand_total"].toString()) ?? 0.0;
//
//         // ✅ Parse agent details
//         if (passedAgentId != null && passedAgentId != 0) {
//           agentId.value = passedAgentId; // 🎯 Use passed agentId first
//         } else if (data["agent_details"] != null) {
//           agentId.value = data["agent_details"]["agent_id"] ?? 0;
//         }
//
//         // ✅ Parse delivery address
//         if (data["delivery_addresses"] != null &&
//             (data["delivery_addresses"] as List).isNotEmpty) {
//           final addr = data["delivery_addresses"][0];
//           saveAddressId.value = addr["id"] ?? 0;
//           addressName.value = addr["name"] ?? "Customer";
//           addressDetails.value =
//           "${addr["house_no"] ?? ""}, ${addr["building_name"] ?? ""}, ${addr["area"] ?? ""}, ${addr["district"] ?? ""}, ${addr["state"] ?? ""}, ${addr["pincode"] ?? ""}";
//           phoneNumber.value = addr["phone_number"] ?? "";
//         } else {
//           addressName.value = "No address found";
//           addressDetails.value = "";
//           phoneNumber.value = "";
//         }
//       } else {
//         Get.snackbar("Error", result["message"] ?? "Something went wrong");
//       }
//     } catch (e) {
//       Get.snackbar("Error", "Failed to load checkout data: $e");
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   // /// 🚀 Fetch checkout details
//   // Future<void> loadCheckoutData(String productType) async {
//   //   try {
//   //     isLoading.value = true;
//   //     checkoutType.value = productType;
//   //
//   //     final result = await ApiService.fetchCheckoutDetails(productType: productType);
//   //
//   //     if (result["success"]) {
//   //       final data = result["data"];
//   //
//   //       // ✅ Parse product list
//   //       products.clear();
//   //       for (var item in data["items"]) {
//   //         final productDetails = item["product_details"];
//   //         products.add({
//   //           "title": productDetails["product_name"],
//   //           "details": productDetails["description"],
//   //           "price": "₹${item["subtotal"]}",
//   //           "quantity": item["quantity"],
//   //           "unitPrice": item["unit_price"],
//   //           "product_id": item["product_id"],
//   //           "delivery": "Tomorrow",
//   //           "image": (productDetails["product_media"]?.isNotEmpty ?? false)
//   //               ? productDetails["product_media"][0]["media_link"]
//   //               : "https://via.placeholder.com/150",
//   //         });
//   //       }
//   //
//   //       // ✅ Parse total
//   //       grandTotal.value = double.tryParse(data["grand_total"].toString()) ?? 0.0;
//   //
//   //       // ✅ Parse agent details
//   //       if (data["agent_details"] != null) {
//   //         agentId.value = data["agent_details"]["agent_id"] ?? 0;
//   //       }
//   //
//   //       // ✅ Parse delivery address (first one if available)
//   //       if (data["delivery_addresses"] != null &&
//   //           (data["delivery_addresses"] as List).isNotEmpty) {
//   //         final addr = data["delivery_addresses"][0];
//   //         saveAddressId.value = addr["id"] ?? 0;
//   //         addressName.value = addr["name"] ?? "Customer";
//   //         addressDetails.value =
//   //         "${addr["house_no"] ?? ""}, ${addr["building_name"] ?? ""}, ${addr["area"] ?? ""}, ${addr["district"] ?? ""}, ${addr["state"] ?? ""}, ${addr["pincode"] ?? ""}";
//   //         phoneNumber.value = addr["phone_number"] ?? "";
//   //       } else {
//   //         addressName.value = "No address found";
//   //         addressDetails.value = "";
//   //         phoneNumber.value = "";
//   //       }
//   //     } else {
//   //       Get.snackbar("Error", result["message"] ?? "Something went wrong");
//   //     }
//   //   } catch (e) {
//   //     Get.snackbar("Error", "Failed to load checkout data: $e");
//   //   } finally {
//   //     isLoading.value = false;
//   //   }
//   // }
//
//   /// 📦 Place Order
//   Future<void> placeOrder() async {
//     try {
//       // Validation
//       if (agentId.value == 0) {
//         Get.snackbar(
//           "Error",
//           "Agent not found. Please try again.",
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//         return;
//       }
//
//       if (saveAddressId.value == 0) {
//         Get.snackbar(
//           "Error",
//           "Address not found. Please add a delivery address.",
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//         return;
//       }
//
//       if (products.isEmpty) {
//         Get.snackbar(
//           "Error",
//           "No items in cart.",
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//         return;
//       }
//
//       isPlacingOrder.value = true;
//
//       // Build items list
//       List<Map<String, dynamic>> orderItems = products.map((product) {
//         return {
//           "product_id": product["product_id"],
//           "quantity": product["quantity"],
//         };
//       }).toList();
//
//       // Call API
//       final result = await ApiService.orderRequestCustomer(
//         agentId: agentId.value,
//         saveAddressId: saveAddressId.value,
//         checkoutType: checkoutType.value,
//         totalAmount: grandTotal.value,
//         items: orderItems,
//       );
//
//       if (result["success"]) {
//         Get.snackbar(
//           "Success",
//           result["message"] ?? "Order placed successfully!",
//           backgroundColor: Colors.green,
//           colorText: Colors.white,
//           duration: const Duration(seconds: 3),
//         );
//
//         // Navigate back or to order history
//         await Future.delayed(const Duration(seconds: 2));
//         Get.back(); // or navigate to OrderHistoryScreen
//       } else {
//         Get.snackbar(
//           "Error",
//           result["message"] ?? "Failed to place order",
//           backgroundColor: Colors.redAccent,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Something went wrong: $e",
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//       );
//     } finally {
//       isPlacingOrder.value = false;
//     }
//   }
// }
import 'dart:developer'; // 👈 for better logging
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class OrderSummaryController extends GetxController {
  var isLoading = false.obs;
  var isPlacingOrder = false.obs;

  // 🏠 Address fields
  var addressName = "".obs;
  var addressDetails = "".obs;
  var phoneNumber = "".obs;
  var saveAddressId = 0.obs;

  // 🚚 Agent and checkout details
  var agentId = 0.obs;
  var checkoutType = "".obs;

  var products = <Map<String, dynamic>>[].obs;
  var grandTotal = 0.0.obs;
  /// 🚀 Fetch checkout details
  Future<void> loadCheckoutData(
      String productType, {
        int? passedAgentId, // ✅ Accept agentId from screen
      }) async {
    try {
      isLoading.value = true;
      checkoutType.value = productType;

      // 🧠 Log before calling API
      log("📤 Calling fetchCheckoutDetails API...");
      log("➡️ Request Params → productType: $productType | passedAgentId: $passedAgentId");

      final result = await ApiService.fetchCheckoutDetails(productType: productType);

      // 🧠 Log full API response
      log("📥 API Response: ${result.toString()}");

      if (result["success"]) {
        final data = result["data"];

        // ✅ Parse product list
        products.clear();
        for (var item in data["items"]) {
          final productDetails = item["product_details"];
          products.add({
            "title": productDetails["product_name"],
            "details": productDetails["description"],
            "price": "₹${item["subtotal"]}",
            "quantity": item["quantity"],
            "unitPrice": item["unit_price"],
            "product_id": item["product_id"],
            "delivery": "Tomorrow",
            "image": (productDetails["product_media"]?.isNotEmpty ?? false)
                ? productDetails["product_media"][0]["media_link"]
                : "https://via.placeholder.com/150",
          });
        }

        // ✅ Parse total
        grandTotal.value = double.tryParse(data["grand_total"].toString()) ?? 0.0;

        // ✅ Parse agent details
        if (passedAgentId != null && passedAgentId != 0) {
          agentId.value = passedAgentId;
          log("🧾 Using passedAgentId: ${agentId.value}");
        } else if (data["agent_details"] != null) {
          agentId.value = data["agent_details"]["agent_id"] ?? 0;
          log("🧾 Using API agentId: ${agentId.value}");
        } else {
          // Default fallback (for your Water case)
          agentId.value = 3;
        }

        // ✅ Parse delivery address (pick default address if available)
        if (data["delivery_addresses"] != null &&
            (data["delivery_addresses"] as List).isNotEmpty) {
          final addresses = data["delivery_addresses"] as List;

          // Select the default address (is_default == 1), else fallback to first
          final defaultAddress = addresses.firstWhere(
                (addr) => addr["is_default"] == 1,
            orElse: () => addresses.first,
          );

          saveAddressId.value = defaultAddress["save_address_id"] ?? 0;
          addressName.value = defaultAddress["address_type"] ?? "Customer";
          addressDetails.value =
          "${defaultAddress["house_no"] ?? ""}, "
              "${defaultAddress["building_name"] ?? ""}, "
              "${defaultAddress["area"] ?? ""}, "
              "${defaultAddress["district"] ?? ""}, "
              "${defaultAddress["state"] ?? ""}, "
              "${defaultAddress["pin_code"] ?? ""}";
          phoneNumber.value = defaultAddress["phone_number"] ?? "";

          log("📦 Default Address Loaded → ID: ${saveAddressId.value}");
          log("🏠 Address: ${addressDetails.value}");
        } else {
          addressName.value = "No address found";
          addressDetails.value = "";
          phoneNumber.value = "";
          saveAddressId.value = 0;
          log("⚠️ No delivery addresses found in response");
        }
      } else {
        log("❌ API returned error: ${result["message"]}");
        Get.snackbar("Error", result["message"] ?? "Something went wrong");
      }
    } catch (e, s) {
      log("🔥 Exception in loadCheckoutData: $e", stackTrace: s);
      Get.snackbar("Error", "Failed to load checkout data: $e");
    } finally {
      isLoading.value = false;
      log("✅ loadCheckoutData completed for $productType");
    }
  }

  /// 🚀 Fetch checkout details
  Future<void> _loadCheckoutData(
      String productType, {
        int? passedAgentId, // ✅ Accept agentId from screen
      }) async {
    try {
      isLoading.value = true;
      checkoutType.value = productType;

      // 🧠 Log before calling API
      log("📤 Calling fetchCheckoutDetails API...");
      log("➡️ Request Params → productType: $productType | passedAgentId: $passedAgentId");

      final result = await ApiService.fetchCheckoutDetails(productType: productType);

      // 🧠 Log full API response
      log("📥 API Response: ${result.toString()}");

      if (result["success"]) {
        final data = result["data"];

        // ✅ Parse product list
        products.clear();
        for (var item in data["items"]) {
          final productDetails = item["product_details"];
          products.add({
            "title": productDetails["product_name"],
            "details": productDetails["description"],
            "price": "₹${item["subtotal"]}",
            "quantity": item["quantity"],
            "unitPrice": item["unit_price"],
            "product_id": item["product_id"],
            "delivery": "Tomorrow",
            "image": (productDetails["product_media"]?.isNotEmpty ?? false)
                ? productDetails["product_media"][0]["media_link"]
                : "https://via.placeholder.com/150",
          });
        }

        // ✅ Parse total
        grandTotal.value = double.tryParse(data["grand_total"].toString()) ?? 0.0;

        // ✅ Parse agent details
        if (passedAgentId != null && passedAgentId != 0) {
          agentId.value = passedAgentId;
          log("🧾 Using passedAgentId: ${agentId.value}");
        } else if (data["agent_details"] != null) {
          agentId.value = data["agent_details"]["agent_id"] ?? 0;
          log("🧾 Using API agentId: ${agentId.value}");
        }

        // ✅ Parse delivery address
        if (data["delivery_addresses"] != null &&
            (data["delivery_addresses"] as List).isNotEmpty) {
          final addr = data["delivery_addresses"][0];
          saveAddressId.value = addr["id"] ?? 0;
          addressName.value = addr["name"] ?? "Customer";
          addressDetails.value =
          "${addr["house_no"] ?? ""}, ${addr["building_name"] ?? ""}, ${addr["area"] ?? ""}, ${addr["district"] ?? ""}, ${addr["state"] ?? ""}, ${addr["pincode"] ?? ""}";
          phoneNumber.value = addr["phone_number"] ?? "";
          log("📦 Address Loaded: ${addressName.value}, ${phoneNumber.value}");
        } else {
          addressName.value = "No address found";
          addressDetails.value = "";
          phoneNumber.value = "";
          log("⚠️ No address found in response");
        }
      } else {
        log("❌ API returned error: ${result["message"]}");
        Get.snackbar("Error", result["message"] ?? "Something went wrong");
      }
    } catch (e, s) {
      log("🔥 Exception in loadCheckoutData: $e", stackTrace: s);
      Get.snackbar("Error", "Failed to load checkout data: $e");
    } finally {
      isLoading.value = false;
      log("✅ loadCheckoutData completed for $productType");
    }
  }

  /// 📦 Place Order
  Future<void> placeOrder() async {
    try {
      // Validation
      if (agentId.value == 0) {
        Get.snackbar(
          "Error",
          "Agent not found. Please try again.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        return;
      }

      if (saveAddressId.value == 0) {
        Get.snackbar(
          "Error",
          "Address not found. Please add a delivery address.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        return;
      }

      if (products.isEmpty) {
        Get.snackbar(
          "Error",
          "No items in cart.",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        return;
      }

      isPlacingOrder.value = true;

      // Build items list
      List<Map<String, dynamic>> orderItems = products.map((product) {
        return {
          "product_id": product["product_id"],
          "quantity": product["quantity"],
        };
      }).toList();

      // 🧠 Log the full order payload before calling API
      log("📤 Placing order with payload:");
      log("""
{
  "agent_id": ${agentId.value},
  "address_id": ${saveAddressId.value},
  "checkout_type": "${checkoutType.value}",
  "total_amount": ${grandTotal.value},
  "items": $orderItems
}
""");

      // Call API
      final result = await ApiService.orderRequestCustomer(
        agentId: agentId.value,
        saveAddressId: saveAddressId.value,
        checkoutType: checkoutType.value,
        totalAmount: grandTotal.value,
        items: orderItems,
      );

      // 🧠 Log API response
      log("📥 Place Order Response: ${result.toString()}");

      if (result["success"]) {
        Get.snackbar(
          "Success",
          result["message"] ?? "Order placed successfully!",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );

        // Navigate back or to order history
        await Future.delayed(const Duration(seconds: 2));
        Get.back();
      } else {
        Get.snackbar(
          "Error",
          result["message"] ?? "Failed to place order",
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
      }
    } catch (e, s) {
      log("🔥 Exception in placeOrder: $e", stackTrace: s);
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } finally {
      isPlacingOrder.value = false;
      log("✅ placeOrder() finished");
    }
  }
}
