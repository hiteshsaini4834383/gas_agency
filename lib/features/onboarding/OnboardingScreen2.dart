import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'onboarding_controller.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingController(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Top Illustration with gray background (tilted image like screenshot)
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: const Color(0xFFEFEFEF),
                  child: Center(
                    child: Transform.rotate(
                      angle: -0.1, // tilt the image a bit
                      child: Image.asset(
                        "assets/images/map.png", // replace with your actual 2nd screen image
                        fit: BoxFit.contain,
                        width: 300.w,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20.h),

              // Title
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  children: [
                    Text(
                      "Safe. Reliable. Secure",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),

              // Subtitle
              Text(
                "Your payments are protected, agents are verified, and service is delivered right to your doorstep.",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 25.h),

              // Page Indicators
              Consumer<OnboardingController>(
                builder: (context, controller, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _dot(isActive: controller.currentPage == 0),
                      _dot(isActive: controller.currentPage == 1),
                      _dot(isActive: controller.currentPage == 2),
                    ],
                  );
                },
              ),
              SizedBox(height: 30.h),

              // Create Account Button
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6B3D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                  onPressed: () {
                    // TODO: Navigate to Sign Up
                  },
                  child: Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 15.h),

              // Sign In Button
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                    side: BorderSide(color: Colors.grey.shade400),
                  ),
                  onPressed: () {
                    // TODO: Navigate to Sign In
                  },
                  child: Text(
                    "Sign In",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  // Page Indicator Dot
  Widget _dot({bool isActive = false}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      width: isActive ? 10.w : 8.w,
      height: isActive ? 10.w : 8.w,
      decoration: BoxDecoration(
        color: isActive ? Colors.black : Colors.grey[300],
        shape: BoxShape.circle,
      ),
    );
  }
}
