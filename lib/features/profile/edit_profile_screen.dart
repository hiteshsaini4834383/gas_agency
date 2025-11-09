// // // edit_profile_screen.dart
// // import 'dart:io';
// //
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:gas_agency/features/profile/profile_controller.dart';
// // import 'package:get/get.dart';
// // import 'edit_profile_controller.dart';
// //
// // class EditProfileScreen extends StatelessWidget {
// //   EditProfileScreen({Key? key, required UserProfile userProfile}) : super(key: key);
// //
// //   final EditProfileController ctrl = Get.put(EditProfileController());
// //
// //   // colors based on your Figma screenshot
// //   final Color accentOrange = const Color(0xFFFB6B41);
// //   final Color fieldGrey = const Color(0xFFF0F0F0);
// //   final Color labelColor = const Color(0xFF222430);
// //
// //   Widget _buildLabel(String text) {
// //     return Padding(
// //       padding: EdgeInsets.only(bottom: 8.h),
// //       child: Text(
// //         text,
// //         style: TextStyle(
// //           fontSize: 16.sp,
// //           fontWeight: FontWeight.w600,
// //           color: labelColor,
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildFilledField({
// //     required TextEditingController controller,
// //     String? hint,
// //     bool readOnly = false,
// //     TextInputType keyboardType = TextInputType.text,
// //   }) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: fieldGrey,
// //         borderRadius: BorderRadius.circular(12.r),
// //       ),
// //       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
// //       child: TextField(
// //         controller: controller,
// //         readOnly: readOnly,
// //         keyboardType: keyboardType,
// //         style: TextStyle(fontSize: 15.sp),
// //         decoration: InputDecoration(
// //           isDense: true,
// //           contentPadding: EdgeInsets.zero,
// //           border: InputBorder.none,
// //           hintText: hint,
// //         ),
// //       ),
// //     );
// //   }
// //
// //   Widget _buildEmptyField({
// //     required TextEditingController controller,
// //     String? hint,
// //     TextInputType keyboardType = TextInputType.text,
// //   }) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         border: Border.all(color: Color(0xFFEAEAEA)),
// //         borderRadius: BorderRadius.circular(12.r),
// //       ),
// //       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
// //       child: TextField(
// //         controller: controller,
// //         keyboardType: keyboardType,
// //         style: TextStyle(fontSize: 15.sp),
// //         decoration: InputDecoration(
// //           isDense: true,
// //           contentPadding: EdgeInsets.zero,
// //           border: InputBorder.none,
// //           hintText: hint,
// //         ),
// //       ),
// //     );
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     // Set status bar style to show icons
// //     // SystemChrome.setSystemUIOverlayStyle(
// //     //   SystemUiOverlayStyle(
// //     //     statusBarColor: Colors.transparent,
// //     //     statusBarIconBrightness: Brightness.dark, // Dark icons for white background
// //     //     statusBarBrightness: Brightness.light, // For iOS
// //     //   ),
// //     // );
// //
// //     return AnnotatedRegion<SystemUiOverlayStyle>(
// //       value: SystemUiOverlayStyle(
// //         statusBarColor: Colors.transparent,
// //         statusBarIconBrightness: Brightness.dark, // Black icons for white background
// //         statusBarBrightness: Brightness.light, // For iOS
// //       ),
// //       child: Scaffold(
// //         backgroundColor: Colors.white,
// //         body: SafeArea(
// //           child: Padding(
// //             padding: EdgeInsets.symmetric(horizontal: 20.w),
// //             child: Column(
// //               children: [
// //                 SizedBox(height: 18.h),
// //                 // top row: back button + title spacer
// //                 Row(
// //                   children: [
// //                     GestureDetector(
// //                       onTap: () => Navigator.pop(context),
// //                       child: Container(
// //                         width: 44.w,
// //                         height: 44.w,
// //                         decoration: BoxDecoration(
// //                           color: Colors.white,
// //                           border: Border.all(color: Color(0xFFF0F0F0)),
// //                           shape: BoxShape.circle,
// //                         ),
// //                         child: Icon(Icons.arrow_back_ios_new, size: 18.sp, color: Colors.black87),
// //                       ),
// //                     ),
// //                     Expanded(
// //                       child: Center(
// //                         child: Text(
// //                           "Edit Profile",
// //                           style: TextStyle(
// //                             fontSize: 18.sp,
// //                             fontWeight: FontWeight.w700,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                     // keep space to balance the row
// //                     SizedBox(width: 44.w),
// //                   ],
// //                 ),
// //                 SizedBox(height: 18.h),
// //
// //                 // Profile avatar with camera overlay
// //                 GestureDetector(
// //                   onTap: () => ctrl.pickProfileImage(),
// //                   child: Obx(() {
// //                     final imagePath = ctrl.profileImagePath.value;
// //                     return SizedBox(
// //                       height: 120.w,
// //                       width: 120.w,
// //                       child: Stack(
// //                         alignment: Alignment.center,
// //                         children: [
// //                           Container(
// //                             height: 120.w,
// //                             width: 120.w,
// //                             decoration: BoxDecoration(
// //                               shape: BoxShape.circle,
// //                               boxShadow: [
// //                                 BoxShadow(
// //                                   color: Colors.black.withOpacity(0.05),
// //                                   blurRadius: 12.r,
// //                                   offset: Offset(0, 6.h),
// //                                 )
// //                               ],
// //                               image: DecorationImage(
// //                                 fit: BoxFit.cover,
// //                                 image: imagePath == null
// //                                     ? AssetImage('assets/images/profile.png') as ImageProvider
// //                                     : (imagePath.startsWith('assets/')
// //                                     ? AssetImage(imagePath)
// //                                     : FileImage(File(imagePath))),
// //                               ),
// //                             ),
// //                           ),
// //                           Positioned(
// //                             bottom: 0,
// //                             right: 6.w,
// //                             child: Container(
// //                               height: 46.w,
// //                               width: 46.w,
// //                               decoration: BoxDecoration(
// //                                 color: Colors.white,
// //                                 shape: BoxShape.circle,
// //                               ),
// //                               child: Center(
// //                                 child: Container(
// //                                   height: 40.w,
// //                                   width: 40.w,
// //                                   decoration: BoxDecoration(
// //                                     color: Color(0xFF0E2B3D),
// //                                     shape: BoxShape.circle,
// //                                   ),
// //                                   child: Icon(Icons.camera_alt, color: Colors.white, size: 18.sp),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                         ],
// //                       ),
// //                     );
// //                   }),
// //                 ),
// //
// //                 SizedBox(height: 28.h),
// //
// //                 // form begins - use Expanded SingleChildScrollView
// //                 Expanded(
// //                   child: SingleChildScrollView(
// //                     physics: BouncingScrollPhysics(),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         // Full Name
// //                         _buildLabel("Full Name"),
// //                         _buildFilledField(controller: ctrl.fullNameController, hint: "Full Name"),
// //                         SizedBox(height: 18.h),
// //
// //                         // Email
// //                         _buildLabel("Email"),
// //                         _buildFilledField(
// //                           controller: ctrl.emailController,
// //                           hint: "you@mail.com",
// //                           keyboardType: TextInputType.emailAddress,
// //                         ),
// //                         SizedBox(height: 18.h),
// //
// //                         // Phone Number
// //                         _buildLabel("Phone Number"),
// //                         _buildFilledField(
// //                           controller: ctrl.phoneController,
// //                           hint: "+01 65841 542265",
// //                           keyboardType: TextInputType.phone,
// //                         ),
// //                         SizedBox(height: 18.h),
// //
// //                         // Alternative Phone Number
// //                         _buildLabel("Alternative Phone Number"),
// //                         _buildEmptyField(
// //                           controller: ctrl.altPhoneController,
// //                           hint: "Alternative Phone Number",
// //                           keyboardType: TextInputType.phone,
// //                         ),
// //                         SizedBox(height: 18.h),
// //
// //                         // Address
// //                         _buildLabel("Address"),
// //                         _buildEmptyField(
// //                           controller: ctrl.addressController,
// //                           hint: "Address",
// //                           keyboardType: TextInputType.streetAddress,
// //                         ),
// //                         SizedBox(height: 18.h),
// //
// //                         // City
// //                         _buildLabel("City"),
// //                         _buildEmptyField(
// //                           controller: ctrl.cityController,
// //                           hint: "City",
// //                         ),
// //                         SizedBox(height: 18.h),
// //
// //                         // State
// //                         _buildLabel("State"),
// //                         _buildEmptyField(
// //                           controller: ctrl.stateController,
// //                           hint: "State",
// //                         ),
// //                         SizedBox(height: 18.h),
// //
// //                         // Pin code
// //                         _buildLabel("Pin code"),
// //                         _buildEmptyField(
// //                           controller: ctrl.pinController,
// //                           hint: "Pin code",
// //                           keyboardType: TextInputType.number,
// //                         ),
// //                         SizedBox(height: 28.h),
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //
// //                 // Save button
// //                 Obx(() {
// //                   return GestureDetector(
// //                     onTap: ctrl.isSaving.value ? null : () => ctrl.saveProfile(),
// //                     child: Container(
// //                       height: 62.h,
// //                       width: double.infinity,
// //                       decoration: BoxDecoration(
// //                         gradient: LinearGradient(
// //                           colors: [accentOrange, Color(0xFFF9735B)],
// //                           begin: Alignment.centerLeft,
// //                           end: Alignment.centerRight,
// //                         ),
// //                         borderRadius: BorderRadius.circular(40.r),
// //                         boxShadow: [
// //                           BoxShadow(
// //                             color: accentOrange.withOpacity(0.25),
// //                             offset: Offset(0, 6.h),
// //                             blurRadius: 12.r,
// //                           ),
// //                         ],
// //                       ),
// //                       child: Center(
// //                         child: ctrl.isSaving.value
// //                             ? SizedBox(
// //                           height: 20.h,
// //                           width: 20.h,
// //                           child: CircularProgressIndicator(
// //                             strokeWidth: 2.2,
// //                             valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
// //                           ),
// //                         )
// //                             : Text(
// //                           "Save Changes",
// //                           style: TextStyle(
// //                             color: Colors.white,
// //                             fontSize: 18.sp,
// //                             fontWeight: FontWeight.w600,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   );
// //                 }),
// //                 SizedBox(height: 18.h),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }
// // edit_profile_screen.dart
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'edit_profile_controller.dart';
//
// class EditProfileScreen extends StatelessWidget {
//   EditProfileScreen({Key? key}) : super(key: key);
//
//   final EditProfileController ctrl = Get.put(EditProfileController());
//
//   final Color accentOrange = const Color(0xFFFB6B41);
//   final Color fieldGrey = const Color(0xFFF0F0F0);
//   final Color labelColor = const Color(0xFF222430);
//
//   Widget _buildLabel(String text) => Padding(
//     padding: EdgeInsets.only(bottom: 8.h),
//     child: Text(
//       text,
//       style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: labelColor),
//     ),
//   );
//
//   Widget _buildField({
//     required TextEditingController controller,
//     String? hint,
//     TextInputType keyboardType = TextInputType.text,
//   }) =>
//       Container(
//         decoration: BoxDecoration(
//           color: fieldGrey,
//           borderRadius: BorderRadius.circular(12.r),
//         ),
//         padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//         child: TextField(
//           controller: controller,
//           keyboardType: keyboardType,
//           style: TextStyle(fontSize: 15.sp),
//           decoration: InputDecoration(
//             border: InputBorder.none,
//             isDense: true,
//             hintText: hint,
//           ),
//         ),
//       );
//
//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: const SystemUiOverlayStyle(
//         statusBarColor: Colors.transparent,
//         statusBarIconBrightness: Brightness.dark,
//         statusBarBrightness: Brightness.light,
//       ),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Obx(() {
//             if (ctrl.isLoading.value) {
//               return const Center(child: CircularProgressIndicator());
//             }
//
//             return Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20.w),
//               child: Column(
//                 children: [
//                   SizedBox(height: 18.h),
//                   // Top bar
//                   Row(
//                     children: [
//                       GestureDetector(
//                         onTap: () => Navigator.pop(context),
//                         child: Container(
//                           width: 44.w,
//                           height: 44.w,
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(color: const Color(0xFFF0F0F0)),
//                             shape: BoxShape.circle,
//                           ),
//                           child: Icon(Icons.arrow_back_ios_new, size: 18.sp, color: Colors.black87),
//                         ),
//                       ),
//                       Expanded(
//                         child: Center(
//                           child: Text(
//                             "Edit Profile",
//                             style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w700),
//                           ),
//                         ),
//                       ),
//                       SizedBox(width: 44.w),
//                     ],
//                   ),
//
//                   SizedBox(height: 18.h),
//
//                   // Avatar
//                   GestureDetector(
//                     onTap: ctrl.pickProfileImage,
//                     child: Obx(() {
//                       final imagePath = ctrl.profileImagePath.value;
//                       return CircleAvatar(
//                         radius: 60.w,
//                         backgroundImage: imagePath == null
//                             ? const AssetImage('assets/images/profile.png') as ImageProvider
//                             : (imagePath.startsWith('assets/')
//                             ? AssetImage(imagePath)
//                             : FileImage(File(imagePath))),
//                       );
//                     }),
//                   ),
//
//                   SizedBox(height: 28.h),
//
//                   // Form
//                   Expanded(
//                     child: SingleChildScrollView(
//                       physics: const BouncingScrollPhysics(),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildLabel("Full Name"),
//                           _buildField(controller: ctrl.fullNameController, hint: "Full Name"),
//                           SizedBox(height: 18.h),
//                           _buildLabel("Email"),
//                           _buildField(
//                             controller: ctrl.emailController,
//                             hint: "Email",
//                             keyboardType: TextInputType.emailAddress,
//                           ),
//                           SizedBox(height: 18.h),
//                           _buildLabel("Phone Number"),
//                           _buildField(
//                             controller: ctrl.phoneController,
//                             hint: "Phone Number",
//                             keyboardType: TextInputType.phone,
//                           ),
//                           SizedBox(height: 18.h),
//                           _buildLabel("Alternative Phone Number"),
//                           _buildField(
//                             controller: ctrl.altPhoneController,
//                             hint: "Alternative Phone Number",
//                             keyboardType: TextInputType.phone,
//                           ),
//                           SizedBox(height: 18.h),
//                           _buildLabel("Address"),
//                           _buildField(controller: ctrl.addressController, hint: "Address"),
//                           SizedBox(height: 18.h),
//                           _buildLabel("City"),
//                           _buildField(controller: ctrl.cityController, hint: "City"),
//                           SizedBox(height: 18.h),
//                           _buildLabel("State"),
//                           _buildField(controller: ctrl.stateController, hint: "State"),
//                           SizedBox(height: 18.h),
//                           _buildLabel("Pin Code"),
//                           _buildField(
//                             controller: ctrl.pinController,
//                             hint: "Pin Code",
//                             keyboardType: TextInputType.number,
//                           ),
//                           SizedBox(height: 28.h),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   // Save button
//                   Obx(() {
//                     return GestureDetector(
//                       onTap: ctrl.isSaving.value ? null : ctrl.saveProfile,
//                       child: Container(
//                         height: 58.h,
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [accentOrange, const Color(0xFFF9735B)],
//                           ),
//                           borderRadius: BorderRadius.circular(40.r),
//                         ),
//                         child: Center(
//                           child: ctrl.isSaving.value
//                               ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
//                               : Text(
//                             "Save Changes",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 18.sp,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ),
//                     );
//                   }),
//                   SizedBox(height: 18.h),
//                 ],
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'edit_profile_controller.dart';

class EditProfileScreen extends StatelessWidget {
  EditProfileScreen({Key? key}) : super(key: key);

  final EditProfileController ctrl = Get.put(EditProfileController());

  final Color accentOrange = const Color(0xFFFB6B41);
  final Color fieldGrey = const Color(0xFFF8F8F8);
  final Color labelColor = const Color(0xFF222430);
  final Color textGrey = const Color(0xFF9E9E9E);

  Widget _buildLabel(String text) => Padding(
    padding: EdgeInsets.only(bottom: 8.h),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 15.sp,
        fontWeight: FontWeight.w600,
        color: labelColor,
      ),
    ),
  );

  Widget _buildField({
    required TextEditingController controller,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    bool enabled = true,
  }) =>
      Container(
        decoration: BoxDecoration(
          color: enabled ? fieldGrey : const Color(0xFFF0F0F0),
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
        child: TextField(
          controller: controller,
          enabled: enabled,
          keyboardType: keyboardType,
          style: TextStyle(
            fontSize: 15.sp,
            color: enabled ? Colors.black : textGrey,
          ),
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Obx(() {
            if (ctrl.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  SizedBox(height: 18.h),
                  // 🔙 Header
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 44.w,
                          height: 44.w,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: const Color(0xFFE0E0E0)),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.arrow_back_ios_new,
                              size: 18.sp, color: Colors.black87),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            "Edit Profile",
                            style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 44.w),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // // 👤 Profile Image
                  // GestureDetector(
                  //   onTap: ctrl.pickProfileImage,
                  //   child: Obx(() {
                  //     final imagePath = ctrl.profileImagePath.value;
                  //     return Stack(
                  //       alignment: Alignment.bottomRight,
                  //       children: [
                  //         CircleAvatar(
                  //           radius: 55.w,
                  //           backgroundImage: imagePath == null
                  //               ? const AssetImage('assets/images/profile.png')
                  //           as ImageProvider
                  //               : (imagePath.startsWith('assets/')
                  //               ? AssetImage(imagePath)
                  //               : FileImage(File(imagePath))),
                  //         ),
                  //         // Container(
                  //         //   padding: EdgeInsets.all(6.w),
                  //         //   decoration: BoxDecoration(
                  //         //     color: accentOrange,
                  //         //     shape: BoxShape.circle,
                  //         //   ),
                  //         //   child: Icon(Icons.camera_alt,
                  //         //       color: Colors.white, size: 18.sp),
                  //         // )
                  //       ],
                  //     );
                  //   }),
                  // ),
// 👤 Profile Image
                  GestureDetector(
                    onTap: ctrl.pickProfileImage,
                    child: Obx(() {
                      final imagePath = ctrl.profileImagePath.value;

                      return Center(
                        child: CircleAvatar(
                          radius: 50.w,
                          backgroundColor: Colors.transparent, // No background color
                          backgroundImage: imagePath == null
                              ? const AssetImage('assets/images/profile.png') as ImageProvider
                              : (imagePath.startsWith('assets/')
                              ? AssetImage(imagePath)
                              : FileImage(File(imagePath))),
                        ),
                      );
                    }),
                  ),

                  SizedBox(height: 25.h),

                  // 📝 Form Fields
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("Full Name"),
                          _buildField(
                              controller: ctrl.fullNameController,
                              hint: "Full Name"),
                          SizedBox(height: 16.h),
                          _buildLabel("Email"),
                          _buildField(
                            controller: ctrl.emailController,
                            hint: "Email",
                            keyboardType: TextInputType.emailAddress,
                            enabled: false, // ❌ Not editable
                          ),
                          SizedBox(height: 16.h),
                          _buildLabel("Phone Number"),
                          _buildField(
                            controller: ctrl.phoneController,
                            hint: "Phone Number",
                            keyboardType: TextInputType.phone,
                            enabled: false, // ❌ Not editable
                          ),
                          SizedBox(height: 16.h),
                          _buildLabel("Alternative Phone Number"),
                          _buildField(
                            controller: ctrl.altPhoneController,
                            hint: "Alternative Phone Number",
                            keyboardType: TextInputType.phone,
                          ),
                          SizedBox(height: 16.h),
                          _buildLabel("Address"),
                          _buildField(
                              controller: ctrl.addressController,
                              hint: "Address"),
                          SizedBox(height: 16.h),
                          _buildLabel("City"),
                          _buildField(
                              controller: ctrl.cityController, hint: "City"),
                          SizedBox(height: 16.h),
                          _buildLabel("State"),
                          _buildField(
                              controller: ctrl.stateController, hint: "State"),
                          SizedBox(height: 16.h),
                          _buildLabel("Pin Code"),
                          _buildField(
                            controller: ctrl.pinController,
                            hint: "Pin Code",
                            keyboardType: TextInputType.number,
                          ),
                          SizedBox(height: 30.h),
                          // 💾 Save Changes Button
                          Obx(() {
                            return GestureDetector(
                              onTap: ctrl.isSaving.value ? null : ctrl.saveProfile,
                              child: Container(
                                height: 40.h,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [accentOrange, const Color(0xFFF9735B)],
                                  ),
                                  borderRadius: BorderRadius.circular(40.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: accentOrange.withOpacity(0.4),
                                      blurRadius: 6,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: ctrl.isSaving.value
                                      ? const CircularProgressIndicator(
                                      color: Colors.white, strokeWidth: 2)
                                      : Text(
                                    "Save Changes",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 17.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                          SizedBox(height: 18.h),
                        ],
                      ),
                    ),
                  ),

                  // // 💾 Save Changes Button
                  // Obx(() {
                  //   return GestureDetector(
                  //     onTap: ctrl.isSaving.value ? null : ctrl.saveProfile,
                  //     child: Container(
                  //       height: 55.h,
                  //       width: double.infinity,
                  //       decoration: BoxDecoration(
                  //         gradient: LinearGradient(
                  //           colors: [accentOrange, const Color(0xFFF9735B)],
                  //         ),
                  //         borderRadius: BorderRadius.circular(40.r),
                  //         boxShadow: [
                  //           BoxShadow(
                  //             color: accentOrange.withOpacity(0.4),
                  //             blurRadius: 6,
                  //             offset: const Offset(0, 4),
                  //           ),
                  //         ],
                  //       ),
                  //       child: Center(
                  //         child: ctrl.isSaving.value
                  //             ? const CircularProgressIndicator(
                  //             color: Colors.white, strokeWidth: 2)
                  //             : Text(
                  //           "Save Changes",
                  //           style: TextStyle(
                  //             color: Colors.white,
                  //             fontSize: 17.sp,
                  //             fontWeight: FontWeight.w600,
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   );
                  // }),
                  // SizedBox(height: 18.h),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
