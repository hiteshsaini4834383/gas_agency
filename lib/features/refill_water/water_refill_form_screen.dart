import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'water_refill_form_controller.dart';

class WaterRefillFormScreen extends StatelessWidget {
  final int waterRefillId;
  final int agentId;
  final String productName;

  const WaterRefillFormScreen({
    Key? key,
    required this.waterRefillId,
    required this.agentId,
    required this.productName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final WaterRefillFormController ctrl = Get.put(WaterRefillFormController());

    // Initialize form with passed data
    ctrl.initializeForm(
      waterRefillId: waterRefillId,
      agentId: agentId,
      context: context, // Pass the context here
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // Top Bar
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: Icon(Icons.arrow_back, color: Colors.black),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Text(
                        "Water Refill Request",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Form Content
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Product Info
                      Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.water_drop, size: 24, color: Colors.blue),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Text(
                                "Requesting refill for: $productName",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 24.h),

                      _buildFormField(
                        title: "Mobile Number",
                        hintText: "Enter your mobile number",
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        onChanged: (val) => ctrl.mobileNumber.value = val,
                      ),
                      _buildFormField(
                        title: "Company Name",
                        hintText: "Enter water company name",
                        onChanged: (val) => ctrl.companyName.value = val,
                      ),
                      _buildFormField(
                        title: "Service Area",
                        hintText: "Enter your service area",
                        onChanged: (val) => ctrl.serviceArea.value = val,
                      ),
                      _buildFormField(
                        title: "Village",
                        hintText: "Enter your village",
                        onChanged: (val) => ctrl.village.value = val,
                      ),
                      _buildFormField(
                        title: "Post Office",
                        hintText: "Enter your post office",
                        onChanged: (val) => ctrl.postOffice.value = val,
                      ),
                      _buildFormField(
                        title: "Police Station",
                        hintText: "Enter your police station",
                        onChanged: (val) => ctrl.policeStation.value = val,
                      ),
                      _buildFormField(
                        title: "District",
                        hintText: "Enter your district",
                        onChanged: (val) => ctrl.district.value = val,
                      ),
                      SizedBox(height: 30.h),

                      // Submit Button
                      Obx(() => SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          onPressed: ctrl.isLoading.value ? null : () => ctrl.submitForm(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: ctrl.isLoading.value
                              ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 20.w,
                                height: 20.w,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Text("Submitting..."),
                            ],
                          )
                              : Text(
                            "Submit Request",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      )),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        // Add an Obx widget to listen to snackbar changes
        bottomNavigationBar: Obx(() {
          // Only show snackbar if there's a message
          if (ctrl.snackbarMessage.value.isNotEmpty) {
            // Schedule the snackbar to be shown after the current frame
            WidgetsBinding.instance.addPostFrameCallback((_) {
              // Show the snackbar using ScaffoldMessenger
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(ctrl.snackbarMessage.value),
                  backgroundColor: ctrl.isSnackbarSuccess.value ? Colors.green : Colors.red,
                  duration: Duration(seconds: 3),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: EdgeInsets.all(10),
                ),
              );

              // Clear the snackbar message after showing it
              ctrl.snackbarMessage.value = '';
            });
          }
          // Return an empty widget
          return SizedBox.shrink();
        }),
      ),
    );
  }

  Widget _buildFormField({
    required String title,
    required String hintText,
    required Function(String) onChanged,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8.h),
        TextField(
          onChanged: onChanged,
          keyboardType: keyboardType,
          maxLength: maxLength,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: Colors.grey[400],
              fontSize: 14.sp,
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.blue),
            ),
          ),
          style: TextStyle(
            fontSize: 16.sp,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}