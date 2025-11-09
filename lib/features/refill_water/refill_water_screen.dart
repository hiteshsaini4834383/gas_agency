import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_agency/features/refill_water/water_product_bottomSheet.dart';
import 'package:gas_agency/features/refill_water/water_refill_history_screen.dart';
import 'package:get/get.dart';
import 'refill_water_controller.dart';

class RefillWaterScreen extends StatelessWidget {
  RefillWaterScreen({Key? key}) : super(key: key);

  final RefillWaterController ctrl = Get.put(RefillWaterController());

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Color(0xFFF8F9FA),
        body: SafeArea(
          child: Column(
            children: [
              // Top Bar
              _buildTopBar(context),

              // Main Content
              Expanded(
                child: Obx(() {
                  if (ctrl.isLoading.value) {
                    return Center(
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                      ),
                    );
                  }

                  if (ctrl.errorMessage.value.isNotEmpty) {
                    return _buildMessageView(ctrl.errorMessage.value);
                  }

                  if (ctrl.waterRefills.isEmpty) {
                    return _buildMessageView('No water refills found. Please check back later.');
                  }

                  return _buildWaterRefillsList();
                }),
              ),

              // Continue Button
              // _buildContinueButton(context),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildTopBar(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      color: Color(0xFFF8F9FA),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Back button
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(Icons.arrow_back, color: Colors.black, size: 18),
            ),
          ),

          // Title
          Expanded(
            child: Center(
              child: Text(
                "Select Your Water Jar",
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),
          ),

          // History Text
          GestureDetector(
            onTap: () {
              // Navigate to Water Refill History Screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) =>WaterRefillHistoryScreen()),
              );
            },
            child: Text(
              "History",
              style: TextStyle(
                fontSize: 14.sp, // smaller text
                fontWeight: FontWeight.w500,
                color: Colors.blue,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageView(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100.w,
              height: 100.w,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.water_drop_outlined,
                size: 50,
                color: Colors.blue,
              ),
            ),
            SizedBox(height: 24.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600, color: Colors.black87),
            ),
            SizedBox(height: 32.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: ctrl.retryFetch,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                      ),
                      child: Text(
                        "Retry",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 16.h),
                  SizedBox(
                    width: double.infinity,
                    height: 56.h,
                    child: ElevatedButton(
                      onPressed: () => Get.back(), // Use GetX instead
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.blue,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        side: BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        "Go Back",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildWaterRefillsList() {
  //   return ListView.builder(
  //     padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
  //     itemCount: ctrl.waterRefills.length,
  //     itemBuilder: (context, index) { // Add context parameter here
  //       final waterRefill = ctrl.waterRefills[index];
  //
  //       // Get the first image from the images array or use a placeholder
  //       String imageUrl = '';
  //       if (waterRefill['images'] != null && waterRefill['images'].isNotEmpty) {
  //         imageUrl = waterRefill['images'][0]['image'] ?? '';
  //       }
  //
  //       return GestureDetector(
  //         // onTap: () {
  //         //   // Show bottom sheet with product details
  //         //   showModalBottomSheet(
  //         //     context: context,
  //         //     isScrollControlled: true,
  //         //     backgroundColor: Colors.transparent,
  //         //     builder: (sheetContext) => WaterProductBottomSheet(
  //         //       productName: waterRefill['name'] as String,
  //         //       productDescription: waterRefill['description'] as String,
  //         //       productImage: imageUrl,
  //         //       productPrice: waterRefill['price'] ?? 0.0,
  //         //       productStatus: waterRefill['status'] as String,
  //         //       productImages: waterRefill['images'] as List,
  //         //       bottleLiters: waterRefill['bottle_liters'] as String?, // Add this line
  //         //     ),
  //         //   );
  //         // },
  //         // Update the onTap in _buildWaterRefillsList
  //         onTap: () {
  //           // Show bottom sheet with product details
  //           showModalBottomSheet(
  //             context: context,
  //             isScrollControlled: true,
  //             backgroundColor: Colors.transparent,
  //             builder: (sheetContext) => WaterProductBottomSheet(
  //               productName: waterRefill['name'] as String,
  //               productDescription: waterRefill['description'] as String,
  //               productImage: imageUrl,
  //               productPrice: waterRefill['price'] ?? 0.0,
  //               productStatus: waterRefill['status'] as String,
  //               productImages: waterRefill['images'] as List,
  //               bottleLiters: waterRefill['bottle_liters'] as String?,
  //               waterRefillId: int.parse(waterRefill['id']),
  //               agentId: 3, // This should come from user selection or previous screen
  //             ),
  //           );
  //         },
  //         child: Container(
  //           margin: EdgeInsets.only(bottom: 16.h),
  //           padding: EdgeInsets.all(16.w),
  //           decoration: BoxDecoration(
  //             color: Colors.white,
  //             borderRadius: BorderRadius.circular(16.r),
  //             boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12.r, offset: Offset(0, 2.h))],
  //           ),
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Row(
  //                 children: [
  //                   // Water Jar Image
  //                   Container(
  //                     height: 70.w,
  //                     width: 70.w,
  //                     decoration: BoxDecoration(color: Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12.r)),
  //                     child: ClipRRect(
  //                       borderRadius: BorderRadius.circular(12.r),
  //                       child: imageUrl.isNotEmpty
  //                           ? Image.network(
  //                         imageUrl,
  //                         fit: BoxFit.cover,
  //                         errorBuilder: (_, __, ___) => Icon(Icons.water_drop, size: 40, color: Colors.blue),
  //                       )
  //                           : Icon(Icons.water_drop, size: 40, color: Colors.blue),
  //                     ),
  //                   ),
  //                   SizedBox(width: 16.w),
  //                   // Water Jar Details
  //                   Expanded(
  //                     child: Column(
  //                       crossAxisAlignment: CrossAxisAlignment.start,
  //                       children: [
  //                         Text(
  //                           waterRefill['name'] as String,
  //                           style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.black),
  //                         ),
  //                         SizedBox(height: 6.h),
  //                         Text(
  //                           waterRefill['description'] as String,
  //                           maxLines: 2,
  //                           overflow: TextOverflow.ellipsis,
  //                           style: TextStyle(fontSize: 13.sp, color: Color(0xFF9E9E9E)),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //
  //               // Status and Volume Info
  //               if (waterRefill['status'] != null || waterRefill['bottle_liters'] != null)
  //                 Padding(
  //                   padding: EdgeInsets.only(top: 12.h),
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       if (waterRefill['status'] != null)
  //                         Container(
  //                           padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
  //                           decoration: BoxDecoration(
  //                             color: waterRefill['status'] == 'Active'
  //                                 ? Colors.green.withOpacity(0.1)
  //                                 : Colors.orange.withOpacity(0.1),
  //                             borderRadius: BorderRadius.circular(12.r),
  //                           ),
  //                           child: Text(
  //                             waterRefill['status'] as String,
  //                             style: TextStyle(
  //                               fontSize: 12.sp,
  //                               fontWeight: FontWeight.w500,
  //                               color: waterRefill['status'] == 'Active'
  //                                   ? Colors.green
  //                                   : Colors.orange,
  //                             ),
  //                           ),
  //                         ),
  //
  //                       if (waterRefill['bottle_liters'] != null)
  //                         Text(
  //                           waterRefill['bottle_liters'] as String,
  //                           style: TextStyle(
  //                             fontSize: 12.sp,
  //                             fontWeight: FontWeight.w500,
  //                             color: Colors.blue,
  //                           ),
  //                         ),
  //                     ],
  //                   ),
  //                 ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }
  Widget _buildWaterRefillsList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      itemCount: ctrl.waterRefills.length,
      itemBuilder: (context, index) {
        final waterRefill = ctrl.waterRefills[index];

        String imageUrl = '';
        if (waterRefill['images'] != null && waterRefill['images'].isNotEmpty) {
          imageUrl = waterRefill['images'][0]['image'] ?? '';
        }

        // Determine product color (for water, we can keep it blue)
        Color productColor = Colors.blue;

        return GestureDetector(
          onTap: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
              builder: (sheetContext) => WaterProductBottomSheet(
                productName: waterRefill['name'] as String,
                productDescription: waterRefill['description'] as String,
                productImage: imageUrl,
                productPrice: waterRefill['price'] ?? 0.0,
                productStatus: waterRefill['status'] as String,
                productImages: waterRefill['images'] as List,
                bottleLiters: waterRefill['bottle_liters'] as String?,
                waterRefillId: int.parse(waterRefill['id']),
                agentId: 3,
              ),
            );
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 16.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8.r,
                  offset: Offset(0, 4.h),
                ),
              ],
            ),
            child: Row(
              children: [
                // Image with colored background
                Container(
                  height: 60.w,
                  width: 60.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: productColor.withOpacity(0.1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: imageUrl.isNotEmpty
                        ? Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Icon(Icons.water_drop, size: 30, color: productColor),
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    )
                        : Icon(Icons.water_drop, size: 30, color: productColor),
                  ),
                ),
                SizedBox(width: 12.w),

                // Product details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              waterRefill['name'] as String,
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          if (waterRefill['status'] != null)
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: waterRefill['status'] == 'Active' ? Colors.green : Colors.orange,
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Text(
                                waterRefill['status'] as String,
                                style: TextStyle(fontSize: 10.sp, color: Colors.white),
                              ),
                            ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        waterRefill['description'] as String,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                      ),
                      SizedBox(height: 6.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "₹${(waterRefill['price'] ?? 0).toStringAsFixed(2)}",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                          if (waterRefill['bottle_liters'] != null)
                            Text(
                              "${waterRefill['bottle_liters']} L",
                              style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }


}