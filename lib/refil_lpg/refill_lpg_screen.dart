
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../features/new_connection/gas_product_bottom_sheet.dart';
import '../features/refill_water/water_refill_history_screen.dart';
import 'refill_lpg_controller.dart';

class RefillLpgScreen extends StatelessWidget {
  RefillLpgScreen({Key? key}) : super(key: key);

  final RefillLpgController ctrl = Get.put(RefillLpgController());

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
                        valueColor: AlwaysStoppedAnimation(Color(0xFFFF6B3D)),
                      ),
                    );
                  }

                  if (ctrl.errorMessage.value.isNotEmpty) {
                    return _buildMessageView(ctrl.errorMessage.value);
                  }

                  if (ctrl.cylinders.isEmpty) {
                    return _buildMessageView('No gas connections found. Please apply for a new connection.');
                  }

                  return _buildCylindersList();
                }),
              ),

            ],
          ),
        ),
      ),
    );
  }

  // Widget _buildTopBar(BuildContext context) {
  //   return Container(
  //     width: double.infinity,
  //     padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
  //     color: Color(0xFFF8F9FA),
  //     child: Row(
  //       children: [
  //         GestureDetector(
  //           onTap: () => Navigator.pop(context),
  //           child: Container(
  //             width: 48.w,
  //             height: 48.h,
  //             decoration: BoxDecoration(
  //               color: Colors.white,
  //               shape: BoxShape.circle,
  //               boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: Offset(0, 2))],
  //             ),
  //             child: Icon(Icons.arrow_back, color: Colors.black, size: 20),
  //           ),
  //         ),
  //         SizedBox(width: 16.w),
  //         Text(
  //           "Select Your Cylinder Type",
  //           style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600, color: Colors.black),
  //         ),
  //       ],
  //     ),
  //   );
  // }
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
                "Select Your Cylinder Type",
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
            Icon(Icons.info_outline, size: 80, color: Colors.orange),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w500, color: Colors.black87),
            ),
            SizedBox(height: 24.h),
            ElevatedButton(
              onPressed: () => Get.toNamed('/new-connection'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF6B3D),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
              ),
              child: Text("Apply for New Connection"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCylindersList() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      itemCount: ctrl.cylinders.length,
      itemBuilder: (_, index) {
        final cylinder = ctrl.cylinders[index];
        return GestureDetector(
          onTap: () {
            // Show bottom sheet with cylinder details
            // Uncomment if needed
          },
          child: Container(
            margin: EdgeInsets.only(bottom: 16.h),
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12.r, offset: Offset(0, 2.h))],
            ),
            child: Row(
              children: [
                // Cylinder Image
                Container(
                  height: 70.w,
                  width: 70.w,
                  decoration: BoxDecoration(color: Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(12.r)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.asset(
                      cylinder['image'] as String,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => Icon(Icons.propane_tank, size: 40, color: Colors.orange),
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(cylinder['name'] as String,
                          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.black)),
                      SizedBox(height: 6.h),
                      Text(cylinder['description'] as String,
                          maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13.sp, color: Color(0xFF9E9E9E))),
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
