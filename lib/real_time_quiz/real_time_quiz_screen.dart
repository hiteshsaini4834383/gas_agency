import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'real_time_quiz_controller.dart';

class RealTimeQuizScreen extends StatelessWidget {
  const RealTimeQuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RealTimeQuizController());

    return Scaffold(
      backgroundColor: Colors.white, // ✅ White background
      appBar: AppBar(
        title: const Text(
          'Real-Time Quiz',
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
              Icons.quiz_outlined,
              size: 100.sp,
              color: Colors.deepPurple.shade300,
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
              "Compete live and test your skills — launching soon!",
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
