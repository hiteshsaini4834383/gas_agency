//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'water_refill_form_screen.dart';
//
//
// class WaterProductBottomSheet extends StatefulWidget {
//   final String productName;
//   final String productDescription;
//   final String productImage;
//   // final double productPrice;
//   final num productPrice; // This accepts both int and double
//   final String productStatus;
//   final List productImages;
//   final String? bottleLiters;
//   final int waterRefillId;
//   final int agentId;
//
//   const WaterProductBottomSheet({
//     Key? key,
//     required this.productName,
//     required this.productDescription,
//     required this.productImage,
//     required this.productPrice,
//     required this.productStatus,
//     required this.productImages,
//     required this.waterRefillId,
//     required this.agentId,
//     this.bottleLiters,
//   }) : super(key: key);
//
//   @override
//   State<WaterProductBottomSheet> createState() =>
//       _WaterProductBottomSheetState();
// }
//
// class _WaterProductBottomSheetState extends State<WaterProductBottomSheet> {
//   int quantity = 1; // default quantity
//
//   @override
//   Widget build(BuildContext context) {
//     return FractionallySizedBox(
//       heightFactor: 0.7,
//       child: Container(
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(26.r),
//             topRight: Radius.circular(26.r),
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 10,
//               offset: Offset(0, -3),
//             ),
//           ],
//         ),
//         child: SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               // Handle Indicator
//               Container(
//                 width: 45.w,
//                 height: 5.h,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(3.r),
//                 ),
//               ),
//               SizedBox(height: 20.h),
//
//               // Product Image
//               if (widget.productImages.isNotEmpty)
//                 Container(
//                   height: 140.h,
//                   child: PageView.builder(
//                     itemCount: widget.productImages.length,
//                     itemBuilder: (context, index) {
//                       return Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 4.w),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(16.r),
//                           child: CachedNetworkImage(
//                             imageUrl: widget.productImages[index]['image'] ??
//                                 widget.productImage,
//                             fit: BoxFit.contain,
//                             placeholder: (context, url) =>
//                                 Center(child: CircularProgressIndicator(color: Colors.blueAccent)),
//                             errorWidget: (context, url, error) => Container(
//                               color: Colors.blue.shade50,
//                               child: Icon(Icons.water_drop,
//                                   size: 70.w, color: Colors.blue),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 )
//               else
//                 Container(
//                   height: 160.h,
//                   width: 160.w,
//                   decoration: BoxDecoration(
//                     color: Colors.blue.shade50,
//                     borderRadius: BorderRadius.circular(16.r),
//                   ),
//                   child: Icon(Icons.water_drop,
//                       size: 70.w, color: Colors.blueAccent),
//                 ),
//
//               SizedBox(height: 20.h),
//
//               // Product Name
//               Text(
//                 widget.productName,
//                 style: TextStyle(
//                   fontSize: 20.sp,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 8.h),
//
//               // Product Description
//               Text(
//                 widget.productDescription,
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   color: Colors.grey[600],
//                   height: 1.4,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               SizedBox(height: 16.h),
//
//               // Status Badge
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
//                 decoration: BoxDecoration(
//                   color: widget.productStatus == 'Active'
//                       ? Colors.green.withOpacity(0.15)
//                       : Colors.orange.withOpacity(0.15),
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//                 child: Text(
//                   widget.productStatus,
//                   style: TextStyle(
//                     fontSize: 13.sp,
//                     fontWeight: FontWeight.w600,
//                     color: widget.productStatus == 'Active'
//                         ? Colors.green
//                         : Colors.orange,
//                   ),
//                 ),
//               ),
//
//               SizedBox(height: 18.h),
//
//               // Price Display
//               if (widget.productPrice > 0)
//                 Text(
//                   "₹${widget.productPrice.toStringAsFixed(2)}",
//                   style: TextStyle(
//                     fontSize: 24.sp,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blue,
//                   ),
//                 ),
//
//               SizedBox(height: 26.h),
//
//               // Quantity Selector
//               // Container(
//               //   padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
//               //   decoration: BoxDecoration(
//               //     color: Colors.grey[100],
//               //     borderRadius: BorderRadius.circular(12.r),
//               //   ),
//               //   child: Row(
//               //     mainAxisAlignment: MainAxisAlignment.center,
//               //     children: [
//               //       // Minus Button
//               //       IconButton(
//               //         onPressed: () {
//               //           if (quantity > 1) {
//               //             setState(() {
//               //               quantity--;
//               //             });
//               //           }
//               //         },
//               //         icon: Icon(Icons.remove, color: Colors.blueAccent),
//               //       ),
//               //       SizedBox(width: 16.w),
//               //       Text(
//               //         quantity.toString(),
//               //         style: TextStyle(
//               //             fontSize: 18.sp,
//               //             fontWeight: FontWeight.bold,
//               //             color: Colors.black87),
//               //       ),
//               //       SizedBox(width: 16.w),
//               //       // Plus Button
//               //       IconButton(
//               //         onPressed: () {
//               //           setState(() {
//               //             quantity++;
//               //           });
//               //         },
//               //         icon: Icon(Icons.add, color: Colors.blueAccent),
//               //       ),
//               //     ],
//               //   ),
//               // ),
// // Quantity Selector (Modern Card Style)
//               Container(
//                 padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 6,
//                       offset: Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     // Minus Button
//                     GestureDetector(
//                       onTap: () {
//                         if (quantity > 1) {
//                           setState(() {
//                             quantity--;
//                           });
//                         }
//                       },
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.blueAccent.withOpacity(0.1),
//                           shape: BoxShape.circle,
//                         ),
//                         padding: EdgeInsets.all(8.w),
//                         child: Icon(Icons.remove, color: Colors.blueAccent, size: 20.sp),
//                       ),
//                     ),
//                     SizedBox(width: 24.w),
//                     // Quantity Text
//                     Text(
//                       quantity.toString(),
//                       style: TextStyle(
//                         fontSize: 20.sp,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     SizedBox(width: 24.w),
//                     // Plus Button
//                     GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           quantity++;
//                         });
//                       },
//                       child: Container(
//                         decoration: BoxDecoration(
//                           color: Colors.blueAccent.withOpacity(0.1),
//                           shape: BoxShape.circle,
//                         ),
//                         padding: EdgeInsets.all(8.w),
//                         child: Icon(Icons.add, color: Colors.blueAccent, size: 20.sp),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               SizedBox(height: 28.h),
//
//               // Action Buttons
//               Row(
//                 children: [
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () => Navigator.pop(context),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.grey[200],
//                         foregroundColor: Colors.black87,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                       ),
//                       child: Text(
//                         "Cancel",
//                         style: TextStyle(
//                             fontSize: 15.sp, fontWeight: FontWeight.w600),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 14.w),
//                   Expanded(
//                     child: ElevatedButton(
//                       onPressed: () {
//                         Navigator.pop(context);
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => WaterRefillFormScreen(
//                               waterRefillId: widget.waterRefillId,
//                               agentId: widget.agentId,
//                               productName: widget.productName,
//                               // quantity: quantity, // pass selected quantity
//                             ),
//                           ),
//                         );
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueAccent,
//                         foregroundColor: Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                       ),
//                       child: Text(
//                         "Refill Now",
//                         style: TextStyle(
//                             fontSize: 15.sp, fontWeight: FontWeight.w600),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//               SizedBox(height: 16.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'water_refill_form_screen.dart';

class WaterProductBottomSheet extends StatefulWidget {
  final String productName;
  final String productDescription;
  final String productImage;
  final num productPrice; // This accepts both int and double
  final String productStatus;
  final List productImages;
  final String? bottleLiters;
  final int waterRefillId;
  final int agentId;

  const WaterProductBottomSheet({
    Key? key,
    required this.productName,
    required this.productDescription,
    required this.productImage,
    required this.productPrice,
    required this.productStatus,
    required this.productImages,
    required this.waterRefillId,
    required this.agentId,
    this.bottleLiters,
  }) : super(key: key);

  @override
  State<WaterProductBottomSheet> createState() =>
      _WaterProductBottomSheetState();
}

class _WaterProductBottomSheetState extends State<WaterProductBottomSheet> {
  int quantity = 1; // default quantity

  // ✅ ADDED method to decrease quantity
  void _decreaseQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  // ✅ ADDED method to increase quantity
  void _increaseQuantity() {
    // NOTE: stockQuantity is not available in this widget.
    // If you add stockQuantity to this widget, you can add the check here.
    setState(() {
      quantity++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.7,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(26.r),
            topRight: Radius.circular(26.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle Indicator
              Container(
                width: 45.w,
                height: 5.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),
              SizedBox(height: 20.h),

              // Product Image
              if (widget.productImages.isNotEmpty)
                Container(
                  height: 140.h,
                  child: PageView.builder(
                    itemCount: widget.productImages.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: CachedNetworkImage(
                            imageUrl: widget.productImages[index]['image'] ??
                                widget.productImage,
                            fit: BoxFit.contain,
                            placeholder: (context, url) =>
                                Center(child: CircularProgressIndicator(color: Colors.blueAccent)),
                            errorWidget: (context, url, error) => Container(
                              color: Colors.blue.shade50,
                              child: Icon(Icons.water_drop,
                                  size: 70.w, color: Colors.blue),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              else
                Container(
                  height: 160.h,
                  width: 160.w,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Icon(Icons.water_drop,
                      size: 70.w, color: Colors.blueAccent),
                ),

              SizedBox(height: 20.h),

              // Product Name
              Text(
                widget.productName,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),

              // Product Description
              Text(
                widget.productDescription,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16.h),

              // Status Badge
              // Container(
              //   padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
              //   decoration: BoxDecoration(
              //     color: widget.productStatus == 'Active'
              //         ? Colors.green.withOpacity(0.15)
              //         : Colors.orange.withOpacity(0.15),
              //     borderRadius: BorderRadius.circular(10.r),
              //   ),
              //   child: Text(
              //     widget.productStatus,
              //     style: TextStyle(
              //       fontSize: 13.sp,
              //       fontWeight: FontWeight.w600,
              //       color: widget.productStatus == 'Active'
              //           ? Colors.green
              //           : Colors.orange,
              //     ),
              //   ),
              // ),

              SizedBox(height: 18.h),

              // Price Display
              if (widget.productPrice > 0)
                Text(
                  "₹${widget.productPrice.toDouble().toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),

              SizedBox(height: 26.h),

              // ❌ REMOVED Old Quantity Selector

              // ✅ NEW Quantity Selector (matching the Gas sheet's design)
              _buildQuantitySelector(),

              SizedBox(height: 28.h),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[200],
                        foregroundColor: Colors.black87,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(
                            fontSize: 15.sp, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  SizedBox(width: 14.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => WaterRefillFormScreen(
                              waterRefillId: widget.waterRefillId,
                              agentId: widget.agentId,
                              productName: widget.productName,
                              // quantity: quantity, // ✅ Pass the selected quantity
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        "Refill Now",
                        style: TextStyle(
                            fontSize: 15.sp, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ ADDED New Quantity Selector Widget (adapted for blue theme)
  Widget _buildQuantitySelector() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // Keep the row compact
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Decrease Button
          IconButton(
            icon: Icon(Icons.remove, color: Colors.black54),
            onPressed: _decreaseQuantity,
          ),
          SizedBox(width: 10.w),
          // Quantity Text
          Text(
            "$quantity",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(width: 10.w),
          // Increase Button
          IconButton(
            icon: Icon(Icons.add, color: Colors.blueAccent), // 🎨 Adapted to blue
            onPressed: _increaseQuantity,
          ),
        ],
      ),
    );
  }
}