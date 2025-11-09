// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../orders/my_orders_controller.dart';
//
// class OrderDetailsScreen extends StatelessWidget {
//   final Order order;
//
//   const OrderDetailsScreen({Key? key, required this.order}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(MyOrdersController());
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Text(
//           "Order Details",
//           style: TextStyle(
//             fontSize: 16.sp,
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {},
//             child: Text(
//               "Help",
//               style: TextStyle(color: Colors.blue, fontSize: 14.sp),
//             ),
//           ),
//         ],
//       ),
//
//       body: Container(
//         color: Colors.white, // ✅ Keeps scroll area white always
//         child: SingleChildScrollView(
//           padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Product Section
//               _productCard(order),
//
//               SizedBox(height: 10.h),
//
//               // Delivery Status Card
//               _deliveryStatusCard(order),
//
//               SizedBox(height: 10.h),
//
//               // Rating Section
//               _ratingSection(),
//
//               SizedBox(height: 10.h),
//
//               // Offer Banner
//               _offerBanner(),
//
//               SizedBox(height: 15.h),
//
//               // "You may also like"
//               // _suggestionSection("You may also like..."),
//
//               SizedBox(height: 15.h),
//
//               // Delivery details
//               _deliveryDetails(),
//
//               SizedBox(height: 15.h),
//
//               // Price details
//               _priceDetails(),
//
//               SizedBox(height: 15.h),
//
//               // Order ID and bottom button
//               _orderIdSection(),
//               SizedBox(height: 30.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Product Card
//   Widget _productCard(Order order) {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Image.asset(order.image, height: 80.h, width: 80.w, fit: BoxFit.cover),
//           SizedBox(width: 10.w),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(order.name,
//                     style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
//                 SizedBox(height: 4.h),
//                 Text(order.category, style: TextStyle(color: Colors.grey, fontSize: 13.sp)),
//                 SizedBox(height: 6.h),
//                 Text("6 GB RAM • 256 GB ROM",
//                     style: TextStyle(color: Colors.grey.shade700, fontSize: 12.sp)),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Delivery Status Card
//   Widget _deliveryStatusCard(Order order) {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.check_circle, color: Colors.green, size: 22.sp),
//               SizedBox(width: 8.w),
//               Text("Delivered, Oct 15",
//                   style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       color: Colors.green,
//                       fontSize: 14.sp)),
//             ],
//           ),
//           SizedBox(height: 8.h),
//           LinearProgressIndicator(
//             value: 1,
//             color: Colors.green,
//             backgroundColor: Colors.grey.shade200,
//           ),
//           SizedBox(height: 6.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("Order Confirmed", style: TextStyle(fontSize: 12.sp)),
//               Text("Delivered", style: TextStyle(fontSize: 12.sp)),
//             ],
//           ),
//           SizedBox(height: 6.h),
//           Text("Order policy ended on Oct 22",
//               style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
//           SizedBox(height: 8.h),
//           Text("See all updates",
//               style: TextStyle(color: Colors.blue, fontSize: 13.sp)),
//         ],
//       ),
//     );
//   }
//
//   // Rating Section
//   Widget _ratingSection() {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Rate your experience", style: TextStyle(fontSize: 14.sp)),
//           SizedBox(height: 8.h),
//           Row(
//             children: List.generate(
//               5,
//                   (index) => Icon(Icons.star_border, color: Colors.grey, size: 28.sp),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Offer Banner
//   Widget _offerBanner() {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE8F4FF),
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.blue.shade100),
//       ),
//       child: Row(
//         children: [
//           const Icon(Icons.credit_card, color: Colors.blue),
//           SizedBox(width: 10.w),
//           Expanded(
//             child: Text("Flipkart Bajaj Finserv Insta EMI Card\nUp to ₹400 off",
//                 style: TextStyle(fontSize: 13.sp)),
//           ),
//           TextButton(
//               onPressed: () {},
//               child: Text("Apply Now", style: TextStyle(color: Colors.blue, fontSize: 12.sp))),
//         ],
//       ),
//     );
//   }
//
//   // Suggestion Section
//   Widget _suggestionSection(String title) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
//         SizedBox(height: 8.h),
//         SizedBox(
//           height: 160.h,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: 3,
//             itemBuilder: (context, index) {
//               return Container(
//                 width: 120.w,
//                 margin: EdgeInsets.only(right: 10.w),
//                 padding: EdgeInsets.all(8.r),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12.r),
//                   border: Border.all(color: Colors.grey.shade300),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       height: 80.h,
//                       width: double.infinity,
//                       color: Colors.grey.shade200,
//                       child: const Icon(Icons.image, size: 40),
//                     ),
//                     SizedBox(height: 6.h),
//                     Text("Product $index",
//                         style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w500)),
//                     SizedBox(height: 4.h),
//                     Text("₹299", style: TextStyle(color: Colors.green, fontSize: 13.sp)),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }
//
//   // Delivery Details
//   Widget _deliveryDetails() {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Delivery details",
//               style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
//           SizedBox(height: 6.h),
//           Text("Home, Village Chandseena pin 251201 Village Chandseena, Kairana",
//               style: TextStyle(fontSize: 13.sp)),
//           SizedBox(height: 4.h),
//           Text("Hitesh - 7895887593, 9105784644", style: TextStyle(fontSize: 13.sp)),
//         ],
//       ),
//     );
//   }
//
//   // Price Details
//   Widget _priceDetails() {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Price details",
//               style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
//           SizedBox(height: 6.h),
//           _priceRow("Listing price", "₹27,999"),
//           _priceRow("Special price", "₹22,999"),
//           _priceRow("Total fees", "₹79"),
//           Divider(height: 12.h),
//           _priceRow("Total amount", "₹23,078", bold: true),
//           SizedBox(height: 10.h),
//           Row(
//             children: [
//               const Icon(Icons.payments_outlined, size: 20, color: Colors.black54),
//               SizedBox(width: 6.w),
//               Text("Payment method: Cash on Delivery",
//                   style: TextStyle(fontSize: 13.sp, color: Colors.black87)),
//             ],
//           ),
//           SizedBox(height: 10.h),
//           OutlinedButton(
//             onPressed: () {},
//             child: Text("Download Invoice", style: TextStyle(fontSize: 13.sp)),
//           )
//         ],
//       ),
//     );
//   }
//
//   Widget _priceRow(String label, String value, {bool bold = false}) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 2.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label, style: TextStyle(fontSize: 13.sp)),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 13.sp,
//               fontWeight: bold ? FontWeight.bold : FontWeight.normal,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Order ID Section
//   Widget _orderIdSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("Order ID: OD3531749072510100", style: TextStyle(fontSize: 13.sp)),
//         SizedBox(height: 10.h),
//
//       ],
//     );
//   }
// }
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import '../orders/my_orders_controller.dart';
//
// class OrderDetailsScreen extends StatelessWidget {
//   final Order order;
//
//   const OrderDetailsScreen({Key? key, required this.order}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(MyOrdersController());
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Text(
//           "Order Details",
//           style: TextStyle(
//             fontSize: 16.sp,
//             color: Colors.black,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         centerTitle: true,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () {},
//             child: Text(
//               "Help",
//               style: TextStyle(color: Colors.blue, fontSize: 14.sp),
//             ),
//           ),
//         ],
//       ),
//
//       body: Container(
//         color: Colors.white,
//         child: SingleChildScrollView(
//           padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _productCard(order),
//               SizedBox(height: 10.h),
//               _deliveryStatusCard(order),
//               SizedBox(height: 10.h),
//               _ratingSection(),
//               SizedBox(height: 10.h),
//               // _offerBanner(),
//               // SizedBox(height: 15.h),
//               _deliveryDetails(),
//               SizedBox(height: 15.h),
//               _priceDetails(),
//               SizedBox(height: 15.h),
//               _orderIdSection(),
//               SizedBox(height: 30.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   // Product Card
//   // Widget _productCard(Order order) {
//   //   return Container(
//   //     padding: EdgeInsets.all(12.r),
//   //     decoration: BoxDecoration(
//   //       borderRadius: BorderRadius.circular(12.r),
//   //       border: Border.all(color: Colors.grey.shade300),
//   //     ),
//   //     child: Row(
//   //       crossAxisAlignment: CrossAxisAlignment.start,
//   //       children: [
//   //         Image.asset(order.image, height: 80.h, width: 80.w, fit: BoxFit.cover),
//   //         SizedBox(width: 10.w),
//   //         Expanded(
//   //           child: Column(
//   //             crossAxisAlignment: CrossAxisAlignment.start,
//   //             children: [
//   //               Text(order.name,
//   //                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15.sp)),
//   //               SizedBox(height: 4.h),
//   //               Text(order.category, style: TextStyle(color: Colors.grey, fontSize: 13.sp)),
//   //               SizedBox(height: 6.h),
//   //               Text("6 GB RAM • 256 GB ROM",
//   //                   style: TextStyle(color: Colors.grey.shade700, fontSize: 12.sp)),
//   //             ],
//   //           ),
//   //         ),
//   //       ],
//   //     ),
//   //   );
//   // }
//   Widget _productCard(Order order) {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//         color: Colors.white,
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8.r),
//             child: Image.asset(
//               order.image,
//               height: 80.h,
//               width: 80.w,
//               fit: BoxFit.cover,
//             ),
//           ),
//           SizedBox(width: 10.w),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   order.name,
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 15.sp,
//                   ),
//                 ),
//                 SizedBox(height: 4.h),
//                 Text(
//                   order.category,
//                   style: TextStyle(
//                     color: Colors.grey,
//                     fontSize: 13.sp,
//                   ),
//                 ),
//                 SizedBox(height: 6.h),
//
//                 // ✅ Replaced RAM/ROM with Quantity & Price
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       "Qty: ${order.quantity}",
//                       style: TextStyle(
//                         color: Colors.grey.shade700,
//                         fontSize: 12.sp,
//                       ),
//                     ),
//                     Text(
//                       "₹${order.price.toStringAsFixed(2)}",
//                       style: TextStyle(
//                         color: Colors.black87,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 13.sp,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Delivery Status
//   Widget _deliveryStatusCard(Order order) {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Icon(Icons.check_circle, color: Colors.green, size: 22.sp),
//               SizedBox(width: 8.w),
//               Text("Delivered, Oct 15",
//                   style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       color: Colors.green,
//                       fontSize: 14.sp)),
//             ],
//           ),
//           SizedBox(height: 8.h),
//           LinearProgressIndicator(
//             value: 1,
//             color: Colors.green,
//             backgroundColor: Colors.grey.shade200,
//           ),
//           SizedBox(height: 6.h),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("Order Confirmed", style: TextStyle(fontSize: 12.sp)),
//               Text("Delivered", style: TextStyle(fontSize: 12.sp)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Rating
//   Widget _ratingSection() {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Rate your experience", style: TextStyle(fontSize: 14.sp)),
//           SizedBox(height: 8.h),
//           Row(
//             children: List.generate(
//               5,
//                   (index) => Icon(Icons.star_border, color: Colors.grey, size: 28.sp),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//
//
//   // Delivery Info
//   Widget _deliveryDetails() {
//     return Container(
//       padding: EdgeInsets.all(12.r),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Delivery details",
//               style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
//           SizedBox(height: 6.h),
//           Text("Home, Village Chandseena pin 251201 Village Chandseena, Kairana",
//               style: TextStyle(fontSize: 13.sp)),
//           SizedBox(height: 4.h),
//           Text("Hitesh - 7895887593, 9105784644", style: TextStyle(fontSize: 13.sp)),
//         ],
//       ),
//     );
//   }
//
//
//
//   // Widget _priceDetails() {
//   //   // Product total amount (example)
//   //   double productAmount = 10000.0;
//   //
//   //   // Payment history (added personName)
//   //   final List<Map<String, dynamic>> payments = [
//   //     {"paid": 4000.0, "paidDate": "25 Oct 2025", "personName": "Rahul Sharma"},
//   //     {"paid": 1000.0, "paidDate": "27 Oct 2025", "personName": "Amit Verma"},
//   //     {"paid": 5000.0, "paidDate": "01 Nov 2025", "personName": "Priya Singh"},
//   //   ];
//   //
//   //   // Running calculation for dues after each payment
//   //   double remainingDues = productAmount;
//   //   List<Map<String, dynamic>> paymentRecords = [];
//   //
//   //   for (var payment in payments) {
//   //     double paid = payment["paid"] as double;
//   //     remainingDues -= paid;
//   //     if (remainingDues < 0) remainingDues = 0;
//   //
//   //     paymentRecords.add({
//   //       "paid": paid,
//   //       "dues": remainingDues,
//   //       "paidDate": payment["paidDate"],
//   //       "personName": payment["personName"],
//   //     });
//   //   }
//   //
//   //   // Totals
//   //   double totalPaid =
//   //   paymentRecords.fold(0.0, (sum, p) => sum + (p["paid"] as double));
//   //   double totalDues = paymentRecords.last["dues"] as double;
//   //
//   //   return Column(
//   //     crossAxisAlignment: CrossAxisAlignment.start,
//   //     children: [
//   //       ...paymentRecords.map((p) {
//   //         return Container(
//   //           margin: EdgeInsets.only(bottom: 10.h),
//   //           padding: EdgeInsets.all(12.r),
//   //           decoration: BoxDecoration(
//   //             borderRadius: BorderRadius.circular(12.r),
//   //             border: Border.all(color: Colors.grey.shade300),
//   //             color: Colors.white,
//   //             boxShadow: [
//   //               BoxShadow(
//   //                 color: Colors.grey.shade200,
//   //                 blurRadius: 4,
//   //                 offset: const Offset(0, 2),
//   //               )
//   //             ],
//   //           ),
//   //           child: Column(
//   //             crossAxisAlignment: CrossAxisAlignment.start,
//   //             children: [
//   //               Text("Payment Record",
//   //                   style:
//   //                   TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
//   //               SizedBox(height: 6.h),
//   //               _priceRow(
//   //                   "Paid Person", p["personName"] as String, bold: true),
//   //               _priceRow(
//   //                   "Amount Paid", "₹${(p["paid"] as double).toStringAsFixed(2)}"),
//   //               _priceRow(
//   //                   "Remaining Dues", "₹${(p["dues"] as double).toStringAsFixed(2)}"),
//   //               _priceRow("Paid Date", p["paidDate"] as String),
//   //             ],
//   //           ),
//   //         );
//   //       }),
//   //
//   //       // ✅ Final Summary Box
//   //       Container(
//   //         padding: EdgeInsets.all(12.r),
//   //         decoration: BoxDecoration(
//   //           color: totalDues == 0 ? Colors.green.shade50 : const Color(0xFFE8F4FF),
//   //           borderRadius: BorderRadius.circular(12.r),
//   //           border: Border.all(
//   //               color:
//   //               totalDues == 0 ? Colors.green.shade300 : Colors.blue.shade100),
//   //         ),
//   //         child: Column(
//   //           crossAxisAlignment: CrossAxisAlignment.start,
//   //           children: [
//   //             Text("Total Summary",
//   //                 style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.sp)),
//   //             SizedBox(height: 6.h),
//   //             _priceRow("Total Product Amount",
//   //                 "₹${productAmount.toStringAsFixed(2)}", bold: true),
//   //             _priceRow("Total Paid", "₹${totalPaid.toStringAsFixed(2)}",
//   //                 bold: true),
//   //             _priceRow("Total Dues", "₹${totalDues.toStringAsFixed(2)}",
//   //                 bold: true),
//   //             Divider(thickness: 1, height: 12.h, color: Colors.grey.shade400),
//   //             _priceRow(
//   //               "Grand Total Status",
//   //               totalDues == 0
//   //                   ? "✅ All Clear"
//   //                   : "Pending ₹${totalDues.toStringAsFixed(2)}",
//   //               bold: true,
//   //             ),
//   //           ],
//   //         ),
//   //       ),
//   //     ],
//   //   );
//   // }
//   Widget _priceDetails() {
//     // Product total amount (example)
//     double productAmount = 10000.0;
//
//     // Payment history (added personName)
//     final List<Map<String, dynamic>> payments = [
//       {"paid": 4000.0, "paidDate": "25 Oct 2025", "personName": "Rahul Sharma"},
//       {"paid": 1000.0, "paidDate": "27 Oct 2025", "personName": "Amit Verma"},
//       {"paid": 5000.0, "paidDate": "01 Nov 2025", "personName": "Priya Singh"},
//     ];
//
//     // Sort payments by date (newest first)
//     payments.sort((a, b) {
//       DateTime dateA = DateTime.parse(
//           "${a['paidDate'].split(' ')[2]}-${_monthToNumber(a['paidDate'].split(' ')[1])}-${a['paidDate'].split(' ')[0]}");
//       DateTime dateB = DateTime.parse(
//           "${b['paidDate'].split(' ')[2]}-${_monthToNumber(b['paidDate'].split(' ')[1])}-${b['paidDate'].split(' ')[0]}");
//       return dateB.compareTo(dateA); // newest first
//     });
//
//     // Running calculation for dues after each payment
//     double remainingDues = productAmount;
//     List<Map<String, dynamic>> paymentRecords = [];
//
//     for (var payment in payments.reversed) {
//       double paid = payment["paid"] as double;
//       remainingDues -= paid;
//       if (remainingDues < 0) remainingDues = 0;
//
//       paymentRecords.add({
//         "paid": paid,
//         "dues": remainingDues,
//         "paidDate": payment["paidDate"],
//         "personName": payment["personName"],
//       });
//     }
//
//     // Totals
//     double totalPaid =
//     paymentRecords.fold(0.0, (sum, p) => sum + (p["paid"] as double));
//     double totalDues = paymentRecords.last["dues"] as double;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         // ✅ Total Summary First
//         Container(
//           padding: EdgeInsets.all(12.r),
//           margin: EdgeInsets.only(bottom: 14.h),
//           decoration: BoxDecoration(
//             color:
//             totalDues == 0 ? Colors.green.shade50 : const Color(0xFFE8F4FF),
//             borderRadius: BorderRadius.circular(12.r),
//             border: Border.all(
//                 color: totalDues == 0
//                     ? Colors.green.shade300
//                     : Colors.blue.shade100),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.shade200,
//                 blurRadius: 4,
//                 offset: const Offset(0, 2),
//               )
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("Total Summary",
//                   style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.sp)),
//               SizedBox(height: 6.h),
//               _priceRow("Total Product Amount",
//                   "₹${productAmount.toStringAsFixed(2)}",
//                   bold: true),
//               _priceRow(
//                   "Total Paid", "₹${totalPaid.toStringAsFixed(2)}", bold: true),
//               _priceRow(
//                   "Total Dues", "₹${totalDues.toStringAsFixed(2)}", bold: true),
//               Divider(thickness: 1, height: 12.h, color: Colors.grey.shade400),
//               _priceRow(
//                 "Grand Total Status",
//                 totalDues == 0
//                     ? "✅ All Clear"
//                     : "Pending ₹${totalDues.toStringAsFixed(2)}",
//                 bold: true,
//               ),
//             ],
//           ),
//         ),
//
//         // ✅ Payment Records (newest first)
//         ...paymentRecords.reversed.map((p) {
//           return Container(
//             margin: EdgeInsets.only(bottom: 10.h),
//             padding: EdgeInsets.all(12.r),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(12.r),
//               border: Border.all(color: Colors.grey.shade300),
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.grey.shade200,
//                   blurRadius: 4,
//                   offset: const Offset(0, 2),
//                 )
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("Payment Record",
//                     style:
//                     TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp)),
//                 SizedBox(height: 6.h),
//                 _priceRow("Paid Person", p["personName"] as String, bold: true),
//                 _priceRow("Amount Paid",
//                     "₹${(p["paid"] as double).toStringAsFixed(2)}"),
//                 _priceRow("Remaining Dues",
//                     "₹${(p["dues"] as double).toStringAsFixed(2)}"),
//                 _priceRow("Paid Date", p["paidDate"] as String),
//               ],
//             ),
//           );
//         }),
//       ],
//     );
//   }
//
// // Helper to convert month name to number
//   String _monthToNumber(String month) {
//     const months = {
//       "Jan": "01",
//       "Feb": "02",
//       "Mar": "03",
//       "Apr": "04",
//       "May": "05",
//       "Jun": "06",
//       "Jul": "07",
//       "Aug": "08",
//       "Sep": "09",
//       "Oct": "10",
//       "Nov": "11",
//       "Dec": "12"
//     };
//     return months[month] ?? "01";
//   }
//
//   Widget _priceRow(String label, String value, {bool bold = false}) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 3.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label, style: TextStyle(fontSize: 13.sp, color: Colors.black87)),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 13.sp,
//               fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
//               color: Colors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _orderIdSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text("Order ID: OD3531749072510100", style: TextStyle(fontSize: 13.sp)),
//         SizedBox(height: 10.h),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';

import 'my_orders_controller.dart';
import 'order_model.dart';
// Import your models
// import 'order_model.dart';
// import 'my_orders_controller.dart';

class OrderDetailsScreen extends StatelessWidget {
  final Order order;

  const OrderDetailsScreen({Key? key, required this.order}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MyOrdersController>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Order Details",
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {
              // Add help functionality
              Get.snackbar(
                'Help',
                'Contact customer support for assistance',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: Text(
              "Help",
              style: TextStyle(color: Colors.blue, fontSize: 14.sp),
            ),
          ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _productCard(order),
              SizedBox(height: 10.h),
              _deliveryStatusCard(order, controller),
              SizedBox(height: 10.h),
              if (order.status == OrderStatus.delivered) ...[
                _ratingSection(),
                SizedBox(height: 10.h),
              ],
              _deliveryDetails(order),
              SizedBox(height: 15.h),
              _priceDetails(order),
              SizedBox(height: 15.h),
              _orderIdSection(order),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }

  // Product Card with all order items
  Widget _productCard(Order order) {
    return Column(
      children: order.orderItems.map((orderItem) {
        final product = orderItem.product;
        final imageUrl = product.productMedia.isNotEmpty
            ? product.productMedia.first.mediaLink
            : '';

        return Container(
          margin: EdgeInsets.only(bottom: 10.h),
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.shade300),
            color: Colors.white,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: imageUrl.isNotEmpty
                    ? CachedNetworkImage(
                  imageUrl: imageUrl,
                  height: 80.h,
                  width: 80.w,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    height: 80.h,
                    width: 80.w,
                    color: Colors.grey.shade200,
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    height: 80.h,
                    width: 80.w,
                    color: Colors.grey.shade200,
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.grey.shade400,
                    ),
                  ),
                )
                    : Container(
                  height: 80.h,
                  width: 80.w,
                  color: Colors.grey.shade200,
                  child: Icon(
                    Icons.shopping_bag,
                    color: Colors.grey.shade400,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.productName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15.sp,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      product.category,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13.sp,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      product.description,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12.sp,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 6.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Qty: ${orderItem.quantity} × ₹${product.mrpPrice}",
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            fontSize: 12.sp,
                          ),
                        ),
                        Text(
                          "₹${(orderItem.quantity * product.mrpPrice).toStringAsFixed(2)}",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // Delivery Status with dynamic data
  Widget _deliveryStatusCard(Order order, MyOrdersController controller) {
    final status = order.status;
    final statusText = controller.getStatusText(status);
    final statusColor = controller.getStatusColor(status);

    double progressValue;
    String progressText;
    IconData statusIcon;

    switch (status) {
      case OrderStatus.pending:
        progressValue = 0.33;
        progressText = "Order Confirmed";
        statusIcon = Icons.access_time;
        break;
      case OrderStatus.onProcess:
        progressValue = 0.66;
        progressText = "On the way";
        statusIcon = Icons.local_shipping;
        break;
      case OrderStatus.delivered:
        progressValue = 1.0;
        progressText = "Delivered";
        statusIcon = Icons.check_circle;
        break;
      default:
        progressValue = 0.33;
        progressText = "Processing";
        statusIcon = Icons.info;
    }

    final formattedDate = _formatDate(order.orderDate);
    final deliveredDateText = order.deliveredDate != null
        ? _formatDate(order.deliveredDate!)
        : formattedDate;

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(statusIcon, color: statusColor, size: 22.sp),
              SizedBox(width: 8.w),
              Text(
                "$statusText, $deliveredDateText",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: statusColor,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          LinearProgressIndicator(
            value: progressValue,
            color: statusColor,
            backgroundColor: Colors.grey.shade200,
          ),
          SizedBox(height: 6.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Order Confirmed", style: TextStyle(fontSize: 12.sp)),
              Text(progressText,
                  style: TextStyle(
                      fontSize: 12.sp, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  // Rating Section
  Widget _ratingSection() {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Rate your experience", style: TextStyle(fontSize: 14.sp)),
          SizedBox(height: 8.h),
          Row(
            children: List.generate(
              5,
                  (index) => Icon(Icons.star_border, color: Colors.grey, size: 28.sp),
            ),
          ),
        ],
      ),
    );
  }

  // Delivery Details with Address
  Widget _deliveryDetails(Order order) {
    final address = order.address;

    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on, color: Colors.red, size: 18.sp),
              SizedBox(width: 6.w),
              Text(
                "Delivery Details",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Container(
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        address.addressType,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.blue.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Text(
                  "${address.houseNo}, ${address.buildingName}",
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "${address.area}, ${address.district}",
                  style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700),
                ),
                Text(
                  "${address.state}, ${address.country} - ${address.pinCode}",
                  style: TextStyle(fontSize: 13.sp, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Price Details with Payment Status
  Widget _priceDetails(Order order) {
    final double totalAmount = double.tryParse(order.totalAmount) ?? 0.0;
    final double paidAmount = double.tryParse(order.paidAmount ?? '0') ?? 0.0;
    final double dueAmount = double.tryParse(order.dueAmount ?? '0') ?? 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Total Summary
        Container(
          padding: EdgeInsets.all(12.r),
          margin: EdgeInsets.only(bottom: 14.h),
          decoration: BoxDecoration(
            color: dueAmount == 0 ? Colors.green.shade50 : const Color(0xFFE8F4FF),
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: dueAmount == 0
                  ? Colors.green.shade300
                  : Colors.blue.shade100,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 4,
                offset: const Offset(0, 2),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Payment Summary",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.sp),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: order.paymentStatus.toLowerCase() == 'paid'
                          ? Colors.green.shade100
                          : Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      order.paymentStatus,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: order.paymentStatus.toLowerCase() == 'paid'
                            ? Colors.green.shade700
                            : Colors.orange.shade700,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              _priceRow("Total Amount", "₹${totalAmount.toStringAsFixed(2)}", bold: true),
              if (paidAmount > 0)
                _priceRow("Amount Paid", "₹${paidAmount.toStringAsFixed(2)}", bold: true),
              if (dueAmount > 0)
                _priceRow("Due Amount", "₹${dueAmount.toStringAsFixed(2)}", bold: true),
              Divider(thickness: 1, height: 12.h, color: Colors.grey.shade400),
              _priceRow(
                "Payment Status",
                dueAmount == 0
                    ? "✅ All Clear"
                    : "Pending ₹${dueAmount.toStringAsFixed(2)}",
                bold: true,
              ),
            ],
          ),
        ),

        // Order Items Breakdown
        Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: Colors.grey.shade300),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Order Breakdown",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
              ),
              SizedBox(height: 8.h),
              ...order.orderItems.map((item) {
                final itemTotal = item.quantity * item.product.mrpPrice;
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          "${item.product.productName} (×${item.quantity})",
                          style: TextStyle(fontSize: 13.sp),
                        ),
                      ),
                      Text(
                        "₹$itemTotal",
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _priceRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 3.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 13.sp, color: Colors.black87)),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  // Order ID Section
  Widget _orderIdSection(Order order) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Order ID:",
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.grey.shade700,
                ),
              ),
              Text(
                order.orderUniqueId,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Order Date:",
                style: TextStyle(
                  fontSize: 13.sp,
                  color: Colors.grey.shade700,
                ),
              ),
              Text(
                _formatDate(order.orderDate),
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          if (order.deliveredDate != null) ...[
            SizedBox(height: 6.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Delivered Date:",
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: Colors.grey.shade700,
                  ),
                ),
                Text(
                  _formatDate(order.deliveredDate!),
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.green.shade700,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // Helper: Format date
  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (e) {
      return dateString;
    }
  }
}