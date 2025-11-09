//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../core/api_service.dart';
//
// class GasProductBottomSheet extends StatelessWidget {
//   final String productName;
//   final String productDescription;
//   final String productImage;
//   final double productPrice;
//   final String productStatus;
//   final List productImages;
//   final int productId;
//   final String productType;
//   final String measuringUnit;
//   final double measurement;
//   final double wholesalePrice;
//   final int stockQuantity;
//
//   const GasProductBottomSheet({
//     Key? key,
//     required this.productName,
//     required this.productDescription,
//     required this.productImage,
//     required this.productPrice,
//     required this.productStatus,
//     required this.productImages,
//     required this.productId,
//     required this.productType,
//     required this.measuringUnit,
//     required this.measurement,
//     required this.wholesalePrice,
//     required this.stockQuantity,
//   }) : super(key: key);
//
//   String _fixImageUrl(String url) => url.replaceAll(r'\/', '/');
//
//   IconData _getProductIcon(String type) {
//     switch (type.toLowerCase()) {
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
//   Color _getProductColor(String type) {
//     switch (type.toLowerCase()) {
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
//     return DraggableScrollableSheet(
//       initialChildSize: 0.75,
//       minChildSize: 0.75,
//       maxChildSize: 0.95,
//       builder: (_, scrollController) => Container(
//         padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.only(
//             topLeft: Radius.circular(24.r),
//             topRight: Radius.circular(24.r),
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black12,
//               blurRadius: 10,
//               offset: const Offset(0, -2),
//             ),
//           ],
//         ),
//         child: SingleChildScrollView(
//           controller: scrollController,
//           child: Column(
//             children: [
//               // Handle Indicator
//               Container(
//                 width: 50.w,
//                 height: 5.h,
//                 decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(3.r),
//                 ),
//               ),
//               SizedBox(height: 16.h),
//
//               // Gradient Header
//               // Container(
//               //   width: double.infinity,
//               //   padding: EdgeInsets.symmetric(vertical: 12.h),
//               //   decoration: BoxDecoration(
//               //     gradient: LinearGradient(
//               //       colors: [
//               //         Colors.orange.shade400,
//               //         Colors.orange.shade600,
//               //       ],
//               //     ),
//               //     borderRadius: BorderRadius.circular(14.r),
//               //   ),
//               //   child: Center(
//               //     child: Text(
//               //       "Product Details",
//               //       style: TextStyle(
//               //         fontSize: 16.sp,
//               //         fontWeight: FontWeight.bold,
//               //         color: Colors.white,
//               //         letterSpacing: 0.5,
//               //       ),
//               //     ),
//               //   ),
//               // ),
//               SizedBox(height: 20.h),
//
//               // Image Gallery
//               if (productImages.isNotEmpty)
//                 SizedBox(
//                   height: 120.h,
//                   child: PageView.builder(
//                     itemCount: productImages.length,
//                     itemBuilder: (context, index) {
//                       String imageUrl = _fixImageUrl(productImages[index] ?? productImage);
//                       return Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 4.w),
//                         child: ClipRRect(
//                           borderRadius: BorderRadius.circular(16.r),
//                           child: Image.network(
//                             imageUrl,
//                             fit: BoxFit.contain,
//                             errorBuilder: (context, error, _) => Container(
//                               color: _getProductColor(productType).withOpacity(0.1),
//                               child: Icon(
//                                 _getProductIcon(productType),
//                                 color: _getProductColor(productType),
//                                 size: 60.w,
//                               ),
//                             ),
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 )
//               else
//                 Container(
//                   height: 150.h,
//                   width: 150.w,
//                   decoration: BoxDecoration(
//                     color: _getProductColor(productType).withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(16.r),
//                   ),
//                   child: Icon(
//                     _getProductIcon(productType),
//                     size: 60.w,
//                     color: _getProductColor(productType),
//                   ),
//                 ),
//
//               SizedBox(height: 20.h),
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
//               SizedBox(height: 8.h),
//
//               // Description
//               Text(
//                 productDescription,
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   color: Colors.grey[600],
//                   height: 1.5,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//
//               SizedBox(height: 18.h),
//
//               // Price Card
//               _priceCard(),
//
//               SizedBox(height: 24.h),
//
//               // Details Section
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.all(16.w),
//                 decoration: BoxDecoration(
//                   color: Colors.grey[50],
//                   borderRadius: BorderRadius.circular(12.r),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 4,
//                       offset: const Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _detailHeader(),
//                     SizedBox(height: 12.h),
//                     _buildDetailRow("Product Type", productType),
//                     _buildDetailRow("Measurement", "$measurement $measuringUnit"),
//                     _buildDetailRow("Stock Quantity", "$stockQuantity pcs"),
//                     // if (productPrice > 0)
//                     //   _buildDetailRow("MRP Price", "₹${productPrice.toStringAsFixed(2)}"),
//                     // if (wholesalePrice > 0)
//                     //   _buildDetailRow("Wholesale Price", "₹${wholesalePrice.toStringAsFixed(2)}"),
//                     // _buildDetailRow("Status", productStatus),
//                   ],
//                 ),
//               ),
//
//               SizedBox(height: 30.h),
//
//               // Action Buttons
//               _actionButtons(context),
//               SizedBox(height: 20.h),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _priceCard() {
//     return Container(
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
//       decoration: BoxDecoration(
//         color: Colors.orange.shade50,
//         borderRadius: BorderRadius.circular(14.r),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             "₹${wholesalePrice.toStringAsFixed(2)}",
//             style: TextStyle(
//               fontSize: 22.sp,
//               fontWeight: FontWeight.bold,
//               color: Colors.green,
//             ),
//           ),
//           if (wholesalePrice != productPrice) ...[
//             SizedBox(width: 8.w),
//             Text(
//               "₹${productPrice.toStringAsFixed(2)}",
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 color: Colors.grey,
//                 decoration: TextDecoration.lineThrough,
//               ),
//             ),
//             SizedBox(width: 6.w),
//             Container(
//               padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
//               decoration: BoxDecoration(
//                 color: Colors.orange,
//                 borderRadius: BorderRadius.circular(6.r),
//               ),
//               child: Text(
//                 "${(((productPrice - wholesalePrice) / productPrice) * 100).round()}% OFF",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 12.sp,
//                 ),
//               ),
//             ),
//           ]
//         ],
//       ),
//     );
//   }
//
//   Widget _detailHeader() {
//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 8.h),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [Colors.orange.shade400, Colors.orange.shade600],
//         ),
//         borderRadius: BorderRadius.circular(8.r),
//       ),
//       child: Center(
//         child: Text(
//           "Product Details",
//           style: TextStyle(
//             fontSize: 15.sp,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _actionButtons(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () => Navigator.pop(context),
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.grey[200],
//               foregroundColor: Colors.black87,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//             ),
//             child: Text(
//               "Cancel",
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
//             ),
//           ),
//         ),
//         SizedBox(width: 16.w),
//         Expanded(
//           child: ElevatedButton(
//             onPressed: () async {
//               showDialog(
//                 context: context,
//                 barrierDismissible: false,
//                 builder: (_) => const Center(child: CircularProgressIndicator()),
//               );
//               final result = await ApiService.addToCart(productId: productId, quantity: 1);
//               Navigator.pop(context);
//               if (result['status'] == 1) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text("Product added successfully!"),
//                     backgroundColor: Colors.green,
//                   ),
//                 );
//                 Navigator.pop(context);
//               } else {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: Text(result['message'] ?? "Failed to add product."),
//                     backgroundColor: Colors.red,
//                   ),
//                 );
//               }
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.orange.shade600,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12.r),
//               ),
//             ),
//             child: Text(
//               "Add to Cart",
//               style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: EdgeInsets.symmetric(vertical: 4.h),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             label,
//             style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
//           ),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 14.sp,
//               fontWeight: FontWeight.w600,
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
import '../../core/api_service.dart';

// ✅ Converted to StatefulWidget
class GasProductBottomSheet extends StatefulWidget {
  final String productName;
  final String productDescription;
  final String productImage;
  final double productPrice;
  final String productStatus;
  final List productImages;
  final int productId;
  final String productType;
  final String measuringUnit;
  final double measurement;
  final double wholesalePrice;
  final int stockQuantity;

  const GasProductBottomSheet({
    Key? key,
    required this.productName,
    required this.productDescription,
    required this.productImage,
    required this.productPrice,
    required this.productStatus,
    required this.productImages,
    required this.productId,
    required this.productType,
    required this.measuringUnit,
    required this.measurement,
    required this.wholesalePrice,
    required this.stockQuantity,
  }) : super(key: key);

  @override
  State<GasProductBottomSheet> createState() => _GasProductBottomSheetState();
}

// ✅ Created State class
class _GasProductBottomSheetState extends State<GasProductBottomSheet> {

  // ✅ Added state variable for quantity
  int _quantity = 1;

  // ✅ Added method to decrease quantity
  void _decreaseQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  // ✅ Added method to increase quantity
  void _increaseQuantity() {
    // Check against available stock
    if (_quantity < widget.stockQuantity) {
      setState(() {
        _quantity++;
      });
    } else {
      // Show a message if stock limit is reached
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Maximum available stock reached."),
          duration: Duration(seconds: 1),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  String _fixImageUrl(String url) => url.replaceAll(r'\/', '/');

  IconData _getProductIcon(String type) {
    switch (type.toLowerCase()) {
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

  Color _getProductColor(String type) {
    switch (type.toLowerCase()) {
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
    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.75,
      maxChildSize: 0.95,
      builder: (_, scrollController) => Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SingleChildScrollView(
          controller: scrollController,
          child: Column(
            children: [
              // Handle Indicator
              Container(
                width: 50.w,
                height: 5.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(3.r),
                ),
              ),
              SizedBox(height: 16.h),

              SizedBox(height: 20.h),

              // Image Gallery
              // ✅ Accessing properties via 'widget.'
              if (widget.productImages.isNotEmpty)
                SizedBox(
                  height: 120.h,
                  child: PageView.builder(
                    itemCount: widget.productImages.length,
                    itemBuilder: (context, index) {
                      String imageUrl = _fixImageUrl(widget.productImages[index] ?? widget.productImage);
                      return Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: Image.network(
                            imageUrl,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, _) => Container(
                              color: _getProductColor(widget.productType).withOpacity(0.1),
                              child: Icon(
                                _getProductIcon(widget.productType),
                                color: _getProductColor(widget.productType),
                                size: 60.w,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              else
                Container(
                  height: 150.h,
                  width: 150.w,
                  decoration: BoxDecoration(
                    color: _getProductColor(widget.productType).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Icon(
                    _getProductIcon(widget.productType),
                    size: 60.w,
                    color: _getProductColor(widget.productType),
                  ),
                ),

              SizedBox(height: 20.h),

              // Product Name
              Text(
                widget.productName, // ✅ Using 'widget.'
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.h),

              // Description
              Text(
                widget.productDescription, // ✅ Using 'widget.'
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[600],
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 18.h),

              // Price Card
              _priceCard(),

              SizedBox(height: 24.h),

              // Details Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(12.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _detailHeader(),
                    SizedBox(height: 12.h),
                    _buildDetailRow("Product Type", widget.productType),
                    _buildDetailRow("Measurement", "${widget.measurement} ${widget.measuringUnit}"),
                    _buildDetailRow("Stock Quantity", "${widget.stockQuantity} pcs"),
                  ],
                ),
              ),

              SizedBox(height: 20.h), // Adjusted space

              // ✅ NEW QUANTITY SELECTOR WIDGET
              _buildQuantitySelector(),

              SizedBox(height: 20.h), // Adjusted space

              // Action Buttons
              _actionButtons(context),
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _priceCard() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            // ✅ Using 'widget.'
            "₹${widget.wholesalePrice.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
          // ✅ Using 'widget.'
          if (widget.wholesalePrice != widget.productPrice) ...[
            SizedBox(width: 8.w),
            Text(
              "₹${widget.productPrice.toStringAsFixed(2)}",
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey,
                decoration: TextDecoration.lineThrough,
              ),
            ),
            SizedBox(width: 6.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                "${(((widget.productPrice - widget.wholesalePrice) / widget.productPrice) * 100).round()}% OFF",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _detailHeader() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.orange.shade400, Colors.orange.shade600],
        ),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Center(
        child: Text(
          "Product Details",
          style: TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  // ✅ NEW WIDGET FOR QUANTITY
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
            "$_quantity",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(width: 10.w),
          // Increase Button
          IconButton(
            icon: Icon(Icons.add, color: Colors.orange.shade600),
            onPressed: _increaseQuantity,
          ),
        ],
      ),
    );
  }

  Widget _actionButtons(BuildContext context) {
    return Row(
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
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
            ),
          ),
        ),
        SizedBox(width: 16.w),
        Expanded(
          child: ElevatedButton(
            onPressed: () async {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => const Center(child: CircularProgressIndicator()),
              );

              // ✅ Using dynamic _quantity and widget.productId
              final result = await ApiService.addToCart(
                  productId: widget.productId,
                  quantity: _quantity
              );

              Navigator.pop(context); // Dismiss loading

              if (result['status'] == 1) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Product added successfully!"),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.pop(context); // Dismiss bottom sheet
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(result['message'] ?? "Failed to add product."),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange.shade600,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
            child: Text(
              "Add to Cart",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 14.sp, color: Colors.grey[700]),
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