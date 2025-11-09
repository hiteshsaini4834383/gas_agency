// // // edit_profile_controller.dart
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// //
// // class EditProfileController extends GetxController {
// //   // Text controllers
// //   final fullNameController = TextEditingController(text: "Micheal Sam");
// //   final emailController = TextEditingController(text: "mitcheal@gmil.com");
// //   final phoneController = TextEditingController(text: "+01 65841 542265");
// //   final altPhoneController = TextEditingController();
// //   final addressController = TextEditingController();
// //   final cityController = TextEditingController();
// //   final stateController = TextEditingController();
// //   final pinController = TextEditingController();
// //
// //   // Reactive profile image path (empty = default asset)
// //   final profileImagePath = RxnString(null);
// //
// //   // Loading state for save
// //   final isSaving = false.obs;
// //
// //   @override
// //   void onClose() {
// //     // dispose controllers
// //     fullNameController.dispose();
// //     emailController.dispose();
// //     phoneController.dispose();
// //     altPhoneController.dispose();
// //     addressController.dispose();
// //     cityController.dispose();
// //     stateController.dispose();
// //     pinController.dispose();
// //     super.onClose();
// //   }
// //
// //   // stub: pick image (implement using image_picker or similar)
// //   Future<void> pickProfileImage() async {
// //     // TODO: integrate image_picker and set profileImagePath.value to picked file path
// //     // For now just toggle a sample placeholder to demonstrate UI
// //     if (profileImagePath.value == null) {
// //       profileImagePath.value = "assets/images/profile.png"; // put an asset or file path
// //     } else {
// //       profileImagePath.value = null;
// //     }
// //   }
// //
// //   // Save action
// //   Future<void> saveProfile() async {
// //     // Example validation
// //     if (fullNameController.text.trim().isEmpty) {
// //       Get.snackbar("Error", "Full name is required", snackPosition: SnackPosition.BOTTOM);
// //       return;
// //     }
// //     isSaving.value = true;
// //     try {
// //       // TODO: call API or save locally
// //       await Future.delayed(Duration(seconds: 1)); // simulate save
// //       Get.snackbar("Success", "Profile saved", snackPosition: SnackPosition.BOTTOM);
// //     } catch (e) {
// //       Get.snackbar("Error", "Failed to save profile", snackPosition: SnackPosition.BOTTOM);
// //     } finally {
// //       isSaving.value = false;
// //     }
// //   }
// // }
// // edit_profile_controller.dart
//
//
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../core/api_service.dart';
//
// class EditProfileController extends GetxController {
//   // Text controllers
//   final fullNameController = TextEditingController();
//   final emailController = TextEditingController();
//   final phoneController = TextEditingController();
//   final altPhoneController = TextEditingController();
//   final addressController = TextEditingController();
//   final cityController = TextEditingController();
//   final stateController = TextEditingController();
//   final pinController = TextEditingController();
//
//   // Reactive profile image path
//   final profileImagePath = RxnString(null);
//
//   // Reactive states
//   final isSaving = false.obs;
//   final isLoading = false.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     fetchProfileData();
//   }
//
//   @override
//   void onClose() {
//     fullNameController.dispose();
//     emailController.dispose();
//     phoneController.dispose();
//     altPhoneController.dispose();
//     addressController.dispose();
//     cityController.dispose();
//     stateController.dispose();
//     pinController.dispose();
//     super.onClose();
//   }
//
//   // 🆕 Fetch customer profile
//   Future<void> fetchProfileData() async {
//     isLoading.value = true;
//
//     final result = await ApiService.getSingleProfileCustomer();
//
//     if (result["success"]) {
//       final data = result["data"];
//
//       fullNameController.text = data["full_name"] ?? "";
//       emailController.text = data["email"] ?? "";
//       phoneController.text = data["mobile"] ?? "";
//       altPhoneController.text = data["alt_mobile"] ?? "";
//       addressController.text = data["address"] ?? "";
//       cityController.text = data["district_id"]?.toString() ?? "";
//       stateController.text = data["state_id"]?.toString() ?? "";
//       pinController.text = data["pincode"]?.toString() ?? "";
//
//       // Profile image handling
//       if (data["profile_image"] != null) {
//         profileImagePath.value = data["profile_image"];
//       }
//     } else {
//       Get.snackbar("Error", result["message"], snackPosition: SnackPosition.BOTTOM);
//     }
//
//     isLoading.value = false;
//   }
//
//   // Pick image stub
//   Future<void> pickProfileImage() async {
//     if (profileImagePath.value == null) {
//       profileImagePath.value = "assets/images/profile.png";
//     } else {
//       profileImagePath.value = null;
//     }
//   }
//
//   // Save action
//   Future<void> saveProfile() async {
//     if (fullNameController.text.trim().isEmpty) {
//       Get.snackbar("Error", "Full name is required", snackPosition: SnackPosition.BOTTOM);
//       return;
//     }
//
//     isSaving.value = true;
//     try {
//       await Future.delayed(const Duration(seconds: 1));
//       Get.snackbar("Success", "Profile saved successfully", snackPosition: SnackPosition.BOTTOM);
//     } catch (e) {
//       Get.snackbar("Error", "Failed to save profile", snackPosition: SnackPosition.BOTTOM);
//     } finally {
//       isSaving.value = false;
//     }
//   }
// }
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class EditProfileController extends GetxController {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final altPhoneController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final pinController = TextEditingController();

  final profileImagePath = RxnString(null);
  final isSaving = false.obs;
  final isLoading = false.obs;

  String customerUniqueId = "";

  @override
  void onInit() {
    super.onInit();
    fetchProfileData();
  }

  @override
  void onClose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    altPhoneController.dispose();
    addressController.dispose();
    cityController.dispose();
    stateController.dispose();
    pinController.dispose();
    super.onClose();
  }

  // Future<void> fetchProfileData() async {
  //   isLoading.value = true;
  //
  //   final result = await ApiService.getSingleProfileCustomer();
  //
  //   if (result["success"]) {
  //     final data = result["data"];
  //     customerUniqueId = data["customer_unique_id"] ?? "";
  //
  //     fullNameController.text = data["full_name"] ?? "";
  //     emailController.text = data["email"] ?? "";
  //     phoneController.text = data["mobile"] ?? "";
  //     altPhoneController.text = data["alt_mobile"] ?? "";
  //     addressController.text = data["address"] ?? "";
  //     cityController.text = data["district_id"]?.toString() ?? "";
  //     stateController.text = data["state_id"]?.toString() ?? "";
  //     pinController.text = data["pincode"]?.toString() ?? "";
  //
  //     if (data["profile_image"] != null) {
  //       profileImagePath.value = data["profile_image"];
  //     }
  //   } else {
  //     Get.snackbar("Error", result["message"], snackPosition: SnackPosition.BOTTOM);
  //   }
  //
  //   isLoading.value = false;
  // }
  Future<void> fetchProfileData() async {
    isLoading.value = true;

    final result = await ApiService.getSingleProfileCustomer();

    if (result["success"]) {
      final data = result["data"];

      // ✅ Store the customer_unique_id
      customerUniqueId = data["customer_unique_id"] ?? "";
      debugPrint("🔹 Customer ID: $customerUniqueId");

      fullNameController.text = data["full_name"] ?? "";
      emailController.text = data["email"] ?? "";
      phoneController.text = data["mobile"] ?? "";
      altPhoneController.text = data["alt_mobile"] ?? "";
      addressController.text = data["address"] ?? "";
      cityController.text = data["district_id"]?.toString() ?? "";
      stateController.text = data["state_id"]?.toString() ?? "";
      pinController.text = data["pincode"]?.toString() ?? "";

      if (data["profile_image"] != null) {
        profileImagePath.value = data["profile_image"];
      }
    } else {
      Get.snackbar("Error", result["message"], snackPosition: SnackPosition.BOTTOM);
    }

    isLoading.value = false;
  }

  Future<void> pickProfileImage() async {
    // Implement image picker here
    if (profileImagePath.value == null) {
      profileImagePath.value = "assets/images/profile.png";
    } else {
      profileImagePath.value = null;
    }
  }
  Future<void> saveProfile() async {
    if (customerUniqueId.isEmpty) {
      await fetchProfileData();
      if (customerUniqueId.isEmpty) {
        Get.snackbar("Error", "Customer ID not found", snackPosition: SnackPosition.BOTTOM);
        return;
      }
    }


    if (fullNameController.text.trim().isEmpty) {
      Get.snackbar("Error", "Full name is required", snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isSaving.value = true;

    try {
      final result = await ApiService.updateCustomerProfile(
        customerUniqueId: customerUniqueId, // ✅ Use the fetched ID
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        mobile: phoneController.text.trim(),
        altMobile: altPhoneController.text.trim(),
        address: addressController.text.trim(),
        pincode: pinController.text.trim(),
        districtId: cityController.text.trim(),
        stateId: stateController.text.trim(),
        countryId: "1", // Optional, based on your API response
      );

      if (result["success"]) {
        Get.snackbar("Success", result["message"], snackPosition: SnackPosition.BOTTOM);
      } else {
        Get.snackbar("Error", result["message"], snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update profile", snackPosition: SnackPosition.BOTTOM);
    } finally {
      isSaving.value = false;
    }
  }

  // 🆕 Save Profile API Call
  Future<void> _saveProfile() async {
    if (fullNameController.text.trim().isEmpty) {
      Get.snackbar("Error", "Full name is required", snackPosition: SnackPosition.BOTTOM);
      return;
    }

    isSaving.value = true;
    try {
      final result = await ApiService.updateCustomerProfile(
        customerUniqueId: customerUniqueId,
        fullName: fullNameController.text.trim(),
        email: emailController.text.trim(),
        mobile: phoneController.text.trim(),
        altMobile: altPhoneController.text.trim(),
        address: addressController.text.trim(),
        pincode: pinController.text.trim(),
        districtId: cityController.text.trim(),
        stateId: stateController.text.trim(),
      );

      if (result["success"]) {
        Get.snackbar("Success", result["message"], snackPosition: SnackPosition.BOTTOM);
      } else {
        Get.snackbar("Error", result["message"], snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to update profile", snackPosition: SnackPosition.BOTTOM);
    } finally {
      isSaving.value = false;
    }
  }
}
