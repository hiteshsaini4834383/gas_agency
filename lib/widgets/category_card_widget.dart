
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CategoryCardWidget extends StatelessWidget {
  final String title;
  final String? imageIcon; // Local asset path
  final String? imageUrl; // Network image URL
  final IconData? icon;
  final VoidCallback onTap;

  const CategoryCardWidget({
    Key? key,
    required this.title,
    this.imageIcon,
    this.imageUrl,
    this.icon,
    required this.onTap,
  }) : super(key: key);

  // 🎨 Generate background color based on title
  Color _getCardColor() {
    final colorMap = {
      'New Connection': const Color(0xFFFFE5E5), // Soft Pink
      'Refill': const Color(0xFFE3F2FD), // Light Blue
      'Repair': const Color(0xFFFFF3E0), // Light Orange
      'GAS Product': const Color(0xFFE8F5E9), // Light Green
      'Refill Water Bottle': const Color(0xFFE1F5FE), // Cyan
      'Water Bottle Packets': const Color(0xFFF3E5F5), // Light Purple
      'Real Time Quiz': const Color(0xFFFFF9C4), // Light Yellow
      'Open Quiz': const Color(0xFFFFECB3), // Amber
    };

    if (colorMap.containsKey(title)) return colorMap[title]!;

    final colors = [
      const Color(0xFFFFE5E5),
      const Color(0xFFE3F2FD),
      const Color(0xFFFFF3E0),
      const Color(0xFFE8F5E9),
      const Color(0xFFE1F5FE),
      const Color(0xFFF3E5F5),
      const Color(0xFFFFF9C4),
      const Color(0xFFFFECB3),
    ];
    return colors[title.hashCode.abs() % colors.length];
  }

  // 🎨 Icon color for better contrast
  Color _getIconColor() {
    final colorMap = {
      'New Connection': const Color(0xFFFF6B6B), // Red
      'Refill': const Color(0xFF2196F3), // Blue
      'Repair': const Color(0xFFFF9800), // Orange
      'GAS Product': const Color(0xFF4CAF50), // Green
      'Refill Water Bottle': const Color(0xFF00BCD4), // Cyan
      'Water Bottle Packets': const Color(0xFF9C27B0), // Purple
      'Real Time Quiz': const Color(0xFFFFC107), // Yellow/Gold
      'Open Quiz': const Color(0xFFFF6F00), // Dark Orange
    };

    return colorMap[title] ?? const Color(0xFFFF6B35);
  }

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;

    final double cardWidth =
    orientation == Orientation.portrait ? 110.w : 100.w;
    final double cardHeight =
    orientation == Orientation.portrait ? 100.h : 90.h;
    final double iconContainerSize =
    orientation == Orientation.portrait ? 50.h : 45.h;
    final double imageSize =
    orientation == Orientation.portrait ? 45.h : 40.h;
    final double iconSize =
    orientation == Orientation.portrait ? 35.sp : 30.sp;
    final double fontSize =
    orientation == Orientation.portrait ? 12.sp : 10.sp;

    final cardColor = _getCardColor();
    final iconColor = _getIconColor();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: cardWidth,
        height: cardHeight,
        decoration: BoxDecoration(
          color: cardColor,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: iconColor.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🖼️ Image/Icon Display
            if (imageUrl != null && imageUrl!.isNotEmpty)
              CachedNetworkImage(
                imageUrl: imageUrl!,
                height: imageSize,
                width: imageSize,
                fit: BoxFit.contain,
                placeholder: (context, url) => SizedBox(
                  height: imageSize,
                  width: imageSize,
                  child: const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFFFF6B35),
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(
                  Icons.image_not_supported,
                  size: iconSize,
                  color: Colors.grey,
                ),
              )
            else if (imageIcon != null)
              Image.asset(
                imageIcon!,
                height: imageSize,
                width: imageSize,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.broken_image,
                  size: iconSize,
                  color: Colors.grey,
                ),
              )
            else
              Icon(
                icon ?? Icons.category,
                size: iconSize,
                color: iconColor,
              ),

            SizedBox(height: 10.h),

            // 🏷️ Title
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                  height: 1.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
