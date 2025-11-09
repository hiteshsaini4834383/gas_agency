// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// import 'new_connection_form.dart';
//
// class GasProductBottomSheet extends StatelessWidget {
//   final String productName;
//   final String productDescription;
//   final String productImage;
//   final double productPrice;
//   final String gasType;
//   final String cylinderWeight;
//
//   const GasProductBottomSheet({
//     Key? key,
//     required this.productName,
//     required this.productDescription,
//     required this.productImage,
//     required this.productPrice,
//     required this.gasType,
//     required this.cylinderWeight,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return DraggableScrollableSheet(
//       initialChildSize: 0.7,
//       minChildSize: 0.5,
//       maxChildSize: 0.95,
//       builder: (_, scrollController) => Container(
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(24.r),
//             topRight: Radius.circular(24.r),
//           ),
//         ),
//         child: SingleChildScrollView(
//           controller: scrollController,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Handle indicator
//               Container(
//                 width: 40.w,
//                 height: 4.h,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(2.r),
//                 ),
//               ),
//               SizedBox(height: 24.h),
//
//               // Product Image
//               Container(
//                 height: 180.h,
//                 width: 180.w,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12.r),
//                   color: Colors.grey[200],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(12.r),
//                   child: productImage.isNotEmpty
//                       ? (productImage.startsWith('http') || productImage.startsWith('https')
//                       ? Image.network(
//                     productImage,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Icon(
//                         Icons.gas_meter,
//                         size: 80.w,
//                         color: Colors.grey,
//                       );
//                     },
//                     loadingBuilder: (context, child, loadingProgress) {
//                       if (loadingProgress == null) return child;
//                       return Center(
//                         child: CircularProgressIndicator(
//                           value: loadingProgress.expectedTotalBytes != null
//                               ? loadingProgress.cumulativeBytesLoaded /
//                               loadingProgress.expectedTotalBytes!
//                               : null,
//                         ),
//                       );
//                     },
//                   )
//                       : Image.asset(
//                     productImage,
//                     fit: BoxFit.cover,
//                     errorBuilder: (context, error, stackTrace) {
//                       return Icon(
//                         Icons.gas_meter,
//                         size: 80.w,
//                         color: Colors.grey,
//                       );
//                     },
//                   ))
//                       : Icon(
//                     Icons.gas_meter,
//                     size: 80.w,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 24.h),
//
//               // Product Name
//               Text(
//                 productName,
//                 style: TextStyle(
//                   fontSize: 20.sp,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 16.h),
//
//               // Product Description
//               Text(
//                 productDescription,
//                 style: TextStyle(
//                   fontSize: 16.sp,
//                   color: Colors.grey[600],
//                   height: 1.5,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 24.h),
//
//               // Price
//               Text(
//                 "₹${productPrice.toStringAsFixed(2)}",
//                 style: TextStyle(
//                   fontSize: 24.sp,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.orange,
//                 ),
//               ),
//               SizedBox(height: 32.h),
//
//               // Additional Details Section - NOW DYNAMIC
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(16.w),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[50],
//                   borderRadius: BorderRadius.circular(12.r),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Product Details",
//                       style: TextStyle(
//                         fontSize: 18.sp,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     SizedBox(height: 12.h),
//                     _buildDetailRow("Gas Type", gasType),
//                     _buildDetailRow("Weight", cylinderWeight),
//                     _buildDetailRow("Price", "₹${productPrice.toStringAsFixed(2)}"),
//
//                   ],
//                 ),
//               ),
//               SizedBox(height: 32.h),
//
//               // Continue Button
//               SizedBox(
//                 width: double.infinity,
//                 height: 50.h,
//                 child: ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context);
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => NewConnectionFormScreen(),
//                       ),
//                     );
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.orange,
//                     foregroundColor: Colors.white,
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12.r),
//                     ),
//                   ),
//                   child: Text(
//                     "CONTINUE",
//                     style: TextStyle(
//                       fontSize: 16.sp,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//               SizedBox(height: 20.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 8.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 14.sp,
//               color: Colors.grey[600],
//             ),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 14.sp,
//               fontWeight: FontWeight.w500,
//               color: Colors.black87,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'new_connection_form.dart';

class GasProductBottomSheet extends StatelessWidget {
  final String productName;
  final String productDescription;
  final String productImage;
  final double productPrice;
  final String gasType;
  final String cylinderWeight;

  const GasProductBottomSheet({
    Key? key,
    required this.productName,
    required this.productDescription,
    required this.productImage,
    required this.productPrice,
    required this.gasType,
    required this.cylinderWeight,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double sheetHeight = MediaQuery.of(context).size.height * 0.7;

    return Container(
      height: sheetHeight,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, Colors.orange.shade50],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: Column(
        children: [
          // Handle bar
          Padding(
            padding: EdgeInsets.only(top: 10.h, bottom: 14.h),
            child: Container(
              width: 45.w,
              height: 5.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image + Info Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14.r),
                        child: productImage.isNotEmpty
                            ? Image.network(
                          productImage,
                          height: 90.h,
                          width: 90.w,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Icon(
                            Icons.gas_meter,
                            size: 50.w,
                            color: Colors.grey,
                          ),
                        )
                            : Icon(
                          Icons.gas_meter,
                          size: 50.w,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              productName,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              "₹${productPrice.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontSize: 18.sp,
                                color: Colors.orange,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              productDescription,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: Colors.grey[600],
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  SizedBox(height: 22.h),

                  // // Product Details
                  // Container(
                  //   width: double.infinity,
                  //   padding: EdgeInsets.all(16.w),
                  //   decoration: BoxDecoration(
                  //     color: Colors.white,
                  //     borderRadius: BorderRadius.circular(14.r),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: Colors.black12,
                  //         blurRadius: 8,
                  //         offset: const Offset(0, 3),
                  //       ),
                  //     ],
                  //   ),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.start,
                  //     children: [
                  //       Text(
                  //         "Product Details",
                  //         style: TextStyle(
                  //           fontSize: 16.sp,
                  //           fontWeight: FontWeight.bold,
                  //           color: Colors.black87,
                  //         ),
                  //       ),
                  //       SizedBox(height: 12.h),
                  //       _buildDetailRow("Gas Type", gasType),
                  //       _buildDetailRow("Weight", cylinderWeight),
                  //       _buildDetailRow(
                  //           "Price", "₹${productPrice.toStringAsFixed(2)}"),
                  //     ],
                  //   ),
                  // ),
                  // 🌟 Product Details (Enhanced UI)
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.2),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                      border: Border.all(color: Colors.orange.shade100, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🌈 Header with gradient background (Centered Text)
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.orange.shade400, Colors.orange.shade600],
                            ),
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center, // 👈 Center the content
                            children: [
                              Icon(Icons.info_outline, color: Colors.white, size: 20.sp),
                              SizedBox(width: 8.w),
                              Text(
                                "Product Details",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 16.h),

                        // Detail rows with icons
                        _buildDetailRowWithIcon(
                          icon: Icons.local_gas_station,
                          label: "Gas Type",
                          value: gasType,
                        ),
                        Divider(color: Colors.grey.shade200, height: 12.h),

                        _buildDetailRowWithIcon(
                          icon: Icons.scale,
                          label: "Weight",
                          value: cylinderWeight,
                        ),
                        Divider(color: Colors.grey.shade200, height: 12.h),

                        _buildDetailRowWithIcon(
                          icon: Icons.currency_rupee,
                          label: "Price",
                          value: "₹${productPrice.toStringAsFixed(2)}",
                        ),
                      ],
                    ),
                  ),

                ],
              ),
            ),
          ),

          // Continue Button fixed at bottom
          Padding(
            padding: EdgeInsets.fromLTRB(18.w, 10.h, 18.w, 50.h),
            child: SizedBox(
              width: double.infinity,
              height: 40.h,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NewConnectionFormScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  elevation: 4,
                ),
                child: Text(
                  "CONTINUE",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildDetailRowWithIcon({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 6.h),
      child: Row(
        children: [
          Icon(icon, color: Colors.orange, size: 20.sp),
          SizedBox(width: 10.w),
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

}


