// change_password_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/api_service.dart';

class ChangePasswordController extends GetxController {
  // Text Controllers
  final TextEditingController currentPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  // Observable variables for password visibility
  final RxBool obscureCurrentPassword = true.obs;
  final RxBool obscureNewPassword = true.obs;
  final RxBool obscureConfirmPassword = true.obs;

  // Loading state
  final RxBool isChanging = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize if needed
  }

  @override
  void onClose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Validate password fields
  bool validatePasswords() {
    if (currentPasswordController.text.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter your current password",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(20),
        borderRadius: 12,
      );
      return false;
    }

    if (newPasswordController.text.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter a new password",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(20),
        borderRadius: 12,
      );
      return false;
    }

    if (newPasswordController.text.trim().length < 6) {
      Get.snackbar(
        "Error",
        "Password must be at least 6 characters",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(20),
        borderRadius: 12,
      );
      return false;
    }

    if (confirmPasswordController.text.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please confirm your new password",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(20),
        borderRadius: 12,
      );
      return false;
    }

    if (newPasswordController.text.trim() != confirmPasswordController.text.trim()) {
      Get.snackbar(
        "Error",
        "New password and confirm password do not match",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(20),
        borderRadius: 12,
      );
      return false;
    }

    if (currentPasswordController.text.trim() == newPasswordController.text.trim()) {
      Get.snackbar(
        "Error",
        "New password must be different from current password",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(20),
        borderRadius: 12,
      );
      return false;
    }

    return true;
  }

  // Change password function
  // Future<void> changePassword() async {
  //   if (!validatePasswords()) return;
  //
  //   try {
  //     isChanging.value = true;
  //
  //     // TODO: Implement your API call here
  //     // Example:
  //     // final response = await YourApiService.changePassword(
  //     //   currentPassword: currentPasswordController.text.trim(),
  //     //   newPassword: newPasswordController.text.trim(),
  //     // );
  //
  //     // Simulate API call
  //     await Future.delayed(Duration(seconds: 2));
  //
  //     // Show success message
  //     Get.snackbar(
  //       "Success",
  //       "Password changed successfully!",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.green.shade100,
  //       colorText: Colors.green.shade900,
  //       margin: EdgeInsets.all(20),
  //       borderRadius: 12,
  //     );
  //
  //     // Clear fields
  //     currentPasswordController.clear();
  //     newPasswordController.clear();
  //     confirmPasswordController.clear();
  //
  //     // Navigate back after success
  //     await Future.delayed(Duration(seconds: 1));
  //     Get.back();
  //
  //   } catch (e) {
  //     Get.snackbar(
  //       "Error",
  //       "Failed to change password. Please try again.",
  //       snackPosition: SnackPosition.BOTTOM,
  //       backgroundColor: Colors.red.shade100,
  //       colorText: Colors.red.shade900,
  //       margin: EdgeInsets.all(20),
  //       borderRadius: 12,
  //     );
  //   } finally {
  //     isChanging.value = false;
  //   }
  // }
  Future<void> changePassword() async {
    if (!validatePasswords()) return;

    try {
      isChanging.value = true;

      final result = await ApiService.changeCustomerPassword(
        currentPassword: currentPasswordController.text.trim(),
        newPassword: newPasswordController.text.trim(),
        confirmPassword: confirmPasswordController.text.trim(),
      );

      if (result["success"]) {
        Get.snackbar(
          "Success",
          result["message"],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.shade100,
          colorText: Colors.green.shade900,
          margin: EdgeInsets.all(20),
          borderRadius: 12,
        );

        // Clear fields after success
        currentPasswordController.clear();
        newPasswordController.clear();
        confirmPasswordController.clear();

        // Close screen
        await Future.delayed(Duration(milliseconds: 500));
        Get.back();
      } else {
        Get.snackbar(
          "Error",
          result["message"],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
          margin: EdgeInsets.all(20),
          borderRadius: 12,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to change password",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade100,
        colorText: Colors.red.shade900,
        margin: EdgeInsets.all(20),
        borderRadius: 12,
      );
    } finally {
      isChanging.value = false;
    }
  }

  // Forgot password function
  void forgotPassword() {
    Get.snackbar(
      "Forgot Password",
      "Password reset link will be sent to your email",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue.shade100,
      colorText: Colors.blue.shade900,
      margin: EdgeInsets.all(20),
      borderRadius: 12,
    );

    // TODO: Navigate to forgot password screen or trigger for
  }}