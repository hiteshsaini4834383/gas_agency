import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'payment_history_controller.dart';

class PaymentHistoryScreen extends StatelessWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentHistoryController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Get.back(),
        ),
        title: Text(
          "Payment History",
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),

      /// ✅ Whole page scrolls (including summary + payments)
      body: Obx(() => SingleChildScrollView(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _summaryCard(controller),
            SizedBox(height: 12.h),
            ...controller.payments.reversed.map((p) {
              double total = p.price * p.qty;
              double remaining = total - p.paid;

              return Container(
                margin: EdgeInsets.only(bottom: 12.h),
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.productName,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    _infoRow("Price", "₹${p.price.toStringAsFixed(2)}"),
                    _infoRow("Quantity", p.qty.toString()),
                    _infoRow("Total", "₹${total.toStringAsFixed(2)}"),
                    _infoRow("Paid Amount",
                        "₹${p.paid.toStringAsFixed(2)}"),
                    _infoRow(
                      "Remaining",
                      "₹${remaining.toStringAsFixed(2)}",
                      bold: true,
                      color: remaining > 0
                          ? Colors.red
                          : Colors.green.shade700,
                    ),
                    _infoRow("Date", p.date),
                    _infoRow("Received By", p.receiver,
                        color: Colors.blueGrey),
                  ],
                ),
              );
            }).toList(),
            SizedBox(height: 30.h),
          ],
        ),
      )),
    );
  }

  /// 🔹 Info Row Widget
  Widget _infoRow(String label, String value,
      {bool bold = false, Color? color}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(fontSize: 13.sp, color: Colors.black87)),
          Text(value,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: bold ? FontWeight.w700 : FontWeight.normal,
                color: color ?? Colors.black,
              )),
        ],
      ),
    );
  }

  /// 🔹 Overall Summary Card (Now scrolls too)
  Widget _summaryCard(PaymentHistoryController controller) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: controller.totalDue.value == 0
            ? Colors.green.shade50
            : const Color(0xFFE8F4FF),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: controller.totalDue.value == 0
              ? Colors.green.shade300
              : Colors.blue.shade100,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 Title + Help Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Overall Summary",
                style:
                TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w700),
              ),
              GestureDetector(
                onTap: () {
                  Get.snackbar(
                    "Help",
                    "This shows your total purchases, paid and remaining dues.",
                    snackPosition: SnackPosition.TOP,
                    backgroundColor: Colors.blue.shade50,
                    colorText: Colors.black87,
                  );
                },
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.help_outline,
                          size: 16, color: Colors.black54),
                      SizedBox(width: 4.w),
                      Text(
                        "Help",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 6.h),
          _infoRow(
            "Total Product Amount",
            "₹${controller.totalAmount.value.toStringAsFixed(2)}",
            bold: true,
          ),
          _infoRow(
            "Total Paid",
            "₹${controller.totalPaid.value.toStringAsFixed(2)}",
            bold: true,
          ),
          _infoRow(
            "Total Remaining",
            "₹${controller.totalDue.value.toStringAsFixed(2)}",
            bold: true,
            color: controller.totalDue.value == 0
                ? Colors.green
                : Colors.redAccent,
          ),
          Divider(thickness: 1, height: 12.h, color: Colors.grey.shade400),
          Text(
            controller.totalDue.value == 0
                ? "✅ All dues cleared!"
                : "⚠️ Pending ₹${controller.totalDue.value.toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13.sp,
              color:
              controller.totalDue.value == 0 ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
