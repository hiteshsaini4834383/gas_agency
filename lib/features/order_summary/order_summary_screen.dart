// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'order_summary_controller.dart';
//
// class OrderSummaryScreen extends StatelessWidget {
//   final OrderSummaryController ctrl = Get.put(OrderSummaryController());
//
//   OrderSummaryScreen({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           "Order Summary",
//           style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
//         ),
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back_ios, size: 18.sp),
//           onPressed: () => Get.back(),
//         ),
//         elevation: 0,
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black,
//       ),
//
//       body: SingleChildScrollView(
//         padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _stepperWidget(),
//             SizedBox(height: 10.h),
//             _addressCard(),
//             SizedBox(height: 10.h),
//             ...ctrl.products.map((product) => _productCard(product)).toList(),
//             SizedBox(height: 10.h),
//             _gstSection(),
//             SizedBox(height: 10.h),
//             // _openBoxDeliverySection(),
//             SizedBox(height: 10.h),
//             _priceDetailsSection(), // ✅ Added section
//             SizedBox(height: 40.h),
//             // _donationSection(),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _stepperWidget() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         _stepCircle("1", true),
//         _stepLine(),
//         _stepCircle("2", true),
//         _stepLine(),
//         _stepCircle("3", false),
//       ],
//     );
//   }
//
//   Widget _stepCircle(String text, bool isActive) {
//     return Container(
//       width: 28.w,
//       height: 28.w,
//       alignment: Alignment.center,
//       decoration: BoxDecoration(
//         color: isActive ? Colors.blue : Colors.white,
//         border: Border.all(color: Colors.blue, width: 2),
//         shape: BoxShape.circle,
//       ),
//       child: Text(
//         text,
//         style: TextStyle(
//           color: isActive ? Colors.white : Colors.blue,
//           fontWeight: FontWeight.bold,
//           fontSize: 13.sp,
//         ),
//       ),
//     );
//   }
//
//   Widget _stepLine() {
//     return Container(
//       width: 40.w,
//       height: 2.h,
//       color: Colors.blue,
//     );
//   }
//
//   Widget _addressCard() {
//     return Container(
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10.r),
//         boxShadow: [
//           BoxShadow(
//               color: Colors.grey.shade200, blurRadius: 4.r, spreadRadius: 1)
//         ],
//       ),
//       child: Obx(() => Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Text("Deliver to: ",
//                   style: TextStyle(
//                       fontSize: 14.sp, fontWeight: FontWeight.w600)),
//               Expanded(
//                 child: Text(
//                   ctrl.addressName.value,
//                   style: TextStyle(fontSize: 14.sp, color: Colors.black),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//               SizedBox(width: 4.w),
//               Container(
//                 padding:
//                 EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
//                 decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     borderRadius: BorderRadius.circular(4.r)),
//                 child: Text("HOME",
//                     style:
//                     TextStyle(fontSize: 11.sp, color: Colors.black)),
//               ),
//               SizedBox(width: 6.w),
//               Text(
//                 "Change",
//                 style: TextStyle(
//                     color: Colors.blue,
//                     fontSize: 13.sp,
//                     fontWeight: FontWeight.w600),
//               ),
//             ],
//           ),
//           SizedBox(height: 6.h),
//           Text(
//             ctrl.addressDetails.value,
//             style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700),
//           ),
//           SizedBox(height: 4.h),
//           Text(
//             ctrl.phoneNumber.value,
//             style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700),
//           ),
//         ],
//       )),
//     );
//   }
//
//   Widget _productCard(Map<String, dynamic> product) {
//     return Container(
//       margin: EdgeInsets.only(top: 10.h),
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10.r),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               // ✅ Safe image with fallback
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(8.r),
//                 child: Image.network(
//                   product["image"],
//                   height: 70.h,
//                   width: 70.w,
//                   fit: BoxFit.cover,
//                   errorBuilder: (context, error, stackTrace) => Container(
//                     height: 70.h,
//                     width: 70.w,
//                     color: Colors.grey.shade200,
//                     child: const Icon(Icons.broken_image, color: Colors.grey),
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10.w),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(product["title"],
//                         style: TextStyle(
//                             fontSize: 14.sp, fontWeight: FontWeight.w500)),
//                     SizedBox(height: 4.h),
//                     Text(product["details"],
//                         style: TextStyle(
//                             fontSize: 12.sp, color: Colors.grey.shade600)),
//                     SizedBox(height: 4.h),
//                     Row(
//                       children: [
//                         Text("Qty: 1",
//                             style: TextStyle(
//                                 fontSize: 13.sp,
//                                 color: Colors.grey.shade700)),
//                         const Spacer(),
//                         Text(
//                           product["price"],
//                           style: TextStyle(
//                               fontSize: 14.sp,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 4.h),
//           Text("Delivery by ${product["delivery"]}",
//               style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
//         ],
//       ),
//     );
//   }
//
//   Widget _gstSection() {
//     return Container(
//       padding: EdgeInsets.all(10.w),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(10.r),
//       ),
//       child: Row(
//         children: [
//           Checkbox(value: false, onChanged: (v) {}),
//           Text("GST Invoice not available",
//               style:
//               TextStyle(fontSize: 13.sp, color: Colors.grey.shade700)),
//         ],
//       ),
//     );
//   }
//
//   Widget _openBoxDeliverySection() {
//     return Container(
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10.r),
//         color: Colors.orange.shade50,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.verified_user, color: Colors.orange, size: 20.sp),
//               SizedBox(width: 8.w),
//               Expanded(
//                 child: Text("Rest assured with Open Box Delivery",
//                     style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black)),
//               ),
//             ],
//           ),
//           SizedBox(height: 6.h),
//           Text(
//             "Delivery agent will open the package so you can check for correct product, damage or missing items. Share OTP to accept delivery.",
//             style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade700),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _donationSection() {
//     return Container(
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10.r),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Donate to Flipkart Foundation",
//               style:
//               TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
//           SizedBox(height: 4.h),
//           Text("Support transformative social work in India",
//               style:
//               TextStyle(fontSize: 12.sp, color: Colors.grey.shade700)),
//           SizedBox(height: 10.h),
//           // ✅ Fix overflow with horizontal scroll
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: [10, 20, 50, 100]
//                   .map(
//                     (e) => Container(
//                   margin: EdgeInsets.only(right: 8.w),
//                   padding: EdgeInsets.symmetric(
//                       horizontal: 20.w, vertical: 8.h),
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(20.r),
//                     border: Border.all(color: Colors.grey.shade300),
//                   ),
//                   child: Text(
//                     "₹$e",
//                     style: TextStyle(
//                         fontSize: 13.sp, color: Colors.black87),
//                   ),
//                 ),
//               )
//                   .toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // ----------------------------------------------------
//   // Price Details Section
//   // ----------------------------------------------------
//   Widget _priceDetailsSection() {
//     return Container(
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(10.r),
//         border: Border.all(color: Colors.grey.shade300),
//         color: Colors.white,
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Price Details",
//               style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
//           Divider(color: Colors.grey.shade300, height: 12.h),
//           _priceRow("Price (2 items)", "₹1,02,100"),
//           _priceRow("Discount", "- ₹5,821", color: Colors.green),
//           _priceRow("Protect Promise Fee", "₹149"),
//           Divider(color: Colors.grey.shade300, height: 12.h),
//           _priceRow("Total Amount", "₹96,428",
//               isBold: true, fontSize: 15.sp),
//           SizedBox(height: 6.h),
//           Container(
//             padding: EdgeInsets.all(8.w),
//             decoration: BoxDecoration(
//               color: Colors.green.shade50,
//               borderRadius: BorderRadius.circular(6.r),
//             ),
//             child: Row(
//               children: [
//                 Icon(Icons.percent, color: Colors.green, size: 18.sp),
//                 SizedBox(width: 6.w),
//                 Expanded(
//                   child: Text(
//                     "You'll save ₹5,672 on this order!",
//                     style: TextStyle(
//                         color: Colors.green,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 13.sp),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _priceRow(String title, String value,
//       {bool isBold = false, double? fontSize, Color? color}) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 4.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(title,
//               style: TextStyle(
//                   fontSize: fontSize ?? 13.sp,
//                   color: Colors.grey.shade800,
//                   fontWeight:
//                   isBold ? FontWeight.w600 : FontWeight.normal)),
//           Text(value,
//               style: TextStyle(
//                   fontSize: fontSize ?? 13.sp,
//                   fontWeight:
//                   isBold ? FontWeight.w600 : FontWeight.normal,
//                   color: color ?? Colors.black)),
//         ],
//       ),
//     );
//   }
//
//   // ----------------------------------------------------
//   // Continue Button Bottom Bar
//   // ----------------------------------------------------
//   Widget _bottomContinueBar() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         boxShadow: [
//           BoxShadow(
//               color: Colors.grey.shade300,
//               offset: const Offset(0, -1),
//               blurRadius: 4)
//         ],
//       ),
//       child: Row(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("₹96,428",
//                   style: TextStyle(
//                       fontSize: 16.sp, fontWeight: FontWeight.w700)),
//               Text("₹1,02,100",
//                   style: TextStyle(
//                       fontSize: 12.sp,
//                       color: Colors.grey,
//                       decoration: TextDecoration.lineThrough)),
//             ],
//           ),
//           const Spacer(),
//           SizedBox(
//             width: 150.w,
//             height: 44.h,
//             child: ElevatedButton(
//               onPressed: () {
//                 Get.snackbar("Continue", "Proceeding to payment...",
//                     backgroundColor: Colors.black87,
//                     colorText: Colors.white);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.amber,
//                 shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8.r)),
//               ),
//               child: Text("Continue",
//                   style: TextStyle(
//                       fontSize: 15.sp,
//                       color: Colors.black,
//                       fontWeight: FontWeight.w600)),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'order_success_screen.dart';
import 'order_summary_controller.dart';

class OrderSummaryScreen extends StatelessWidget {
  final String productType;
  final int agentId; // ✅ Add this
  final OrderSummaryController ctrl = Get.put(OrderSummaryController());

  OrderSummaryScreen({Key? key, required this.productType,  required this.agentId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // ctrl.loadCheckoutData(productType); // Load API data
    // ✅ Pass agent ID to loadCheckoutData
    ctrl.loadCheckoutData(productType, passedAgentId: agentId);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Order Summary",
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 18.sp),
          onPressed: () => Get.back(),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),

      // ✅ Observe controller state
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: Colors.blue));
        }

        if (ctrl.products.isEmpty) {
          return const Center(child: Text("No products found."));
        }

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _stepperWidget(),
              SizedBox(height: 10.h),
              _addressCard(),
              SizedBox(height: 10.h),
              ...ctrl.products.map((product) => _productCard(product)).toList(),
              SizedBox(height: 10.h),
              _gstSection(),
              SizedBox(height: 10.h),
              _priceDetailsSection(),
              SizedBox(height: 40.h),
            ],
          ),
        );
      }),

      bottomNavigationBar: _bottomContinueBar(),

    );
  }

  Widget _stepperWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _stepCircle("1", true),
        _stepLine(),
        _stepCircle("2", true),
        _stepLine(),
        _stepCircle("3", false),
      ],
    );
  }

  Widget _stepCircle(String text, bool isActive) {
    return Container(
      width: 28.w,
      height: 28.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? Colors.blue : Colors.white,
        border: Border.all(color: Colors.blue, width: 2),
        shape: BoxShape.circle,
      ),
      child: Text(text,
          style: TextStyle(
              color: isActive ? Colors.white : Colors.blue,
              fontWeight: FontWeight.bold,
              fontSize: 13.sp)),
    );
  }

  Widget _stepLine() =>
      Container(width: 40.w, height: 2.h, color: Colors.blue);
  Widget _addressCard() {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 4.r)],
      ),
      child: Obx(() {
        // 🧠 Build dynamic strings safely
        final name = ctrl.addressName.value.isNotEmpty
            ? ctrl.addressName.value
            : "No Name";
        final address = ctrl.addressDetails.value.isNotEmpty
            ? ctrl.addressDetails.value
            : "No address available";
        final phone = ctrl.phoneNumber.value.isNotEmpty
            ? ctrl.phoneNumber.value
            : "No phone number";

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Deliver to: ",
                  style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
                ),
                Expanded(
                  child: Text(
                    name,
                    style: TextStyle(fontSize: 14.sp, color: Colors.black),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    // 🔹 Future use: navigate to address selection screen
                    Get.snackbar("Change Address", "Feature coming soon!",
                        backgroundColor: Colors.black87,
                        colorText: Colors.white);
                  },
                  child: Text(
                    "Change",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Text(
              address,
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700),
            ),
            SizedBox(height: 6.h),
            Row(
              children: [
                Icon(Icons.phone, size: 15.sp, color: Colors.grey.shade600),
                SizedBox(width: 4.w),
                Text(
                  phone,
                  style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700),
                ),
              ],
            ),
          ],
        );
      }),
    );
  }

  // Widget _addressCard() {
  //   return Container(
  //     padding: EdgeInsets.all(12.w),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(10.r),
  //       boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 4.r)],
  //     ),
  //     child: Obx(() => Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         Row(
  //           children: [
  //             Text("Deliver to: ",
  //                 style: TextStyle(
  //                     fontSize: 14.sp, fontWeight: FontWeight.w600)),
  //             Expanded(
  //               child: Text(ctrl.addressName.value,
  //                   style: TextStyle(fontSize: 14.sp, color: Colors.black),
  //                   overflow: TextOverflow.ellipsis),
  //             ),
  //             const Spacer(),
  //             Text("Change",
  //                 style: TextStyle(
  //                     color: Colors.blue,
  //                     fontSize: 13.sp,
  //                     fontWeight: FontWeight.w600)),
  //           ],
  //         ),
  //         SizedBox(height: 6.h),
  //         Text(ctrl.addressDetails.value,
  //             style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700)),
  //         SizedBox(height: 4.h),
  //         Text(ctrl.phoneNumber.value,
  //             style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700)),
  //       ],
  //     )),
  //   );
  // }

  // Widget _productCard(Map<String, dynamic> product) {
  //   return Container(
  //     margin: EdgeInsets.only(top: 10.h),
  //     padding: EdgeInsets.all(12.w),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(10.r),
  //       border: Border.all(color: Colors.grey.shade200),
  //     ),
  //     child: Row(
  //       children: [
  //         ClipRRect(
  //           borderRadius: BorderRadius.circular(8.r),
  //           child: Image.network(
  //             product["image"],
  //             height: 70.h,
  //             width: 70.w,
  //             fit: BoxFit.cover,
  //             errorBuilder: (context, error, stackTrace) => Container(
  //               height: 70.h,
  //               width: 70.w,
  //               color: Colors.grey.shade200,
  //               child: const Icon(Icons.broken_image, color: Colors.grey),
  //             ),
  //           ),
  //         ),
  //         SizedBox(width: 10.w),
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(product["title"],
  //                   style: TextStyle(
  //                       fontSize: 14.sp, fontWeight: FontWeight.w500)),
  //               SizedBox(height: 4.h),
  //               Text(product["details"],
  //                   style:
  //                   TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
  //               SizedBox(height: 4.h),
  //               Row(
  //                 children: [
  //                   Text("Qty: 1",
  //                       style:
  //                       TextStyle(fontSize: 13.sp, color: Colors.grey.shade700)),
  //                   const Spacer(),
  //                   Text(product["price"],
  //                       style: TextStyle(
  //                           fontSize: 14.sp,
  //                           fontWeight: FontWeight.w600,
  //                           color: Colors.black)),
  //                 ],
  //               ),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _productCard(Map<String, dynamic> product) {
    return Container(
      margin: EdgeInsets.only(top: 10.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: Image.network(
              product["image"],
              height: 70.h,
              width: 70.w,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 70.h,
                width: 70.w,
                color: Colors.grey.shade200,
                child: const Icon(Icons.broken_image, color: Colors.grey),
              ),
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product["title"],
                    style: TextStyle(
                        fontSize: 14.sp, fontWeight: FontWeight.w500)),
                SizedBox(height: 4.h),
                Text(product["details"],
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey.shade600)),
                SizedBox(height: 4.h),
                Row(
                  children: [
                    Text(
                      "Qty: ${product["quantity"]}", // ✅ dynamic quantity
                      style:
                      TextStyle(fontSize: 13.sp, color: Colors.grey.shade700),
                    ),
                    const Spacer(),
                    Text(
                      product["price"],
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _gstSection() {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          Checkbox(value: false, onChanged: (v) {}),
          Text("GST Invoice not available",
              style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700)),
        ],
      ),
    );
  }

  Widget _priceDetailsSection() {
    return Obx(() => Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Price Details",
              style:
              TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
          Divider(color: Colors.grey.shade300, height: 12.h),
          _priceRow("Total Amount", "₹${ctrl.grandTotal.value}",
              isBold: true, fontSize: 15.sp),
        ],
      ),
    ));
  }

  Widget _priceRow(String title, String value,
      {bool isBold = false, double? fontSize}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: TextStyle(
                  fontSize: fontSize ?? 13.sp,
                  color: Colors.grey.shade800,
                  fontWeight:
                  isBold ? FontWeight.w600 : FontWeight.normal)),
          Text(value,
              style: TextStyle(
                  fontSize: fontSize ?? 13.sp,
                  fontWeight:
                  isBold ? FontWeight.w600 : FontWeight.normal,
                  color: Colors.black)),
        ],
      ),
    );
  }

  // Widget _bottomContinueBar() {
  //   return Container(
  //     padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       boxShadow: [
  //         BoxShadow(
  //             color: Colors.grey.shade300,
  //             offset: const Offset(0, -1),
  //             blurRadius: 4)
  //       ],
  //     ),
  //     child: Row(
  //       children: [
  //         Obx(() => Text("₹${ctrl.grandTotal.value.toStringAsFixed(2)}",
  //             style:
  //             TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700))),
  //         const Spacer(),
  //         SizedBox(
  //           width: 150.w,
  //           height: 44.h,
  //           child: ElevatedButton(
  //             onPressed: () {
  //               Get.snackbar("Continue", "Proceeding to payment...",
  //                   backgroundColor: Colors.black87,
  //                   colorText: Colors.white);
  //             },
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: Colors.amber,
  //               shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(8.r)),
  //             ),
  //             child: Text("Continue",
  //                 style: TextStyle(
  //                     fontSize: 15.sp,
  //                     color: Colors.black,
  //                     fontWeight: FontWeight.w600)),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  // Widget _bottomContinueBar() {
  //   return SafeArea(
  //     child: Container(
  //       padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.grey.shade300,
  //             offset: const Offset(0, -1),
  //             blurRadius: 4,
  //           ),
  //         ],
  //       ),
  //       child: Row(
  //         children: [
  //           Obx(() => Text(
  //             "₹${ctrl.grandTotal.value.toStringAsFixed(2)}",
  //             style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
  //           )),
  //           const Spacer(),
  //           SizedBox(
  //             width: 150.w,
  //             height: 44.h,
  //             child: ElevatedButton(
  //               onPressed: () {
  //                 Get.snackbar(
  //                   "Continue",
  //                   "Proceeding to payment...",
  //                   backgroundColor: Colors.black87,
  //                   colorText: Colors.white,
  //                 );
  //               },
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: Colors.amber,
  //                 shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(8.r),
  //                 ),
  //               ),
  //               child: Text(
  //                 "Continue",
  //                 style: TextStyle(
  //                   fontSize: 15.sp,
  //                   color: Colors.black,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
// Replace the _bottomContinueBar() method in your OrderSummaryScreen
  Widget _bottomContinueBar() {
    return SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              offset: const Offset(0, -1),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          children: [
            Obx(() => Text(
              "₹${ctrl.grandTotal.value.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            )),
            const Spacer(),
            Obx(() => SizedBox(
              width: 150.w,
              height: 44.h,
              child: ElevatedButton(
                onPressed: ctrl.isPlacingOrder.value
                    ? null
                    : () async {
                  // ✅ Validation checks before placing order
                  if (ctrl.saveAddressId.value == 0) {
                    Get.snackbar(
                      "Error",
                      "Please add delivery address.",
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                      snackPosition: SnackPosition.BOTTOM,
                      duration: const Duration(seconds: 2),
                    );
                    return;
                  }

                  if (ctrl.products.isEmpty) {
                    Get.snackbar(
                      "Error",
                      "No items found in cart.",
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                      snackPosition: SnackPosition.BOTTOM,
                      duration: const Duration(seconds: 2),
                    );
                    return;
                  }

                  if (ctrl.agentId.value == 0) {
                    Get.snackbar(
                      "Error",
                      "Agent not found. Please try again.",
                      backgroundColor: Colors.redAccent,
                      colorText: Colors.white,
                      snackPosition: SnackPosition.BOTTOM,
                      duration: const Duration(seconds: 2),
                    );
                    return;
                  }

                  // ✅ If everything is valid → Place order
                  await ctrl.placeOrder();
                  Get.offAll(() => const OrderSuccessScreen());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  disabledBackgroundColor: Colors.grey.shade400,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                child: ctrl.isPlacingOrder.value
                    ? SizedBox(
                  width: 20.w,
                  height: 20.h,
                  child: const CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : Text(
                  "Continue",
                  style: TextStyle(
                    fontSize: 15.sp,
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )),
          ],
        ),
      ),
    );
  }

  // Widget _bottomContinueBar() {
  //   return SafeArea(
  //     child: Container(
  //       padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         boxShadow: [
  //           BoxShadow(
  //             color: Colors.grey.shade300,
  //             offset: const Offset(0, -1),
  //             blurRadius: 4,
  //           ),
  //         ],
  //       ),
  //       child: Row(
  //         children: [
  //           Obx(() => Text(
  //             "₹${ctrl.grandTotal.value.toStringAsFixed(2)}",
  //             style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
  //           )),
  //           const Spacer(),
  //           Obx(() => SizedBox(
  //             width: 150.w,
  //             height: 44.h,
  //             child: ElevatedButton(
  //               onPressed: ctrl.isPlacingOrder.value
  //                   ? null
  //                   : () async {
  //                 await ctrl.placeOrder();
  //               },
  //               style: ElevatedButton.styleFrom(
  //                 backgroundColor: Colors.amber,
  //                 disabledBackgroundColor: Colors.grey.shade400,
  //                 shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(8.r),
  //                 ),
  //               ),
  //               child: ctrl.isPlacingOrder.value
  //                   ? SizedBox(
  //                 width: 20.w,
  //                 height: 20.h,
  //                 child: const CircularProgressIndicator(
  //                   color: Colors.white,
  //                   strokeWidth: 2,
  //                 ),
  //               )
  //                   : Text(
  //                 "Continue",
  //                 style: TextStyle(
  //                   fontSize: 15.sp,
  //                   color: Colors.black,
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             ),
  //           )),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}
