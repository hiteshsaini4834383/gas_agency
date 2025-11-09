//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import '../../widgets/agent_bottom_sheet.dart';
// import '../order_summary/order_summary_screen.dart';
// import 'cart_binding.dart';
// import 'cart_controller.dart';
//
// class CartScreen extends GetView<CartController> {
//   CartScreen({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     // Initialize the controller using the binding
//     CartBinding().dependencies();
//
//     return Scaffold(
//       backgroundColor: Color(0xFFF5F5F5),
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Text(
//           'Checkout',
//           style: TextStyle(
//             color: Colors.black,
//             fontSize: 18.sp,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           // Category Buttons
//           Container(
//             color: Colors.white,
//             padding: EdgeInsets.only(top: 8.h, bottom: 12.h),
//             child: Center(
//               child: SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     _buildCategoryButton("LPG Product", Icons.local_gas_station, Colors.orange),
//                     SizedBox(width: 10.w),
//                     _buildCategoryButton("Water", Icons.water_drop, Colors.blueAccent),
//                     SizedBox(width: 10.w),
//                     _buildCategoryButton("Grocery", Icons.shopping_bag, Colors.green),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           // Cart Items List
//           Expanded(
//             child: Obx(
//                   () {
//                 if (controller.isLoading.value) {
//                   return Center(child: CircularProgressIndicator());
//                 }
//
//                 if (controller.errorMessage.value.isNotEmpty) {
//                   return Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
//                         SizedBox(height: 16.h),
//                         Text(
//                           'Error loading cart',
//                           style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(height: 8.h),
//                         Text(
//                           controller.errorMessage.value,
//                           style: TextStyle(fontSize: 14.sp),
//                           textAlign: TextAlign.center,
//                         ),
//                         SizedBox(height: 16.h),
//                         ElevatedButton(
//                           onPressed: () => controller.fetchCartItems(),
//                           child: Text('Retry'),
//                         ),
//                       ],
//                     ),
//                   );
//                 }
//
//                 if (controller.currentCategoryItems.isEmpty) {
//                   return Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.shopping_cart_outlined, size: 64.sp, color: Colors.grey),
//                         SizedBox(height: 16.h),
//                         Text(
//                           'No ${controller.selectedCategory.value} items',
//                           style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(height: 8.h),
//                         Text(
//                           'Add some items to get started',
//                           style: TextStyle(fontSize: 14.sp, color: Colors.grey),
//                         ),
//                       ],
//                     ),
//                   );
//                 }
//
//                 return ListView.builder(
//                   padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//                   itemCount: controller.currentCategoryItems.length,
//                   itemBuilder: (context, index) {
//                     final item = controller.currentCategoryItems[index];
//                     final product = item['product'] as Map<String, dynamic>;
//
//                     // Get product image
//                     String imageUrl = '';
//                     if (product['product_media'] != null &&
//                         (product['product_media'] as List).isNotEmpty) {
//                       final mediaList = product['product_media'] as List;
//                       final firstMedia = mediaList.first as Map<String, dynamic>;
//                       imageUrl = firstMedia['media_link'] as String;
//                     }
//
//                     return Container(
//                       margin: EdgeInsets.only(bottom: 12.h),
//                       padding: EdgeInsets.all(12.w),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12.r),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.04),
//                             spreadRadius: 0,
//                             blurRadius: 8.r,
//                             offset: Offset(0, 2.h),
//                           )
//                         ],
//                       ),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Product Image
//                           Container(
//                             width: 70.w,
//                             height: 70.w,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(8.r),
//                               color: Color(0xFFFFF5F5),
//                             ),
//                             child: imageUrl.isNotEmpty
//                                 ? Image.network(
//                               imageUrl,
//                               fit: BoxFit.cover,
//                               errorBuilder: (context, error, stackTrace) {
//                                 return Icon(
//                                   Icons.image,
//                                   color: Colors.red[200],
//                                   size: 30.sp,
//                                 );
//                               },
//                             )
//                                 : Icon(
//                               Icons.image,
//                               color: Colors.red[200],
//                               size: 30.sp,
//                             ),
//                           ),
//
//                           SizedBox(width: 12.w),
//
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 // Product Name and Delete Icon Row
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment: CrossAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             product['product_name'] as String,
//                                             style: TextStyle(
//                                               fontSize: 16.sp,
//                                               fontWeight: FontWeight.w600,
//                                               color: Colors.black,
//                                               height: 1.2,
//                                             ),
//                                           ),
//                                           SizedBox(height: 2.h),
//                                           Text(
//                                             '(${product['category']})',
//                                             style: TextStyle(
//                                               fontSize: 12.sp,
//                                               fontWeight: FontWeight.w400,
//                                               color: Color(0xFF9E9E9E),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     // 🗑️ Delete Button
//                                     // IconButton(
//                                     //   icon: Icon(
//                                     //     Icons.delete_outline,
//                                     //     color: Colors.redAccent,
//                                     //     size: 22.sp,
//                                     //   ),
//                                     //   onPressed: () {
//                                     //     // Confirm before deleting
//                                     //     Get.defaultDialog(
//                                     //       title: "Remove Item",
//                                     //       middleText: "Are you sure you want to delete this item?",
//                                     //       textCancel: "Cancel",
//                                     //       textConfirm: "Delete",
//                                     //       confirmTextColor: Colors.white,
//                                     //       buttonColor: Colors.redAccent,
//                                     //       onConfirm: () {
//                                     //         Get.back(); // Close dialog
//                                     //         controller.removeFromCart(item['add_to_cart_id'] as int);
//                                     //         Get.snackbar(
//                                     //           "Deleted",
//                                     //           "${product['product_name']} removed from cart",
//                                     //           snackPosition: SnackPosition.BOTTOM,
//                                     //           backgroundColor: Colors.black87,
//                                     //           colorText: Colors.white,
//                                     //         );
//                                     //       },
//                                     //     );
//                                     //   },
//                                     // ),
//                                     IconButton(
//                                       icon: Icon(
//                                         Icons.delete_outline_rounded,
//                                         color: Colors.redAccent.shade400,
//                                         size: 22.sp,
//                                       ),
//                                       onPressed: () {
//                                         Get.dialog(
//                                           AlertDialog(
//                                             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
//                                             backgroundColor: Colors.white,
//                                             title: Row(
//                                               children: [
//                                                 Icon(Icons.warning_amber_rounded, color: Colors.orangeAccent, size: 22.sp),
//                                                 SizedBox(width: 8.w),
//                                                 Text(
//                                                   "Remove Item",
//                                                   style: TextStyle(fontWeight: FontWeight.bold, color: Colors.redAccent.shade700),
//                                                 ),
//                                               ],
//                                             ),
//                                             content: Text(
//                                               "Are you sure you want to delete this item?",
//                                               style: TextStyle(fontSize: 14.sp, color: Colors.grey.shade700),
//                                             ),
//                                             actions: [
//                                               TextButton(
//                                                 onPressed: () => Get.back(),
//                                                 child: Text(
//                                                   "Cancel",
//                                                   style: TextStyle(color: Colors.grey.shade600),
//                                                 ),
//                                               ),
//                                               ElevatedButton(
//                                                 style: ElevatedButton.styleFrom(
//                                                   backgroundColor: Colors.redAccent,
//                                                   shape: RoundedRectangleBorder(
//                                                     borderRadius: BorderRadius.circular(12.r),
//                                                   ),
//                                                 ),
//                                                 onPressed: () {
//                                                   Get.back(); // Close dialog
//                                                   controller.removeFromCart(
//                                                     item['add_to_cart_id'] as int,
//                                                     item['product_id'] as int,
//                                                   );
//                                                   Get.snackbar(
//                                                     "Deleted",
//                                                     "${product['product_name']} removed from cart",
//                                                     snackPosition: SnackPosition.BOTTOM,
//                                                     backgroundColor: Colors.redAccent,
//                                                     colorText: Colors.white,
//                                                     margin: EdgeInsets.all(12),
//                                                     borderRadius: 12,
//                                                     duration: const Duration(seconds: 2),
//                                                   );
//                                                 },
//                                                 child: const Text("Delete", style: TextStyle(color: Colors.white)),
//                                               ),
//                                             ],
//                                           ),
//                                           transitionCurve: Curves.easeInOut,
//                                           transitionDuration: const Duration(milliseconds: 250),
//                                         );
//                                       },
//                                     ),
//
//
//                                   ],
//                                 ),
//
//                                 SizedBox(height: 6.h),
//
//                                 // Description
//                                 Text(
//                                   product['description'] as String,
//                                   style: TextStyle(
//                                     fontSize: 12.sp,
//                                     color: Color(0xFF9E9E9E),
//                                     fontWeight: FontWeight.w400,
//                                     height: 1.3,
//                                   ),
//                                   maxLines: 2,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//
//                                 SizedBox(height: 12.h),
//
//                                 // Price and Quantity Controls
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     // Quantity Controls
//                                     Row(
//                                       children: [
//                                         // Decrement Button (Circular)
//                                         InkWell(
//                                           onTap: () => controller.decrementQuantity(
//                                             item['add_to_cart_id'] as int,
//                                           ),
//                                           child: Container(
//                                             width: 28.w,
//                                             height: 28.w,
//                                             decoration: BoxDecoration(
//                                               color: Color(0xFFF5F5F5),
//                                               shape: BoxShape.circle,
//                                             ),
//                                             child: Center(
//                                               child: Icon(
//                                                 Icons.remove,
//                                                 size: 16.sp,
//                                                 color: Color(0xFF757575),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//
//                                         // Quantity Text
//                                         Container(
//                                           padding: EdgeInsets.symmetric(horizontal: 16.w),
//                                           child: Text(
//                                             '${item['quantity']}',
//                                             style: TextStyle(
//                                               fontSize: 16.sp,
//                                               fontWeight: FontWeight.w600,
//                                               color: Colors.black,
//                                             ),
//                                           ),
//                                         ),
//
//                                         // Increment Button (Circular)
//                                         InkWell(
//                                           onTap: () => controller.incrementQuantity(
//                                             item['add_to_cart_id'] as int,
//                                           ),
//                                           child: Container(
//                                             width: 28.w,
//                                             height: 28.w,
//                                             decoration: BoxDecoration(
//                                               color: Color(0xFFF5F5F5),
//                                               shape: BoxShape.circle,
//                                             ),
//                                             child: Center(
//                                               child: Icon(
//                                                 Icons.add,
//                                                 size: 16.sp,
//                                                 color: Color(0xFF757575),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//
//                                     // Price
//                                     Text(
//                                       '₹${product['mrp_price']}',
//                                       style: TextStyle(
//                                         fontSize: 18.sp,
//                                         fontWeight: FontWeight.w700,
//                                         color: Color(0xFFFF6B35),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//
//           // Total Amount and Checkout Button
//           Container(
//             padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.05),
//                   spreadRadius: 0,
//                   blurRadius: 10.r,
//                   offset: Offset(0, -3.h),
//                 )
//               ],
//             ),
//             child: Column(
//               children: [
//                 // Total Amount
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       'Total amount:',
//                       style: TextStyle(
//                         fontSize: 14.sp,
//                         fontWeight: FontWeight.w500,
//                         color: Color(0xFF757575),
//                       ),
//                     ),
//                     Obx(
//                           () => Text(
//                         '₹${controller.totalAmount.toStringAsFixed(0)}',
//                         style: TextStyle(
//                           fontSize: 24.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 SizedBox(height: 16.h),
//
//                 // Checkout Button
//                 Container(
//                   width: double.infinity,
//                   height: 40.h,
//                   child: ElevatedButton(
//
// //                     onPressed: () {
// //
// //                       final agent = controller.currentAgent;
// //
// //                       if (agent == null || agent.isEmpty) {
// //                         Get.snackbar(
// //                           "No Agent Found",
// //                           "No agent available for this category",
// //                           snackPosition: SnackPosition.TOP,
// //                           backgroundColor: Colors.redAccent.shade100,
// //                           colorText: Colors.white,
// //                           borderRadius: 10,
// //                           margin: const EdgeInsets.all(12),
// //                           duration: const Duration(seconds: 2),
// //                           snackStyle: SnackStyle.FLOATING,
// //                           boxShadows: [
// //                             BoxShadow(
// //                               color: Colors.redAccent.withOpacity(0.4),
// //                               blurRadius: 8,
// //                               spreadRadius: 2,
// //                             ),
// //                           ],
// //                           messageText: const Text(
// //                             "No agent available for this category",
// //                             style: TextStyle(
// //                               color: Colors.white,
// //                               fontSize: 14,
// //                               overflow: TextOverflow.ellipsis, // 👈 keeps it one line
// //                             ),
// //                             maxLines: 1,
// //                           ),
// //                         );
// //                         return;
// //                       }
// //
// //
// // // ✅ Agent exists, show the bottom sheet
// //                       showModalBottomSheet(
// //                         context: context,
// //                         isScrollControlled: true,
// //                         backgroundColor: Colors.transparent,
// //                         builder: (_) {
// //                           return AgentBottomSheet(
// //                             agentName: agent['full_name'] ?? "Unknown Agent",
// //                             phoneNumber: agent['mobile'] ?? "N/A",
// //                             imageUrl: agent['profile_image']?.toString().isNotEmpty == true
// //                                 ? agent['profile_image']
// //                                 : "https://i.pravatar.cc/150?img=1",
// //                             onConfirm: () {
// //                               Get.back();
// //                               // Get.to(() => OrderSummaryScreen());
// //                               Get.to(() => OrderSummaryScreen(productType: "Water")); // 👈 pass type here
// //                             },
// //                           );
// //                         },
// //                       );
// //
// //                     },
// // Replace the onPressed of your Checkout button in CartScreen
//
//                     onPressed: () {
//                       final agent = controller.currentAgent;
//
//                       if (agent == null || agent.isEmpty) {
//                         Get.snackbar(
//                           "No Agent Found",
//                           "No agent available for this category",
//                           snackPosition: SnackPosition.TOP,
//                           backgroundColor: Colors.redAccent.shade100,
//                           colorText: Colors.white,
//                           borderRadius: 10,
//                           margin: const EdgeInsets.all(12),
//                           duration: const Duration(seconds: 2),
//                           snackStyle: SnackStyle.FLOATING,
//                           boxShadows: [
//                             BoxShadow(
//                               color: Colors.redAccent.withOpacity(0.4),
//                               blurRadius: 8,
//                               spreadRadius: 2,
//                             ),
//                           ],
//                           messageText: const Text(
//                             "No agent available for this category",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 14,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             maxLines: 1,
//                           ),
//                         );
//                         return;
//                       }
//
//                       // ✅ Get agent ID and current category
//                       final int agentId = agent['agent_id'] ?? 0;
//                       final String currentCategory = controller.selectedCategory.value;
//
//                       // ✅ Map category name to product type
//                       String productType;
//                       switch (currentCategory) {
//                         case "LPG Product":
//                           productType = "Lpg";
//                           break;
//                         case "Water":
//                           productType = "Water";
//                           break;
//                         case "Grocery":
//                           productType = "Grocery";
//                           break;
//                         default:
//                           productType = "Water";
//                       }
//
//                       // ✅ Show agent confirmation bottom sheet
//                       showModalBottomSheet(
//                         context: context,
//                         isScrollControlled: true,
//                         backgroundColor: Colors.transparent,
//                         builder: (_) {
//                           return AgentBottomSheet(
//                             agentName: agent['full_name'] ?? "Unknown Agent",
//                             phoneNumber: agent['mobile'] ?? "N/A",
//                             imageUrl: agent['profile_image']?.toString().isNotEmpty == true
//                                 ? agent['profile_image']
//                                 : "https://i.pravatar.cc/150?img=1",
//                             onConfirm: () {
//                               Get.back(); // Close bottom sheet
//
//                               // 🚀 Navigate to Order Summary with agent ID
//                               Get.to(() => OrderSummaryScreen(
//                                 productType: productType,
//                                 agentId: agentId, // ✅ Pass agent ID here
//                               ));
//                             },
//                           );
//                         },
//                       );
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Color(0xFFFF6B35),
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(26.r),
//                       ),
//                       shadowColor: Colors.transparent,
//                     ),
//                     child: Text(
//                       'Checkout',
//                       style: TextStyle(
//                         fontSize: 16.sp,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.white,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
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
//   Widget _buildCategoryButton(String title, IconData icon, Color color) {
//     return Obx(() {
//       bool isSelected = controller.selectedCategory.value == title;
//
//       return InkWell(
//         onTap: () {
//           controller.changeCategory(title); // 👈 Use controller method
//         },
//         borderRadius: BorderRadius.circular(30.r),
//         child: AnimatedContainer(
//           duration: Duration(milliseconds: 200),
//           padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//           decoration: BoxDecoration(
//             color: isSelected ? color : color.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(30.r),
//             border: Border.all(color: color, width: 1),
//             boxShadow: isSelected
//                 ? [
//               BoxShadow(
//                 color: color.withOpacity(0.4),
//                 blurRadius: 8,
//                 offset: Offset(0, 3),
//               )
//             ]
//                 : [],
//           ),
//           child: Row(
//             children: [
//               Icon(
//                 icon,
//                 color: isSelected ? Colors.white : color,
//                 size: 18.sp,
//               ),
//               SizedBox(width: 6.w),
//               Text(
//                 title,
//                 style: TextStyle(
//                   color: isSelected ? Colors.white : color,
//                   fontWeight: FontWeight.w600,
//                   fontSize: 13.sp,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../widgets/agent_bottom_sheet.dart';
import '../order_summary/order_summary_screen.dart';
import 'cart_binding.dart';
import 'cart_controller.dart';

class CartScreen extends GetView<CartController> {
  CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Initialize the controller using the binding
    CartBinding().dependencies();

    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Checkout',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Category Buttons
          Container(
            color: Colors.white,
            padding: EdgeInsets.only(top: 8.h, bottom: 12.h),
            child: Center(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildCategoryButton("LPG Product", Icons.local_gas_station, Colors.orange),
                    SizedBox(width: 10.w),
                    _buildCategoryButton("Water", Icons.water_drop, Colors.blueAccent),
                    SizedBox(width: 10.w),
                    _buildCategoryButton("Grocery", Icons.shopping_bag, Colors.green),
                  ],
                ),
              ),
            ),
          ),

          // Cart Items List with Pull-to-Refresh
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value && !controller.isRefreshing.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (controller.errorMessage.value.isNotEmpty) {
                return RefreshIndicator(
                  onRefresh: controller.onRefresh,
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline, size: 48.sp, color: Colors.red),
                            SizedBox(height: 16.h),
                            Text(
                              'Error loading cart',
                              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 32.w),
                              child: Text(
                                controller.errorMessage.value,
                                style: TextStyle(fontSize: 14.sp),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              onPressed: () => controller.fetchCartItems(),
                              child: Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }

              if (controller.currentCategoryItems.isEmpty) {
                return RefreshIndicator(
                  onRefresh: controller.onRefresh,
                  child: SingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.6,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.shopping_cart_outlined, size: 64.sp, color: Colors.grey),
                            SizedBox(height: 16.h),
                            Text(
                              'No ${controller.selectedCategory.value} items',
                              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Pull down to refresh',
                              style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }

              // 🔄 Main list with RefreshIndicator
              return RefreshIndicator(
                onRefresh: controller.onRefresh,
                color: Color(0xFFFF6B35),
                child: ListView.builder(
                  physics: AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  itemCount: controller.currentCategoryItems.length,
                  itemBuilder: (context, index) {
                    final item = controller.currentCategoryItems[index];
                    final product = item['product'] as Map<String, dynamic>;

                    // Get product image
                    String imageUrl = '';
                    if (product['product_media'] != null &&
                        (product['product_media'] as List).isNotEmpty) {
                      final mediaList = product['product_media'] as List;
                      final firstMedia = mediaList.first as Map<String, dynamic>;
                      imageUrl = firstMedia['media_link'] as String;
                    }

                    return Container(
                      margin: EdgeInsets.only(bottom: 12.h),
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            spreadRadius: 0,
                            blurRadius: 8.r,
                            offset: Offset(0, 2.h),
                          )
                        ],
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Product Image
                          Container(
                            width: 70.w,
                            height: 70.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.r),
                              color: Color(0xFFFFF5F5),
                            ),
                            child: imageUrl.isNotEmpty
                                ? Image.network(
                              imageUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.image,
                                  color: Colors.red[200],
                                  size: 30.sp,
                                );
                              },
                            )
                                : Icon(
                              Icons.image,
                              color: Colors.red[200],
                              size: 30.sp,
                            ),
                          ),

                          SizedBox(width: 12.w),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Product Name and Delete Icon Row
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product['product_name'] as String,
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                              height: 1.2,
                                            ),
                                          ),
                                          SizedBox(height: 2.h),
                                          Text(
                                            '(${product['category']})',
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.w400,
                                              color: Color(0xFF9E9E9E),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // 🗑️ Delete Button
                                    IconButton(
                                      icon: Icon(
                                        Icons.delete_outline_rounded,
                                        color: Colors.redAccent.shade400,
                                        size: 22.sp,
                                      ),
                                      onPressed: () {
                                        Get.dialog(
                                          AlertDialog(
                                            shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(16.r)),
                                            backgroundColor: Colors.white,
                                            title: Row(
                                              children: [
                                                Icon(Icons.warning_amber_rounded,
                                                    color: Colors.orangeAccent, size: 22.sp),
                                                SizedBox(width: 8.w),
                                                Text(
                                                  "Remove Item",
                                                  style: TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                      color: Colors.redAccent.shade700),
                                                ),
                                              ],
                                            ),
                                            content: Text(
                                              "Are you sure you want to delete this item?",
                                              style: TextStyle(
                                                  fontSize: 14.sp, color: Colors.grey.shade700),
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () => Get.back(),
                                                child: Text(
                                                  "Cancel",
                                                  style: TextStyle(color: Colors.grey.shade600),
                                                ),
                                              ),
                                              ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.redAccent,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(12.r),
                                                  ),
                                                ),
                                                onPressed: () {
                                                  Get.back(); // Close dialog
                                                  controller.removeFromCart(
                                                    item['add_to_cart_id'] as int,
                                                    item['product_id'] as int,
                                                  );
                                                },
                                                child: const Text("Delete",
                                                    style: TextStyle(color: Colors.white)),
                                              ),
                                            ],
                                          ),
                                          transitionCurve: Curves.easeInOut,
                                          transitionDuration: const Duration(milliseconds: 250),
                                        );
                                      },
                                    ),
                                  ],
                                ),

                                SizedBox(height: 6.h),

                                // Description
                                Text(
                                  product['description'] as String,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    color: Color(0xFF9E9E9E),
                                    fontWeight: FontWeight.w400,
                                    height: 1.3,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),

                                SizedBox(height: 12.h),

                                // Price and Quantity Controls
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Quantity Controls
                                    Row(
                                      children: [
                                        // Decrement Button
                                        InkWell(
                                          onTap: () => controller.decrementQuantity(
                                            item['add_to_cart_id'] as int,
                                          ),
                                          child: Container(
                                            width: 28.w,
                                            height: 28.w,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFF5F5F5),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.remove,
                                                size: 16.sp,
                                                color: Color(0xFF757575),
                                              ),
                                            ),
                                          ),
                                        ),

                                        // Quantity Text
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                                          child: Text(
                                            '${item['quantity']}',
                                            style: TextStyle(
                                              fontSize: 16.sp,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),

                                        // Increment Button
                                        InkWell(
                                          onTap: () => controller.incrementQuantity(
                                            item['add_to_cart_id'] as int,
                                          ),
                                          child: Container(
                                            width: 28.w,
                                            height: 28.w,
                                            decoration: BoxDecoration(
                                              color: Color(0xFFF5F5F5),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Icon(
                                                Icons.add,
                                                size: 16.sp,
                                                color: Color(0xFF757575),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    // Price
                                    Text(
                                      '₹${product['mrp_price']}',
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFFFF6B35),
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
                  },
                ),
              );
            }),
          ),

          // Total Amount and Checkout Button
          Container(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 24.h),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  spreadRadius: 0,
                  blurRadius: 10.r,
                  offset: Offset(0, -3.h),
                )
              ],
            ),
            child: Column(
              children: [
                // Total Amount
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total amount:',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF757575),
                      ),
                    ),
                    Obx(
                          () => Text(
                        '₹${controller.totalAmount.toStringAsFixed(0)}',
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                // Checkout Button
                Container(
                  width: double.infinity,
                  height: 40.h,
                  child: ElevatedButton(
                    onPressed: () {
                      final agent = controller.currentAgent;

                      if (agent == null || agent.isEmpty) {
                        Get.snackbar(
                          "No Agent Found",
                          "No agent available for this category",
                          snackPosition: SnackPosition.TOP,
                          backgroundColor: Colors.redAccent.shade100,
                          colorText: Colors.white,
                          borderRadius: 10,
                          margin: const EdgeInsets.all(12),
                          duration: const Duration(seconds: 2),
                          snackStyle: SnackStyle.FLOATING,
                          boxShadows: [
                            BoxShadow(
                              color: Colors.redAccent.withOpacity(0.4),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ],
                          messageText: const Text(
                            "No agent available for this category",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              overflow: TextOverflow.ellipsis,
                            ),
                            maxLines: 1,
                          ),
                        );
                        return;
                      }

                      // ✅ Get agent ID and current category
                      final int agentId = agent['agent_id'] ?? 0;
                      final String currentCategory = controller.selectedCategory.value;

                      // ✅ Map category name to product type
                      String productType;
                      switch (currentCategory) {
                        case "LPG Product":
                          productType = "Lpg";
                          break;
                        case "Water":
                          productType = "Water";
                          break;
                        case "Grocery":
                          productType = "Grocery";
                          break;
                        default:
                          productType = "Water";
                      }

                      // ✅ Show agent confirmation bottom sheet
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (_) {
                          return AgentBottomSheet(
                            agentName: agent['full_name'] ?? "Unknown Agent",
                            phoneNumber: agent['mobile'] ?? "N/A",
                            imageUrl:
                            agent['profile_image']?.toString().isNotEmpty == true
                                ? agent['profile_image']
                                : "https://i.pravatar.cc/150?img=1",
                            onConfirm: () {
                              Get.back(); // Close bottom sheet

                              // 🚀 Navigate to Order Summary with agent ID
                              Get.to(() => OrderSummaryScreen(
                                productType: productType,
                                agentId: agentId, // ✅ Pass agent ID here
                              ));
                            },
                          );
                        },
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF6B35),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(26.r),
                      ),
                      shadowColor: Colors.transparent,
                    ),
                    child: Text(
                      'Checkout',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryButton(String title, IconData icon, Color color) {
    return Obx(() {
      bool isSelected = controller.selectedCategory.value == title;

      return InkWell(
        onTap: () {
          controller.changeCategory(title); // 👈 Calls API automatically
        },
        borderRadius: BorderRadius.circular(30.r),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isSelected ? color : color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30.r),
            border: Border.all(color: color, width: 1),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: color.withOpacity(0.4),
                blurRadius: 8,
                offset: Offset(0, 3),
              )
            ]
                : [],
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : color,
                size: 18.sp,
              ),
              SizedBox(width: 6.w),
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.white : color,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}