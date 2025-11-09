// change_password_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'change_password_controller.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({Key? key}) : super(key: key);

  final ChangePasswordController ctrl = Get.put(ChangePasswordController());

  final Color accentOrange = const Color(0xFFFB6B41);
  final Color fieldBorder = const Color(0xFFEAEAEA);
  final Color labelColor = const Color(0xFF222430);
  final Color forgotTextColor = const Color(0xFF9E9E9E);

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: labelColor,
        ),
      ),
    );
  }

  Widget _buildPasswordField({
    required TextEditingController controller,
    required RxBool obscureText,
    String? hint,
  }) {
    return Obx(() {
      return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: fieldBorder),
          borderRadius: BorderRadius.circular(12.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                obscureText: obscureText.value,
                style: TextStyle(fontSize: 15.sp),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  hintText: hint,
                  hintStyle: TextStyle(
                    color: Color(0xFFBDBDBD),
                    fontSize: 15.sp,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => obscureText.value = !obscureText.value,
              child: Icon(
                obscureText.value ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: Color(0xFF9E9E9E),
                size: 22.sp,
              ),
            ),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark, // Black icons for white background
        statusBarBrightness: Brightness.light, // For iOS
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              children: [
                SizedBox(height: 18.h),

                // Top row: back button + title
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 44.w,
                        height: 44.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Color(0xFFF0F0F0)),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 18.sp,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          "Change Password",
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: labelColor,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 44.w),
                  ],
                ),

                SizedBox(height: 40.h),

                // Form content
                Expanded(
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Current Password
                        _buildLabel("Current Password"),
                        _buildPasswordField(
                          controller: ctrl.currentPasswordController,
                          obscureText: ctrl.obscureCurrentPassword,
                          hint: "Enter current password",
                        ),

                        // Forgot Password link
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: EdgeInsets.only(top: 12.h),
                            child: GestureDetector(
                              onTap: () => ctrl.forgotPassword(),
                              child: Text(
                                "Forgot Password",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: forgotTextColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 28.h),

                        // New Password
                        _buildLabel("New Password"),
                        _buildPasswordField(
                          controller: ctrl.newPasswordController,
                          obscureText: ctrl.obscureNewPassword,
                          hint: "Enter new password",
                        ),

                        SizedBox(height: 28.h),

                        // Confirm Password
                        _buildLabel("Confirm Password"),
                        _buildPasswordField(
                          controller: ctrl.confirmPasswordController,
                          obscureText: ctrl.obscureConfirmPassword,
                          hint: "Re-enter new password",
                        ),

                        SizedBox(height: 40.h),
                        // Change Password button
                        Obx(() {
                          return GestureDetector(
                            onTap: ctrl.isChanging.value ? null : () => ctrl.changePassword(),
                            child: Container(
                              height: 45.h,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [accentOrange, Color(0xFFF9735B)],
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                ),
                                borderRadius: BorderRadius.circular(40.r),
                                boxShadow: [
                                  BoxShadow(
                                    color: accentOrange.withOpacity(0.25),
                                    offset: Offset(0, 6.h),
                                    blurRadius: 12.r,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: ctrl.isChanging.value
                                    ? SizedBox(
                                  height: 20.h,
                                  width: 20.h,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                                    : Text(
                                  "Change Password",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ],

                    ),
                  ),
                ),

                // // Change Password button
                // Obx(() {
                //   return GestureDetector(
                //     onTap: ctrl.isChanging.value ? null : () => ctrl.changePassword(),
                //     child: Container(
                //       height: 62.h,
                //       width: double.infinity,
                //       decoration: BoxDecoration(
                //         gradient: LinearGradient(
                //           colors: [accentOrange, Color(0xFFF9735B)],
                //           begin: Alignment.centerLeft,
                //           end: Alignment.centerRight,
                //         ),
                //         borderRadius: BorderRadius.circular(40.r),
                //         boxShadow: [
                //           BoxShadow(
                //             color: accentOrange.withOpacity(0.25),
                //             offset: Offset(0, 6.h),
                //             blurRadius: 12.r,
                //           ),
                //         ],
                //       ),
                //       child: Center(
                //         child: ctrl.isChanging.value
                //             ? SizedBox(
                //           height: 20.h,
                //           width: 20.h,
                //           child: CircularProgressIndicator(
                //             strokeWidth: 2.2,
                //             valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                //           ),
                //         )
                //             : Text(
                //           "Change Password",
                //           style: TextStyle(
                //             color: Colors.white,
                //             fontSize: 18.sp,
                //             fontWeight: FontWeight.w600,
                //           ),
                //         ),
                //       ),
                //     ),
                //   );
                // }),

                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}