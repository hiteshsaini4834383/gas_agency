
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'gas_product_bottom_sheet.dart';
import 'new_connection_controller.dart';

class NewConnectionScreen extends StatelessWidget {
  NewConnectionScreen({Key? key}) : super(key: key);

  final NewConnectionController ctrl = Get.put(NewConnectionController());

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              // Top section with background image
              Stack(
                children: [
                  // Background Image
                  Container(
                    width: double.infinity,
                    height: 100.h,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/header.png"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Foreground content
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top Title + Filter icon
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "New GAS Connection List",
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Container(
                              height: 40.w,
                              width: 40.w,
                              decoration: BoxDecoration(
                                color: Colors.black38,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(Icons.filter_list, color: Colors.white),
                            ),
                          ],
                        ),
                        SizedBox(height: 18.h),
                        // Search Bar
                        TextField(
                          onChanged: (val) => ctrl.searchQuery.value = val,
                          decoration: InputDecoration(
                            hintText: 'Search your product',
                            filled: true,
                            fillColor: Colors.orange,
                            prefixIcon: Icon(Icons.search, color: Colors.white),
                            hintStyle: TextStyle(color: Colors.white70),
                            contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          style: TextStyle(color: Colors.white, fontSize: 16.sp),
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              // Cylinder List
              Expanded(
                child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      // // Filter Chips
                      // Padding(
                      //   padding: const EdgeInsets.all(16.0),
                      //   child: SizedBox(
                      //     height: 40.h,
                      //     child: ListView.builder(
                      //       scrollDirection: Axis.horizontal,
                      //       itemCount: ctrl.filters.length,
                      //       itemBuilder: (_, index) {
                      //         final filter = ctrl.filters[index];
                      //         return Obx(() {
                      //           final selected = filter == ctrl.selectedFilter.value;
                      //           return GestureDetector(
                      //             onTap: () => ctrl.selectedFilter.value = filter,
                      //             child: Container(
                      //               margin: EdgeInsets.only(right: 8.w),
                      //               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      //               decoration: BoxDecoration(
                      //                 color: selected ? Colors.black87 : Colors.white70,
                      //                 borderRadius: BorderRadius.circular(20.r),
                      //               ),
                      //               child: Center(
                      //                 child: Text(
                      //                   filter,
                      //                   style: TextStyle(
                      //                     color: selected ? Colors.white : Colors.black87,
                      //                     fontSize: 14.sp,
                      //                   ),
                      //                 ),
                      //               ),
                      //             ),
                      //           );
                      //         });
                      //       },
                      //     ),
                      //   ),
                      // ),
                      // Centered Attractive Text
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child: Text(
                            "🔥 Choose Your LPG 🔥",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                              letterSpacing: 1.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),


                      SizedBox(height: 12.h),

                      // Cylinder List
                      Expanded(
                        child: Obx(() {
                          if (ctrl.isLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          if (ctrl.filteredCylinders.isEmpty) {
                            return const Center(
                              child: Text(
                                "No gas connections found",
                                style: TextStyle(color: Colors.grey),
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                            itemCount: ctrl.filteredCylinders.length,
                            itemBuilder: (_, index) {
                              final cylinder = ctrl.filteredCylinders[index];
                              return GestureDetector(
                                // onTap: () {
                                //   showModalBottomSheet(
                                //     context: context,
                                //     isScrollControlled: true,
                                //     backgroundColor: Colors.transparent,
                                //     builder: (context) => GasProductBottomSheet(
                                //       productName: cylinder.name,
                                //       productDescription: cylinder.description,
                                //       productImage: cylinder.image ?? '',
                                //       productPrice: 12000.00,
                                //     ),
                                //   );
                                // },
                                onTap: () {
                                  // Pass selected gas connection to controller
                                  ctrl.selectedGasConnectionId.value = cylinder.id;
                                  ctrl.selectedGasCompany.value = cylinder.name;

                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) => GasProductBottomSheet(
                                      productName: cylinder.name,
                                      productDescription: cylinder.description,
                                      productImage: cylinder.image ?? '',
                                      productPrice: cylinder.price?.toDouble() ?? 0.0,  // Use actual price
                                      gasType: cylinder.gasType ?? 'LPG',  // Use actual gas type
                                      cylinderWeight: cylinder.cylinderWeight ?? '14.2 KG',  // Use actual weight
                                    ),
                                  );
                                },
                                child: Container(
                                  margin: EdgeInsets.only(bottom: 12.h),
                                  padding: EdgeInsets.all(12.w),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 6.r,
                                        offset: Offset(0, 3.h),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      // ✅ Fixed Image Display
                                      Container(
                                        height: 60.w,
                                        width: 60.w,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12.r),
                                          color: Colors.grey[200],
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(12.r),
                                          child: cylinder.image != null && cylinder.image!.isNotEmpty
                                              ? Image.network(
                                            cylinder.image!,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Icon(
                                                Icons.gas_meter,
                                                size: 30.w,
                                                color: Colors.grey,
                                              );
                                            },
                                            loadingBuilder: (context, child, loadingProgress) {
                                              if (loadingProgress == null) return child;
                                              return Center(
                                                child: CircularProgressIndicator(
                                                  strokeWidth: 2,
                                                  value: loadingProgress.expectedTotalBytes != null
                                                      ? loadingProgress.cumulativeBytesLoaded /
                                                      loadingProgress.expectedTotalBytes!
                                                      : null,
                                                ),
                                              );
                                            },
                                          )
                                              : Icon(
                                            Icons.gas_meter,
                                            size: 30.w,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              cylinder.name,
                                              style: TextStyle(
                                                fontSize: 16.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            SizedBox(height: 4.h),
                                            Text(
                                              cylinder.description,
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                color: Colors.grey[600],
                                              ),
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
                        }),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}