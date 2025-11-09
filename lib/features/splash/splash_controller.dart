// import 'dart:async';
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../onboarding/onboarding_screen.dart';
// import '../bottom_navbar/bottom_nav_bar.dart'; // 👈 import your BottomNavBar screen
//
// class SplashController {
//   final BuildContext context;
//
//   SplashController(this.context) {
//     _startDelay();
//   }
//
//   void _startDelay() {
//     Timer(const Duration(seconds: 3), _goNext);
//   }
//
//   Future<void> _goNext() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedData = prefs.getString("customer_data");
//     final authToken = prefs.getString("auth_token");
//
//     // ✅ Print what we found
//     debugPrint("🟩 Checking saved data in SharedPreferences...");
//     debugPrint("customer_data: $savedData");
//     debugPrint("auth_token: $authToken");
//
//     if (savedData != null && authToken != null && authToken.isNotEmpty) {
//       // ✅ User already logged in, go directly to BottomNavBar
//       debugPrint("✅ Existing login found, navigating to BottomNavBar...");
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const BottomNavBar()),
//       );
//     } else {
//       // ❌ No login data found, go to onboarding
//       debugPrint("⚠️ No saved login found, navigating to OnboardingScreen...");
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const OnboardingScreen()),
//       );
//     }
//   }
// }

import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart'; // Add this import

import '../onboarding/onboarding_screen.dart';
import '../bottom_navbar/bottom_nav_bar.dart'; // 👈 import your BottomNavBar screen

class SplashController {
  final BuildContext context;

  SplashController(this.context) {
    _startDelay();
  }

  void _startDelay() {
    Timer(const Duration(seconds: 3), _goNext);
  }

  Future<void> _goNext() async {
    final prefs = await SharedPreferences.getInstance();
    final savedData = prefs.getString("customer_data");
    final authToken = prefs.getString("auth_token");

    // ✅ Print what we found
    debugPrint("🟩 Checking saved data in SharedPreferences...");
    debugPrint("customer_data: $savedData");
    debugPrint("auth_token: $authToken");

    // Request permissions
    await _requestPermissions();

    if (savedData != null && authToken != null && authToken.isNotEmpty) {
      // ✅ User already logged in, go directly to BottomNavBar
      debugPrint("✅ Existing login found, navigating to BottomNavBar...");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BottomNavBar()),
      );
    } else {
      // ❌ No login data found, go to onboarding
      debugPrint("⚠️ No saved login found, navigating to OnboardingScreen...");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    }
  }

  // Request all necessary permissions
  Future<void> _requestPermissions() async {
    debugPrint("🔐 Requesting permissions...");

    // Request notification permissions
    await _requestNotificationPermission();

    // Request location permissions
    await _requestLocationPermissions();
  }

  // Request notification permission
  Future<void> _requestNotificationPermission() async {
    try {
      final status = await Permission.notification.status;

      if (status.isDenied || status.isPermanentlyDenied) {
        debugPrint("📱 Requesting notification permission...");
        final result = await Permission.notification.request();

        if (result.isGranted) {
          debugPrint("✅ Notification permission granted");
        } else if (result.isPermanentlyDenied) {
          debugPrint("❌ Notification permission permanently denied");
          _showPermissionDialog(
            "Notification Permission",
            "Notification permission is permanently denied. Please enable it from app settings.",
          );
        } else {
          debugPrint("⚠️ Notification permission denied");
        }
      } else if (status.isGranted) {
        debugPrint("✅ Notification permission already granted");
      }
    } catch (e) {
      debugPrint("❌ Error requesting notification permission: $e");
    }
  }

  // Request location permissions (both read and write)
  Future<void> _requestLocationPermissions() async {
    try {
      // Request location permission (read)
      final locationStatus = await Permission.location.status;

      if (locationStatus.isDenied || locationStatus.isPermanentlyDenied) {
        debugPrint("📍 Requesting location permission...");
        final locationResult = await Permission.location.request();

        if (locationResult.isGranted) {
          debugPrint("✅ Location permission granted");
        } else if (locationResult.isPermanentlyDenied) {
          debugPrint("❌ Location permission permanently denied");
          _showPermissionDialog(
            "Location Permission",
            "Location permission is permanently denied. Please enable it from app settings.",
          );
        } else {
          debugPrint("⚠️ Location permission denied");
        }
      } else if (locationStatus.isGranted) {
        debugPrint("✅ Location permission already granted");
      }

      // Request location always permission (for background location if needed)
      final locationAlwaysStatus = await Permission.locationAlways.status;

      if (locationAlwaysStatus.isDenied) {
        debugPrint("📍 Requesting location always permission...");
        final locationAlwaysResult = await Permission.locationAlways.request();

        if (locationAlwaysResult.isGranted) {
          debugPrint("✅ Location always permission granted");
        } else {
          debugPrint("⚠️ Location always permission denied");
        }
      } else if (locationAlwaysStatus.isGranted) {
        debugPrint("✅ Location always permission already granted");
      }

      // Request storage permission (write)
      final storageStatus = await Permission.storage.status;

      if (storageStatus.isDenied || storageStatus.isPermanentlyDenied) {
        debugPrint("💾 Requesting storage permission...");
        final storageResult = await Permission.storage.request();

        if (storageResult.isGranted) {
          debugPrint("✅ Storage permission granted");
        } else if (storageResult.isPermanentlyDenied) {
          debugPrint("❌ Storage permission permanently denied");
          _showPermissionDialog(
            "Storage Permission",
            "Storage permission is permanently denied. Please enable it from app settings.",
          );
        } else {
          debugPrint("⚠️ Storage permission denied");
        }
      } else if (storageStatus.isGranted) {
        debugPrint("✅ Storage permission already granted");
      }

    } catch (e) {
      debugPrint("❌ Error requesting location permissions: $e");
    }
  }

  // Show dialog to guide user to app settings when permission is permanently denied
  void _showPermissionDialog(String title, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Settings'),
              onPressed: () {
                Navigator.of(context).pop();
                openAppSettings();
              },
            ),
          ],
        );
      },
    );
  }
}