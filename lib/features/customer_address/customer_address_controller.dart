// import 'package:get/get.dart';
//
// import '../../core/api_service.dart';
//
// class CustomerAddressController extends GetxController {
//   var isLoading = true.obs;
//   var addressList = <Map<String, dynamic>>[].obs;
//   var errorMessage = "".obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchCustomerAddresses();
//   }
//
//   Future<void> fetchCustomerAddresses() async {
//     isLoading.value = true;
//     final response = await ApiService.getCustomerAllAddress();
//     if (response["success"]) {
//       addressList.value = response["data"];
//       errorMessage.value = "";
//     } else {
//       errorMessage.value = response["message"];
//     }
//     isLoading.value = false;
//   }
//   void deleteAddress(int id) {
//     addressList.removeWhere((item) => item["id"] == id);
//     update();
//     Get.snackbar("Deleted", "Address has been deleted successfully",
//         snackPosition: SnackPosition.BOTTOM);
//   }
//
// }

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class CustomerAddressController extends GetxController {
  var isLoading = true.obs;
  var addressList = <Map<String, dynamic>>[].obs;
  var errorMessage = "".obs;

  @override
  void onInit() {
    super.onInit();
    debugPrint("🟠 CustomerAddressController → onInit()");
    fetchCustomerAddresses();
  }

  Future<void> fetchCustomerAddresses() async {
    debugPrint("📡 Fetching customer addresses...");
    isLoading.value = true;
    try {
      final response = await ApiService.getCustomerAllAddress();
      if (response["success"] == true) {
        addressList.value = List<Map<String, dynamic>>.from(response["data"]);
        errorMessage.value = "";
        debugPrint("✅ Address list updated. Count: ${addressList.length}");
      } else {
        errorMessage.value = response["message"] ?? "Unknown error";
        debugPrint("❌ API Error: ${response["message"]}");
      }
    } catch (e) {
      errorMessage.value = "Something went wrong: $e";
      debugPrint("❌ Exception in fetchCustomerAddresses: $e");
    } finally {
      isLoading.value = false;
    }
  }
  Future<void> deleteAddress(int id) async {
    debugPrint("🗑️ Deleting address via API → ID: $id");

    try {
      final response = await ApiService.deleteCustomerAddress(saveAddressId: id);
      if (response["success"] == true) {
        addressList.removeWhere((item) => item["save_address_id"] == id);
        update();
        Get.snackbar(
          "Deleted",
          response["message"] ?? "Address deleted successfully",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade50,
          colorText: Colors.green.shade800,
        );
      } else {
        Get.snackbar(
          "Error",
          response["message"] ?? "Failed to delete address",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade50,
          colorText: Colors.red.shade800,
        );
      }
    } catch (e) {
      debugPrint("❌ Exception in deleteAddress: $e");
      Get.snackbar(
        "Error",
        "Something went wrong while deleting address",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade50,
        colorText: Colors.red.shade800,
      );
    }
  }


  // void deleteAddress(int id) {
  //   debugPrint("🗑️ Deleting address with ID: $id");
  //   addressList.removeWhere((item) => item["save_address_id"] == id);
  //   update();
  //   Get.snackbar("Deleted", "Address has been deleted successfully",
  //       snackPosition: SnackPosition.BOTTOM);
  // }
}
