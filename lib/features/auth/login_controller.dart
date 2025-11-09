// import 'dart:convert';
// import 'package:flutter/material.dart';
//
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../core/api_service.dart';
// import '../bottom_navbar/bottom_nav_bar.dart';
//
// class LoginController {
//   final TextEditingController phoneController = TextEditingController();
//   final TextEditingController passwordController = TextEditingController();
//
//   Future<void> signIn(BuildContext context) async {
//     String phone = phoneController.text.trim();
//     String password = passwordController.text.trim();
//
//     if (phone.isEmpty || password.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Please enter phone and password"),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//
//     // Show loader
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => const Center(child: CircularProgressIndicator()),
//     );
//
//     final result = await ApiService.loginCustomer(
//       mobile: phone,
//       password: password,
//     );
//
//     Navigator.pop(context); // Close loader
//
//     if (result["success"]) {
//       // ✅ Save customer data in SharedPreferences
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString("customer_data", jsonEncode(result["data"]));
//       await prefs.setString("auth_token", result["token"]);
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(result["message"] ?? "Login successful"),
//           backgroundColor: Colors.green,
//         ),
//       );
//
//       // ✅ Navigate to home or bottom navbar
//       Future.delayed(const Duration(seconds: 1), () {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const BottomNavBar()),
//         );
//       });
//
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(result["message"] ?? "Login failed"),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
// }
//
// // import 'package:flutter/material.dart';
// //
// // class LoginController {
// //   final TextEditingController phoneController = TextEditingController();
// //   final TextEditingController passwordController = TextEditingController();
// //
// //   void signIn() {
// //     String phone = phoneController.text.trim();
// //     String password = passwordController.text.trim();
// //
// //     if (phone.isEmpty || password.isEmpty) {
// //       debugPrint("Please enter phone and password");
// //     } else {
// //       debugPrint("Phone: $phone, Password: $password");
// //       // TODO: Add API call / login logic here
// //     }
// //   }
// // }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/api_service.dart';
import '../bottom_navbar/bottom_nav_bar.dart';

class LoginController {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Future<void> signIn(BuildContext context) async {
    String phone = phoneController.text.trim();
    String password = passwordController.text.trim();

    if (phone.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter phone and password"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Show loader
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final result = await ApiService.loginCustomer(
      mobile: phone,
      password: password,
    );

    Navigator.pop(context); // Close loader

    debugPrint("🟢 Login API Result: $result");

    final apiMessage = result["message"] ?? "Something went wrong";

    if (result["success"]) {
      // Save customer data
      final prefs = await SharedPreferences.getInstance();
      final customerDataJson = jsonEncode(result["data"]);
      final authToken = result["token"];

      await prefs.setString("customer_data", customerDataJson);
      await prefs.setString("auth_token", authToken);

      // ✅ Log the saved SharedPreferences data
      debugPrint("✅ Saved to SharedPreferences:");
      debugPrint("customer_data: $customerDataJson");
      debugPrint("auth_token: $authToken");

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(apiMessage),
          backgroundColor: Colors.green,
        ),
      );

      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const BottomNavBar()),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(apiMessage),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

}
