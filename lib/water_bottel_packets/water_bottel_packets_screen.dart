import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'water_bottel_packets_controller.dart';

class WaterBottelPacketsScreen extends StatelessWidget {
  const WaterBottelPacketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WaterBottelPacketsController());

    return Scaffold(
      backgroundColor: Colors.white, // ✅ White background
      appBar: AppBar(
        title: const Text(
          'Water Bottle Packets',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Center(
        child: Obx(() => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_drink_outlined,
              size: 100.sp,
              color: Colors.blue.shade300,
            ),
            SizedBox(height: 20.h),
            Text(
              controller.message.value,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              "Stay hydrated! We're bringing this feature soon.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        )),
      ),
    );
  }
}
