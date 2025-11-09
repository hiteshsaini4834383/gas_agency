// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:get/get.dart';
// //
// // class OrderSuccessScreen extends StatelessWidget {
// //   const OrderSuccessScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: SafeArea(
// //         child: Center(
// //           child: Padding(
// //             padding: EdgeInsets.symmetric(horizontal: 20.w),
// //             child: Column(
// //               mainAxisAlignment: MainAxisAlignment.center,
// //               children: [
// //                 // ✅ Success Circle Animation / Icon
// //                 Container(
// //                   width: 130.w,
// //                   height: 130.h,
// //                   decoration: BoxDecoration(
// //                     color: const Color(0xFFE8F9EE),
// //                     shape: BoxShape.circle,
// //                   ),
// //                   child: Center(
// //                     child: Container(
// //                       width: 90.w,
// //                       height: 90.h,
// //                       decoration: BoxDecoration(
// //                         color: const Color(0xFF22C55E),
// //                         shape: BoxShape.circle,
// //                       ),
// //                       child: Icon(
// //                         Icons.check,
// //                         color: Colors.white,
// //                         size: 50.sp,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //
// //                 SizedBox(height: 40.h),
// //
// //                 // ✅ Order Placed Text
// //                 Text(
// //                   "Order Placed",
// //                   style: TextStyle(
// //                     fontSize: 22.sp,
// //                     fontWeight: FontWeight.w700,
// //                     color: Colors.black,
// //                   ),
// //                 ),
// //
// //                 SizedBox(height: 10.h),
// //
// //                 // ✅ You saved ₹896
// //                 Text(
// //                   "You saved ₹896",
// //                   style: TextStyle(
// //                     fontSize: 16.sp,
// //                     fontWeight: FontWeight.w500,
// //                     color: const Color(0xFF16A34A),
// //                   ),
// //                 ),
// //
// //                 SizedBox(height: 40.h),
// //
// //                 // ✅ Scratch offer box
// //                 Container(
// //                   width: double.infinity,
// //                   padding:
// //                   EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
// //                   decoration: BoxDecoration(
// //                     color: const Color(0xFFE8F9EE),
// //                     borderRadius: BorderRadius.circular(12.r),
// //                   ),
// //                   child: Row(
// //                     mainAxisAlignment: MainAxisAlignment.center,
// //                     children: [
// //                       Container(
// //                         width: 24.w,
// //                         height: 24.h,
// //                         decoration: const BoxDecoration(
// //                           color: Colors.amber,
// //                           shape: BoxShape.circle,
// //                         ),
// //                         child: const Icon(
// //                           Icons.card_giftcard,
// //                           color: Colors.white,
// //                           size: 16,
// //                         ),
// //                       ),
// //                       SizedBox(width: 10.w),
// //                       Text(
// //                         "Scratch for iPhone 16 chance!",
// //                         style: TextStyle(
// //                           fontSize: 15.sp,
// //                           color: Colors.black,
// //                           fontWeight: FontWeight.w500,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //
// //                 SizedBox(height: 80.h),
// //
// //                 // ✅ Continue button (optional)
// //                 SizedBox(
// //                   width: double.infinity,
// //                   height: 48.h,
// //                   child: ElevatedButton(
// //                     onPressed: () {
// //                       Get.back(); // Navigate back or home
// //                     },
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: const Color(0xFF22C55E),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8.r),
// //                       ),
// //                     ),
// //                     child: Text(
// //                       "Continue Shopping",
// //                       style: TextStyle(
// //                         fontSize: 15.sp,
// //                         color: Colors.white,
// //                         fontWeight: FontWeight.w600,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
//
// class OrderSuccessScreen extends StatelessWidget {
//   const OrderSuccessScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       // ✅ When back pressed, close the screen (don’t go anywhere)
//       onWillPop: () async {
//         Get.back(closeOverlays: true);
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Stack(
//             children: [
//               // ✅ Main content
//               Center(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 20.w),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // ✅ Success Circle
//                       Container(
//                         width: 130.w,
//                         height: 130.h,
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFE8F9EE),
//                           shape: BoxShape.circle,
//                         ),
//                         child: Center(
//                           child: Container(
//                             width: 90.w,
//                             height: 90.h,
//                             decoration: BoxDecoration(
//                               color: const Color(0xFF22C55E),
//                               shape: BoxShape.circle,
//                             ),
//                             child: Icon(
//                               Icons.check,
//                               color: Colors.white,
//                               size: 50.sp,
//                             ),
//                           ),
//                         ),
//                       ),
//
//                       SizedBox(height: 40.h),
//
//                       // ✅ Order Placed text
//                       Text(
//                         "Order Placed",
//                         style: TextStyle(
//                           fontSize: 22.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//
//                       SizedBox(height: 10.h),
//
//                       // ✅ You saved
//                       Text(
//                         "You saved ₹896",
//                         style: TextStyle(
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w500,
//                           color: const Color(0xFF16A34A),
//                         ),
//                       ),
//
//                       SizedBox(height: 40.h),
//
//                       // ✅ Scratch offer
//                       Container(
//                         width: double.infinity,
//                         padding: EdgeInsets.symmetric(
//                             horizontal: 14.w, vertical: 14.h),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFE8F9EE),
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                               width: 24.w,
//                               height: 24.h,
//                               decoration: const BoxDecoration(
//                                 color: Colors.amber,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: const Icon(
//                                 Icons.card_giftcard,
//                                 color: Colors.white,
//                                 size: 16,
//                               ),
//                             ),
//                             SizedBox(width: 10.w),
//                             Text(
//                               "Scratch for iPhone 16 chance!",
//                               style: TextStyle(
//                                 fontSize: 15.sp,
//                                 color: Colors.black,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//
//                       SizedBox(height: 80.h),
//
//                       // ✅ Continue button (close screen)
//                       SizedBox(
//                         width: double.infinity,
//                         height: 48.h,
//                         child: ElevatedButton(
//                           onPressed: () {
//                             Get.back(closeOverlays: true);
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: const Color(0xFF22C55E),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8.r),
//                             ),
//                           ),
//                           child: Text(
//                             "Go Back",
//                             style: TextStyle(
//                               fontSize: 15.sp,
//                               color: Colors.white,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//
//               // ✅ Top-left back icon (also just closes this screen)
//               Positioned(
//                 top: 10.h,
//                 left: 10.w,
//                 child: IconButton(
//                   icon: Icon(Icons.arrow_back, size: 24.sp, color: Colors.black),
//                   onPressed: () {
//                     Get.back(closeOverlays: true);
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// <-- adjust the import path to where BottomNavBar is in your project
// import 'package:gas_agency/features/common/bottom_nav_bar.dart';

import '../bottom_navbar/bottom_nav_bar.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  void _goToMainScreen() {
    // Replace navigation stack and open BottomNavBar at Home (index 0)
    Get.offAll(() => const BottomNavBar());
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // When system back pressed -> go to main screen and clear stack
      onWillPop: () async {
        _goToMainScreen();
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              // Main content
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Success Circle
                      Container(
                        width: 130.w,
                        height: 130.h,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F9EE),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: 90.w,
                            height: 90.h,
                            decoration: BoxDecoration(
                              color: const Color(0xFF22C55E),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 50.sp,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 40.h),

                      // Order Placed text
                      Text(
                        "Order Placed",
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),

                      SizedBox(height: 10.h),

                      // You saved
                      Text(
                        "Successfully",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF16A34A),
                        ),
                      ),

                      SizedBox(height: 40.h),

                      // Scratch offer
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                            horizontal: 14.w, vertical: 14.h),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F9EE),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Container(
                            //   width: 24.w,
                            //   height: 24.h,
                            //   decoration: const BoxDecoration(
                            //     color: Colors.amber,
                            //     shape: BoxShape.circle,
                            //   ),
                            //   child: const Icon(
                            //     Icons.card_giftcard,
                            //     color: Colors.white,
                            //     size: 16,
                            //   ),
                            // ),
                            SizedBox(width: 10.w),
                            Text(
                              "🎉 Thank You for Your Purchase!",
                              style: TextStyle(
                                fontSize: 15.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 80.h),

                      // // Go Back (navigates to main screen)
                      // SizedBox(
                      //   width: double.infinity,
                      //   height: 48.h,
                      //   child: ElevatedButton(
                      //     onPressed: _goToMainScreen,
                      //     style: ElevatedButton.styleFrom(
                      //       backgroundColor: const Color(0xFF22C55E),
                      //       shape: RoundedRectangleBorder(
                      //         borderRadius: BorderRadius.circular(8.r),
                      //       ),
                      //     ),
                      //     child: Text(
                      //       "Go Back",
                      //       style: TextStyle(
                      //         fontSize: 15.sp,
                      //         color: Colors.white,
                      //         fontWeight: FontWeight.w600,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // Go Back (navigates to main screen)
                      SizedBox(
                        width: double.infinity,
                        height: 48.h,
                        child: ElevatedButton(
                          onPressed: _goToMainScreen,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF22C55E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.r), // Fully rounded button
                            ),
                            elevation: 3, // subtle shadow for better look
                          ),
                          child: Text(
                            "Go Back",
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                ),
              ),

              // Top-left back icon (also goes to main screen)
              Positioned(
                top: 10.h,
                left: 10.w,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, size: 24.sp, color: Colors.black),
                  onPressed: _goToMainScreen,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
