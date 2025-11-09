import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'splash_controller.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SplashController(context);

    return Scaffold(
      backgroundColor: const Color(0xFF1B232A), // Background from Figma
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Orange "C"
            Text(
              "C",
              style: TextStyle(
                fontSize: 100.sp,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFFF5A3C), // Orange color
                fontFamily: "Roboto",
              ),
            ),

            SizedBox(height: 16.h),

            // White "LOGO"
            Text(
              "LOGO",
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
