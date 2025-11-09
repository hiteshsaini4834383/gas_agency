
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItemWidget extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;
  final String category;
  final String description;
  final VoidCallback onTap;

  const ProductItemWidget({
    Key? key,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.description,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 🌈 Colorful gradient combinations
    final gradients = [
      [const Color(0xFFFFDEE9), const Color(0xFFB5FFFC)], // pink → aqua
      [const Color(0xFFFFF1C1), const Color(0xFFFFE0B2)], // yellow → peach
      [const Color(0xFFC3FBD8), const Color(0xFFFAB0E4)], // mint → pink
      [const Color(0xFFB2F7EF), const Color(0xFFB8E1FF)], // aqua → blue
      [const Color(0xFFFFD6A5), const Color(0xFFFFB5A7)], // orange → coral
      [const Color(0xFFE0BBE4), const Color(0xFF957DAD)], // lavender → purple
    ];

    final colorPair = gradients[name.hashCode % gradients.length];

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 15.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: colorPair,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(2, 3),
            ),
          ],
        ),
        child: Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            // 🧊 Slight white overlay for visibility
            color: Colors.white.withOpacity(0.65),
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🛍 Product Image
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  height: 50.h,
                  width: 50.w,
                  color: Colors.white,
                  child: Image.asset(
                    imageUrl,
                    height: 50.h,
                    width: 50.w,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 50.h,
                        width: 50.w,
                        color: Colors.grey.shade200,
                        child: Icon(
                          Icons.local_grocery_store,
                          color: Colors.grey.shade600,
                          size: 24.sp,
                        ),
                      );
                    },
                  ),
                ),
              ),
              SizedBox(width: 12.w),

              // 🧾 Product Details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Product Name + Category
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: name,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.black87,
                            ),
                          ),
                          TextSpan(
                            text: ' $category',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade800,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              SizedBox(width: 8.w),

              // 💰 Price
              Text(
                price,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700, // 💚 Beautiful green tone
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
