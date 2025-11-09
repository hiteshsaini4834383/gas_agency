

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';

import 'my_orders_controller.dart';
import 'order_details_screen.dart';
import 'order_model.dart';
// Import your controller and order details screen
// import 'my_orders_controller.dart';
// import 'order_details_screen.dart';

class MyOrdersScreen extends StatelessWidget {
  MyOrdersScreen({Key? key}) : super(key: key);

  final MyOrdersController ctrl = Get.put(MyOrdersController());

  final categories = ['LPG', 'Water', 'Grocery'];
  final statuses = ['All', 'Pending', 'On Process', 'Delivered'];

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // 🔹 Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                child: Row(
                  children: [

                    Expanded(
                      child: Center(
                        child: Text(
                          "My Orders",
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => ctrl.fetchOrders(),
                      icon: const Icon(Icons.refresh),
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),

              Divider(height: 1, color: Colors.grey.shade300),

              SizedBox(height: 10.h),

              // 🔹 Category Filters
              Obx(() => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: categories.map((cat) {
                    final selected = ctrl.selectedCategory.value == cat;
                    return Padding(
                      padding: EdgeInsets.only(right: 10.w),
                      child: ChoiceChip(
                        label: Text(cat),
                        selected: selected,
                        onSelected: (_) => ctrl.selectedCategory.value = cat,
                        selectedColor: Colors.blueAccent,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.w500,
                        ),
                        backgroundColor: Colors.grey.shade100,
                      ),
                    );
                  }).toList(),
                ),
              )),

              SizedBox(height: 10.h),

              // 🔹 Status Tabs
              Obx(() => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  children: statuses.map((status) {
                    final selected = ctrl.selectedFilter.value == status;
                    return Padding(
                      padding: EdgeInsets.only(right: 10.w),
                      child: ChoiceChip(
                        label: Text(status),
                        selected: selected,
                        onSelected: (_) {
                          ctrl.selectedFilter.value = status;
                        },
                        selectedColor: Colors.green,
                        backgroundColor: Colors.grey.shade100,
                        labelStyle: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              )),

              SizedBox(height: 15.h),
              Divider(height: 1, color: Colors.grey.shade300),

              // 🔹 Orders List
              Expanded(
                child: Obx(() {
                  if (ctrl.isLoading.value) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (ctrl.filteredOrders.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 80.sp,
                            color: Colors.grey.shade400,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            "No Orders Found",
                            style: TextStyle(
                              fontSize: 18.sp,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            "Try adjusting your filters",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: ctrl.fetchOrders,
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 10.h),
                      itemCount: ctrl.filteredOrders.length,
                      itemBuilder: (_, index) {
                        final order = ctrl.filteredOrders[index];
                        final isDelivered =
                            order.status == OrderStatus.delivered;

                        // 🎨 Dynamic background colors based on status
                        final Color bgColor = () {
                          switch (order.status) {
                            case OrderStatus.pending:
                              return const Color(0xFFFFF9C4); // soft yellow
                            case OrderStatus.onProcess:
                              return const Color(0xFFBBDEFB); // light blue
                            case OrderStatus.delivered:
                              return const Color(0xFFC8E6C9); // light green
                            default:
                              return Colors.white;
                          }
                        }();

                        return InkWell(
                          onTap: () {
                            // Navigate to order details
                            Get.to(() => OrderDetailsScreen(order: order));
                          },
                          child: Container(
                            margin: EdgeInsets.only(bottom: 14.h),
                            padding: EdgeInsets.all(14.w),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  bgColor.withOpacity(0.9),
                                  Colors.white.withOpacity(0.7),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14.r),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    // Product Image
                                    Container(
                                      height: 60.w,
                                      width: 60.w,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius:
                                        BorderRadius.circular(12.r),
                                      ),
                                      child: ClipRRect(
                                        borderRadius:
                                        BorderRadius.circular(12.r),
                                        child: order.productImage.isNotEmpty
                                            ? CachedNetworkImage(
                                          imageUrl: order.productImage,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) =>
                                          const Center(
                                            child:
                                            CircularProgressIndicator(),
                                          ),
                                          errorWidget:
                                              (context, url, error) =>
                                              Icon(
                                                Icons.image_not_supported,
                                                color: Colors.grey.shade400,
                                              ),
                                        )
                                            : Icon(
                                          Icons.shopping_bag,
                                          color: Colors.grey.shade400,
                                          size: 30.sp,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 14.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  order.productName,
                                                  style: TextStyle(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.w700,
                                                    color: Colors.black87,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                  TextOverflow.ellipsis,
                                                ),
                                              ),
                                              Container(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8.w,
                                                  vertical: 4.h,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: ctrl
                                                      .getStatusColor(
                                                      order.status)
                                                      .withOpacity(0.2),
                                                  borderRadius:
                                                  BorderRadius.circular(
                                                      6.r),
                                                ),
                                                child: Text(
                                                  ctrl.getStatusText(
                                                      order.status),
                                                  style: TextStyle(
                                                    fontSize: 11.sp,
                                                    fontWeight: FontWeight.w600,
                                                    color: ctrl.getStatusColor(
                                                        order.status),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            order.productDescription,
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.grey.shade700,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            'Order ID: ${order.orderUniqueId}',
                                            style: TextStyle(
                                              fontSize: 11.sp,
                                              color: Colors.grey.shade600,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 12.h),
                                Divider(
                                    color: Colors.grey.shade300, thickness: 1),
                                SizedBox(height: 8.h),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(Icons.currency_rupee,
                                            size: 16,
                                            color: Color(0xFF2C3E50)),
                                        Text(
                                          "Total ${order.totalAmount}",
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF2C3E50),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        const Icon(
                                            Icons.shopping_bag_outlined,
                                            size: 16,
                                            color: Colors.grey),
                                        SizedBox(width: 4.w),
                                        Text(
                                          "items: ${order.totalQuantity}",
                                          style: TextStyle(
                                            fontSize: 13.sp,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        const Icon(
                                            Icons.calendar_today_outlined,
                                            size: 15,
                                            color: Colors.grey),
                                        SizedBox(width: 4.w),
                                        Text(
                                          order.formattedDate,
                                          style: TextStyle(
                                            fontSize: 13.sp,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                if (isDelivered) ...[
                                  SizedBox(height: 10.h),
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        vertical: 8.h, horizontal: 10.w),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF4F6F8),
                                      borderRadius: BorderRadius.circular(10.r),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                                Icons.check_circle_outline,
                                                size: 18,
                                                color: Color(0xFF4CAF50)),
                                            SizedBox(width: 6.w),
                                            Text(
                                              "Paid: ₹${order.paidAmount ?? '0'}",
                                              style: TextStyle(
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: const Color(0xFF4CAF50),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(
                                                Icons.warning_amber_rounded,
                                                size: 18,
                                                color: Color(0xFFE53935)),
                                            SizedBox(width: 6.w),
                                            Text(
                                              "Dues: ₹${order.dueAmount ?? '0'}",
                                              style: TextStyle(
                                                fontSize: 13.sp,
                                                fontWeight: FontWeight.w600,
                                                color: const Color(0xFFE53935),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
          
        ),
      ),
    );
  }
}