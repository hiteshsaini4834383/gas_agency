import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../auth/login_screen.dart';
import '../auth/signup_screen.dart';
import 'onboarding_controller.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final PageController pageController = PageController();

    return ChangeNotifierProvider(
      create: (_) => OnboardingController(),
      child: Consumer<OnboardingController>(
        builder: (context, controller, _) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // PageView for swiping
                  Expanded(
                    child: PageView(
                      controller: pageController,
                      onPageChanged: controller.setPage,
                      children: const [
                        // First Page
                        OnboardingContent(
                          image: "assets/images/onboarding.png",
                          title: "Hassle-Free LPG Refills",
                          subtitle:
                          "Order your gas cylinder in just a few taps. Track delivery status live and never miss your refill date again.",
                        ),
                        // Second Page
                        OnboardingContent(
                          image: "assets/images/map.png",
                          title: "Water, Groceries & More",
                          subtitle:
                          "From bottled water to daily essentials – shop everything you need with one simple app.",
                        ),
                        // Third Page
                        OnboardingContent(
                          image: "assets/images/onboarding.png",
                          title: "Safe. Reliable. Secure",
                          subtitle:
                          "Your payments are protected, agents are verified, and service is delivered right to your doorstep.",
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 25.h),

                  // Page Indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                          (index) => _dot(isActive: controller.currentPage == index),
                    ),
                  ),
                  SizedBox(height: 30.h),

                  // Create Account Button
                  // SizedBox(
                  //   width: double.infinity,
                  //   height: 50.h,
                  //   child: ElevatedButton(
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: const Color(0xFFFF6B3D),
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(30.r),
                  //       ),
                  //     ),
                  //     onPressed: () {
                  //       // TODO: Navigate to Sign Up
                  //     },
                  //     child: Text(
                  //       "Create Account",
                  //       style: TextStyle(
                  //         fontSize: 16.sp,
                  //         color: Colors.white,
                  //         fontWeight: FontWeight.w600,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // Padding(
                  //   padding: EdgeInsets.symmetric(horizontal: 20.w), // 👈 left & right padding
                  //   child: SizedBox(
                  //     width: double.infinity,
                  //     height: 50.h,
                  //     child: ElevatedButton(
                  //       style: ElevatedButton.styleFrom(
                  //         backgroundColor: const Color(0xFFE1DFDE),
                  //         shape: RoundedRectangleBorder(
                  //           borderRadius: BorderRadius.circular(30.r),
                  //         ),
                  //       ),
                  //       // onPressed: () {
                  //       //   // TODO: Navigate to Sign Up
                  //       // },
                  //       onPressed: () {
                  //         Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //             builder: (context) =>  SignUpScreen(),
                  //           ),
                  //         );
                  //       },
                  //
                  //       child: Text(
                  //         "Change Language",
                  //         style: TextStyle(
                  //           fontSize: 16.sp,
                  //           color: Colors.black,
                  //           fontWeight: FontWeight.w600,
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50.h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE1DFDE),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                            ),
                            builder: (context) {
                              return Padding(
                                padding: EdgeInsets.all(20.w),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Center(
                                      child: Text(
                                        "Select Language",
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 20.h),
                                    ListTile(
                                      leading: const Icon(Icons.language, color: Colors.orange),
                                      title: const Text("English"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Language changed to English"),
                                            backgroundColor: Colors.green,
                                          ),
                                        );
                                      },
                                    ),
                                    Divider(),
                                    ListTile(
                                      leading: const Icon(Icons.translate, color: Colors.orange),
                                      title: const Text("বাংলা (Bengali)"),
                                      onTap: () {
                                        Navigator.pop(context);
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Language changed to Bengali"),
                                            backgroundColor: Colors.green,
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(height: 40.h),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        child: Text(
                          "Change Language",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20.h),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w), // 👈 left & right padding
                    child: SizedBox(
                      width: double.infinity,
                      height: 50.h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B3D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                        // onPressed: () {
                        //   // TODO: Navigate to Sign Up
                        // },
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>  SignUpScreen(),
                            ),
                          );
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
                  ),

                  SizedBox(height: 15.h),

                  // Sign In Button
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50.h,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                          side: BorderSide(color: Colors.grey.shade400),
                        ),
                        // onPressed: () {
                        //   // TODO: Navigate to Sign In
                        // },
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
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
                  ),
                  SizedBox(height: 40.h),
                ],
              ),
            ),
          );
        },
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

// Reusable Onboarding Content Widget
class OnboardingContent extends StatelessWidget {
  final String image, title, subtitle;

  const OnboardingContent({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          // child: Container(
          //   width: double.infinity,
          //   color: const Color(0xFF545457),
          //   child: Center(
          //     child: Image.asset(
          //       image,
          //       fit: BoxFit.contain,
          //       width: 300.w,
          //     ),
          //   ),
          // ),
          child: Container(
            width: double.infinity,
            color: const Color(0xFF545457),
            child: Center(
              child: Image.asset(
                image,
                fit: BoxFit.fitWidth, // 👈 makes image fill the width
                width: double.infinity, // 👈 takes full parent width
              ),
            ),
          ),

        ),
        SizedBox(height: 20.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 12.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Text(
            subtitle,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:provider/provider.dart'; // 👈 Add this
//
// import 'onboarding_controller.dart';
//
// class OnboardingScreen extends StatelessWidget {
//   const OnboardingScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => OnboardingController(),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               // SizedBox(height: 40.h),
//
//               // Illustration with gray background
//               Expanded(
//                 child: Container(
//                   width: double.infinity, // match parent width
//                   color: const Color(0xFF545457),
//                   // background color
//                   child: Center(
//                     child: Image.asset(
//                       "assets/images/onboarding.png",
//                       fit: BoxFit.contain,
//                       width: 300.w,
//                     ),
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 20.h),
//               // Title
//               Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 20.w),
//                 child: Column(
//
//                   children: [
//                     Text(
//                       "Hassle-Free LPG Refills",
//                       style: TextStyle(
//                         fontSize: 22.sp,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black,
//                       ),
//                       textAlign: TextAlign.center,
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 12.h),
//
//               // Subtitle
//               Text(
//                 "Order your gas cylinder in just a few taps. Track delivery status live and never miss your refill date again.",
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   color: Colors.grey[600],
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 25.h),
//
//               // Page Indicators
//               Consumer<OnboardingController>(
//                 builder: (context, controller, _) {
//                   return Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       _dot(isActive: controller.currentPage == 0),
//                       _dot(isActive: controller.currentPage == 1),
//                       _dot(isActive: controller.currentPage == 2),
//                     ],
//                   );
//                 },
//               ),
//               SizedBox(height: 30.h),
//
//               // Create Account Button
//               SizedBox(
//                 width: double.infinity,
//                 height: 50.h,
//                 child: ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color(0xFFFF6B3D),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30.r),
//                     ),
//                   ),
//                   onPressed: () {
//                     // TODO: Navigate to Sign Up
//                   },
//                   child: Text(
//                     "Create Account",
//                     style: TextStyle(
//                       fontSize: 16.sp,
//                       color: Colors.white,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 15.h),
//
//               // Sign In Button
//               SizedBox(
//                 width: double.infinity,
//                 height: 50.h,
//                 child: OutlinedButton(
//                   style: OutlinedButton.styleFrom(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(30.r),
//                     ),
//                     side: BorderSide(color: Colors.grey.shade400),
//                   ),
//                   onPressed: () {
//                     // TODO: Navigate to Sign In
//                   },
//                   child: Text(
//                     "Sign In",
//                     style: TextStyle(
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 40.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Page Indicator Dot
//   Widget _dot({bool isActive = false}) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 4.w),
//       width: isActive ? 10.w : 8.w,
//       height: isActive ? 10.w : 8.w,
//       decoration: BoxDecoration(
//         color: isActive ? Colors.black : Colors.grey[300],
//         shape: BoxShape.circle,
//       ),
//     );
//   }
// }
