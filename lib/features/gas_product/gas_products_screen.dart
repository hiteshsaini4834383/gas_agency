// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'gas_product_bottom_sheet.dart';
// import 'gas_product_controller.dart';
//
// class GasProductsScreen extends StatelessWidget {
//   // GasProductsScreen({Key? key}) : super(key: key);
//   //
//   // final GasProductController ctrl = Get.put(GasProductController());
//   final bool showOnlyLpg; // ✅ add this flag
//
//   GasProductsScreen({Key? key, this.showOnlyLpg = false}) : super(key: key);
//
//   final GasProductController ctrl = Get.put(GasProductController());
//
//   // Helper method to fix URL escaping
//   String _fixImageUrl(String url) {
//     // Replace escaped characters with normal ones
//     return url.replaceAll(r'\/', '/');
//   }
//
//   // Helper method to get product-specific icon
//   IconData _getProductIcon(String productType) {
//     switch (productType.toLowerCase()) {
//       case 'lpg':
//         return Icons.local_gas_station;
//       case 'water':
//         return Icons.water_drop;
//       case 'grocery':
//         return Icons.shopping_basket;
//       default:
//         return Icons.shopping_bag;
//     }
//   }
//
//   // Helper method to get product-specific color
//   Color _getProductColor(String productType) {
//     switch (productType.toLowerCase()) {
//       case 'lpg':
//         return Colors.orange;
//       case 'water':
//         return Colors.blue;
//       case 'grocery':
//         return Colors.green;
//       default:
//         return Colors.grey;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // ✅ When screen opens, show only LPG products
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (showOnlyLpg) {
//         ctrl.selectedCategory.value = 'LPG';
//       }
//     });
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle(
//         statusBarColor: Colors.transparent,
//         statusBarIconBrightness: Brightness.light,
//         statusBarBrightness: Brightness.light,
//       ),
//       child: Scaffold(
//         body: SafeArea(
//           child: Column(
//             children: [
//               // Top section with background image
//               Stack(
//                 children: [
//                   // Background Image
//                   Container(
//                     width: double.infinity,
//                     height: 100.h,
//                     decoration: BoxDecoration(
//                       image: DecorationImage(
//                         image: AssetImage("assets/images/header.png"),
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//
//                   // Foreground content
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Top Title + Filter icon
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 "LPG Products",
//                                 style: TextStyle(
//                                   fontSize: 20.sp,
//                                   fontWeight: FontWeight.w700,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                             // Container(
//                             //   height: 40.w,
//                             //   width: 40.w,
//                             //   decoration: BoxDecoration(
//                             //     color: Colors.black38,
//                             //     shape: BoxShape.circle,
//                             //   ),
//                             //   child: Icon(Icons.filter_list, color: Colors.white),
//                             // ),
//                           ],
//                         ),
//                         SizedBox(height: 18.h),
//                         // Search Bar
//                         TextField(
//                           onChanged: (val) => ctrl.searchQuery.value = val,
//                           decoration: InputDecoration(
//                             hintText: 'Search your product',
//                             filled: true,
//                             fillColor: Colors.orange,
//                             prefixIcon: Icon(Icons.search, color: Colors.white),
//                             hintStyle: TextStyle(color: Colors.white70),
//                             contentPadding: EdgeInsets.symmetric(vertical: 14.h),
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(12.r),
//                               borderSide: BorderSide.none,
//                             ),
//                           ),
//                           style: TextStyle(color: Colors.white, fontSize: 16.sp),
//                         ),
//                         SizedBox(height: 16.h),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16.h),
//               // Products List
//               Expanded(
//                 child: Container(
//                   color: Colors.white,
//                   child: Column(
//                     children: [
//                       // 🔹 Add Top Margin Here
//                       SizedBox(height: 20.h),
//                       // Category Filter Chips (removed the filters section)
//                       // Padding(
//                       //   padding: const EdgeInsets.symmetric(horizontal: 12.0),
//                       //   child: SizedBox(
//                       //     height: 40.h,
//                       //     child: ListView.builder(
//                       //       scrollDirection: Axis.horizontal,
//                       //       itemCount: ctrl.categories.length,
//                       //       itemBuilder: (_, index) {
//                       //         final category = ctrl.categories[index];
//                       //         return Obx(() {
//                       //           final selected = category == ctrl.selectedCategory.value;
//                       //           return GestureDetector(
//                       //             onTap: () => ctrl.selectedCategory.value = category,
//                       //             child: Container(
//                       //               margin: EdgeInsets.only(right: 8.w),
//                       //               padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//                       //               decoration: BoxDecoration(
//                       //                 color: selected ? Colors.blue : Colors.white70,
//                       //                 borderRadius: BorderRadius.circular(20.r),
//                       //               ),
//                       //               child: Center(
//                       //                 child: Text(
//                       //                   category,
//                       //                   style: TextStyle(
//                       //                     color: selected ? Colors.white : Colors.black87,
//                       //                     fontSize: 14.sp,
//                       //                   ),
//                       //                 ),
//                       //               ),
//                       //             ),
//                       //           );
//                       //         });
//                       //       },
//                       //     ),
//                       //   ),
//                       // ),
//                       // 🔹 Centered Category Filter Chips
//                       // 🔹 Centered Category Filter Chips (fixed GetX usage)
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 12.w),
//                         child: SizedBox(
//                           height: 40.h,
//                           child: Center(
//                             child: ListView.builder(
//                               scrollDirection: Axis.horizontal,
//                               shrinkWrap: true,
//                               physics: const NeverScrollableScrollPhysics(),
//                               itemCount: ctrl.categories.length,
//                               itemBuilder: (_, index) {
//                                 final category = ctrl.categories[index];
//                                 return Obx(() {
//                                   final selected = category == ctrl.selectedCategory.value;
//                                   return GestureDetector(
//                                     onTap: () => ctrl.selectedCategory.value = category,
//                                     child: Container(
//                                       margin: EdgeInsets.symmetric(horizontal: 6.w),
//                                       padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
//                                       decoration: BoxDecoration(
//                                         color: selected ? Colors.blue : Colors.white70,
//                                         borderRadius: BorderRadius.circular(20.r),
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color: Colors.black.withOpacity(0.08),
//                                             blurRadius: 4,
//                                             offset: const Offset(0, 2),
//                                           ),
//                                         ],
//                                       ),
//                                       child: Center(
//                                         child: Text(
//                                           category,
//                                           style: TextStyle(
//                                             color: selected ? Colors.white : Colors.black87,
//                                             fontSize: 14.sp,
//                                             fontWeight: FontWeight.w600,
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 });
//                               },
//                             ),
//                           ),
//                         ),
//                       ),
//
//
//                       // Centered Attractive Text
//                       // Padding(
//                       //   padding: const EdgeInsets.all(16.0),
//                       //   child: Center(
//                       //     child: Text(
//                       //       "🛒 Choose Your Products 🛒",
//                       //       style: TextStyle(
//                       //         fontSize: 18.sp,
//                       //         fontWeight: FontWeight.bold,
//                       //         color: Colors.black87,
//                       //         letterSpacing: 1.2,
//                       //       ),
//                       //       textAlign: TextAlign.center,
//                       //     ),
//                       //   ),
//                       // ),
//
//                       SizedBox(height: 12.h),
//
//                       // Products List
//                       Expanded(
//                         child: Obx(() {
//                           if (ctrl.isLoading.value) {
//                             return const Center(child: CircularProgressIndicator());
//                           }
//
//                           if (ctrl.errorMessage.value.isNotEmpty) {
//                             return Center(
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   Text(
//                                     ctrl.errorMessage.value,
//                                     style: TextStyle(color: Colors.grey),
//                                     textAlign: TextAlign.center,
//                                   ),
//                                   SizedBox(height: 16),
//                                   ElevatedButton(
//                                     onPressed: ctrl.retryFetch,
//                                     child: Text("Retry"),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//
//                           if (ctrl.filteredProducts.isEmpty) {
//                             return const Center(
//                               child: Text(
//                                 "No products found",
//                                 style: TextStyle(color: Colors.grey),
//                               ),
//                             );
//                           }
//
//                           return ListView.builder(
//                             padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
//                             itemCount: ctrl.filteredProducts.length,
//                             itemBuilder: (_, index) {
//                               final product = ctrl.filteredProducts[index];
//                               return GestureDetector(
//                                 onTap: () {
//                                   // Pass selected product to controller
//                                   ctrl.selectedProductId.value = product.id;
//                                   ctrl.selectedProductName.value = product.productName;
//
//                                   showModalBottomSheet(
//                                     context: context,
//                                     isScrollControlled: true,
//                                     backgroundColor: Colors.transparent,
//                                     builder: (context) => GasProductBottomSheet(
//                                       productName: product.productName,
//                                       productDescription: product.description,
//                                       productImage: product.mediaLinks.isNotEmpty ? _fixImageUrl(product.mediaLinks.first) : '',
//                                       productPrice: product.mrpPrice,
//                                       productStatus: product.status,
//                                       productImages: product.mediaLinks.map((url) => _fixImageUrl(url)).toList(),
//                                       productId: product.id,
//                                       productType: product.productType,
//                                       measuringUnit: product.measuringUnit,
//                                       measurement: product.measurement,
//                                       wholesalePrice: product.wholesalePrice,
//                                       stockQuantity: product.stockQuantity,
//                                     ),
//                                   );
//                                 },
//                                 child: Container(
//                                   margin: EdgeInsets.only(bottom: 12.h),
//                                   padding: EdgeInsets.all(12.w),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(12.r),
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black.withOpacity(0.05),
//                                         blurRadius: 6.r,
//                                         offset: Offset(0, 3.h),
//                                       ),
//                                     ],
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       // Product Image
//                                       Container(
//                                         height: 60.w,
//                                         width: 60.w,
//                                         decoration: BoxDecoration(
//                                           borderRadius: BorderRadius.circular(12.r),
//                                           color: _getProductColor(product.productType).withOpacity(0.1),
//                                         ),
//                                         child: ClipRRect(
//                                           borderRadius: BorderRadius.circular(12.r),
//                                           child: product.mediaLinks.isNotEmpty
//                                               ? Image.network(
//                                             _fixImageUrl(product.mediaLinks.first),
//                                             fit: BoxFit.cover,
//                                             errorBuilder: (context, error, stackTrace) {
//                                               debugPrint("Error loading image: $error");
//                                               return Icon(
//                                                 _getProductIcon(product.productType),
//                                                 size: 30.w,
//                                                 color: _getProductColor(product.productType),
//                                               );
//                                             },
//                                             loadingBuilder: (context, child, loadingProgress) {
//                                               if (loadingProgress == null) return child;
//                                               return Center(
//                                                 child: CircularProgressIndicator(
//                                                   strokeWidth: 2,
//                                                   value: loadingProgress.expectedTotalBytes != null
//                                                       ? loadingProgress.cumulativeBytesLoaded /
//                                                       loadingProgress.expectedTotalBytes!
//                                                       : null,
//                                                 ),
//                                               );
//                                             },
//                                           )
//                                               : Icon(
//                                             _getProductIcon(product.productType),
//                                             size: 30.w,
//                                             color: _getProductColor(product.productType),
//                                           ),
//                                         ),
//                                       ),
//                                       SizedBox(width: 12.w),
//                                       Expanded(
//                                         child: Column(
//                                           crossAxisAlignment: CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               children: [
//                                                 Expanded(
//                                                   child: Text(
//                                                     product.productName,
//                                                     style: TextStyle(
//                                                       fontSize: 16.sp,
//                                                       fontWeight: FontWeight.w600,
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 Container(
//                                                   padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
//                                                   decoration: BoxDecoration(
//                                                     color: _getStatusColor(product.status),
//                                                     borderRadius: BorderRadius.circular(10.r),
//                                                   ),
//                                                   child: Text(
//                                                     product.status,
//                                                     style: TextStyle(
//                                                       fontSize: 10.sp,
//                                                       color: Colors.white,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                             SizedBox(height: 4.h),
//                                             Text(
//                                               product.description,
//                                               maxLines: 2,
//                                               overflow: TextOverflow.ellipsis,
//                                               style: TextStyle(
//                                                 fontSize: 14.sp,
//                                                 color: Colors.grey[600],
//                                               ),
//                                             ),
//                                             SizedBox(height: 4.h),
//                                             Row(
//                                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                               children: [
//                                                 Text(
//                                                   "₹${product.mrpPrice.toStringAsFixed(2)}",
//                                                   style: TextStyle(
//                                                     fontSize: 14.sp,
//                                                     fontWeight: FontWeight.bold,
//                                                     color: Colors.blue,
//                                                   ),
//                                                 ),
//                                                 Text(
//                                                   "${product.measurement}${product.measuringUnit}",
//                                                   style: TextStyle(
//                                                     fontSize: 12.sp,
//                                                     color: Colors.grey[600],
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           );
//                         }),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'active':
//         return Colors.green;
//       case 'inactive':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'gas_product_bottom_sheet.dart';
import 'gas_product_controller.dart';

class GasProductsScreen extends StatelessWidget {
  final String productType; // ✅ 'LPG', 'Water', or 'Grocery'
  final String screenTitle; // ✅ Dynamic screen title

  GasProductsScreen({
    Key? key,
    required this.productType,
    required this.screenTitle,
  }) : super(key: key);

  final GasProductController ctrl = Get.put(GasProductController());

  // Helper method to fix URL escaping
  String _fixImageUrl(String url) {
    return url.replaceAll(r'\/', '/');
  }

  // Helper method to get product-specific icon
  IconData _getProductIcon(String productType) {
    switch (productType.toLowerCase()) {
      case 'lpg':
        return Icons.local_gas_station;
      case 'water':
        return Icons.water_drop;
      case 'grocery':
        return Icons.shopping_basket;
      default:
        return Icons.shopping_bag;
    }
  }

  // Helper method to get product-specific color
  Color _getProductColor(String productType) {
    switch (productType.toLowerCase()) {
      case 'lpg':
        return Colors.orange;
      case 'water':
        return Colors.blue;
      case 'grocery':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    // ✅ Set the selected category when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ctrl.selectedCategory.value = productType;
    });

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
                        // ✅ Dynamic Title
                        Text(
                          screenTitle,
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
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
              // Products List
              Expanded(
                child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      SizedBox(height: 20.h),

                      // ✅ Category Filter Chips - centered
                      // Padding(
                      //   padding: EdgeInsets.symmetric(horizontal: 12.w),
                      //   child: SizedBox(
                      //     height: 40.h,
                      //     child: Center(
                      //       child: ListView.builder(
                      //         scrollDirection: Axis.horizontal,
                      //         shrinkWrap: true,
                      //         physics: const NeverScrollableScrollPhysics(),
                      //         itemCount: ctrl.categories.length,
                      //         itemBuilder: (_, index) {
                      //           final category = ctrl.categories[index];
                      //           return Obx(() {
                      //             final selected = category == ctrl.selectedCategory.value;
                      //             return GestureDetector(
                      //               onTap: () => ctrl.selectedCategory.value = category,
                      //               child: Container(
                      //                 margin: EdgeInsets.symmetric(horizontal: 6.w),
                      //                 padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
                      //                 decoration: BoxDecoration(
                      //                   color: selected ? Colors.blue : Colors.white70,
                      //                   borderRadius: BorderRadius.circular(20.r),
                      //                   boxShadow: [
                      //                     BoxShadow(
                      //                       color: Colors.black.withOpacity(0.08),
                      //                       blurRadius: 4,
                      //                       offset: const Offset(0, 2),
                      //                     ),
                      //                   ],
                      //                 ),
                      //                 child: Center(
                      //                   child: Text(
                      //                     category,
                      //                     style: TextStyle(
                      //                       color: selected ? Colors.white : Colors.black87,
                      //                       fontSize: 14.sp,
                      //                       fontWeight: FontWeight.w600,
                      //                     ),
                      //                   ),
                      //                 ),
                      //               ),
                      //             );
                      //           });
                      //         },
                      //       ),
                      //     ),
                      //   ),
                      // ),

                      SizedBox(height: 12.h),

                      // Products List
                      Expanded(
                        child: Obx(() {
                          if (ctrl.isLoading.value) {
                            return const Center(child: CircularProgressIndicator());
                          }

                          if (ctrl.errorMessage.value.isNotEmpty) {
                            return Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    ctrl.errorMessage.value,
                                    style: TextStyle(color: Colors.grey),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 16),
                                  ElevatedButton(
                                    onPressed: ctrl.retryFetch,
                                    child: Text("Retry"),
                                  ),
                                ],
                              ),
                            );
                          }

                          if (ctrl.filteredProducts.isEmpty) {
                            return const Center(
                              child: Text(
                                "No products found",
                                style: TextStyle(color: Colors.grey),
                              ),
                            );
                          }

                          return ListView.builder(
                            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                            itemCount: ctrl.filteredProducts.length,
                            itemBuilder: (_, index) {
                              final product = ctrl.filteredProducts[index];
                              return GestureDetector(
                                onTap: () {
                                  ctrl.selectedProductId.value = product.id;
                                  ctrl.selectedProductName.value = product.productName;

                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) => GasProductBottomSheet(
                                      productName: product.productName,
                                      productDescription: product.description,
                                      productImage: product.mediaLinks.isNotEmpty ? _fixImageUrl(product.mediaLinks.first) : '',
                                      productPrice: product.mrpPrice,
                                      productStatus: product.status,
                                      productImages: product.mediaLinks.map((url) => _fixImageUrl(url)).toList(),
                                      productId: product.id,
                                      productType: product.productType,
                                      measuringUnit: product.measuringUnit,
                                      measurement: product.measurement,
                                      wholesalePrice: product.wholesalePrice,
                                      stockQuantity: product.stockQuantity,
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
                                      // Product Image
                                      Container(
                                        height: 60.w,
                                        width: 60.w,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12.r),
                                          color: _getProductColor(product.productType).withOpacity(0.1),
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(12.r),
                                          child: product.mediaLinks.isNotEmpty
                                              ? Image.network(
                                            _fixImageUrl(product.mediaLinks.first),
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Icon(
                                                _getProductIcon(product.productType),
                                                size: 30.w,
                                                color: _getProductColor(product.productType),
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
                                            _getProductIcon(product.productType),
                                            size: 30.w,
                                            color: _getProductColor(product.productType),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Text(
                                                    product.productName,
                                                    style: TextStyle(
                                                      fontSize: 16.sp,
                                                      fontWeight: FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                                                  decoration: BoxDecoration(
                                                    color: _getStatusColor(product.status),
                                                    borderRadius: BorderRadius.circular(10.r),
                                                  ),
                                                  child: Text(
                                                    product.status,
                                                    style: TextStyle(
                                                      fontSize: 10.sp,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 4.h),
                                            Text(
                                              product.description,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                color: Colors.grey[600],
                                              ),
                                            ),
                                            SizedBox(height: 4.h),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  "₹${product.mrpPrice.toStringAsFixed(2)}",
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.blue,
                                                  ),
                                                ),
                                                Text(
                                                  "${product.measurement}${product.measuringUnit}",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: Colors.grey[600],
                                                  ),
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

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return Colors.green;
      case 'inactive':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}