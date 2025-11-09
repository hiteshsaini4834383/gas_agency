//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'new_connection_form_controller.dart';
//
// class NewConnectionFormScreen extends StatelessWidget {
//   NewConnectionFormScreen({Key? key}) : super(key: key);
//
//   final NewConnectionFormController ctrl = Get.put(NewConnectionFormController());
//
//   @override
//   Widget build(BuildContext context) {
//     return AnnotatedRegion<SystemUiOverlayStyle>(
//       value: SystemUiOverlayStyle(
//         statusBarColor: Colors.transparent,
//         statusBarIconBrightness: Brightness.dark, // Black icons for white background
//         statusBarBrightness: Brightness.light, // For iOS
//       ),
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         body: SafeArea(
//           child: Column(
//             children: [
//               // Top Bar
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       onPressed: () {
//                         Navigator.pop(context); // closes the current screen
//                       },
//                       icon: Icon(Icons.arrow_back, color: Colors.black),
//                     ),
//
//                     SizedBox(width: 10.w),
//                     Expanded(
//                       child: Text(
//                         "New Connection Form",
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               // Form Content
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       _buildFormField(
//                         title: "Full Name",
//                         hintText: "Enter your full name*",
//                         onChanged: (val) => ctrl.fullName.value = val,
//                       ),
//                       _buildFormField(
//                         title: "Mobile Number",
//                         hintText: "Enter your mobile number*",
//                         keyboardType: TextInputType.phone,
//                         maxLength: 10,
//                         onChanged: (val) => ctrl.mobileNumber.value = val,
//                       ),
//                       _buildFormField(
//                         title: "Adhaar Number",
//                         hintText: "Enter your Adhaar number(optional)",
//                         keyboardType: TextInputType.number,
//                         maxLength: 12,
//                         onChanged: (val) => ctrl.adhaarNumber.value = val,
//                       ),
//                       _buildDropdownField(
//                         title: "GAS Company",
//                         value: ctrl.gasType.value,
//                         items: ctrl.gasTypes,
//                         onChanged: (val) {
//                           if (val != null) {
//                             ctrl.gasType.value = val;
//                             // The selectedGasConnectionId will be updated automatically by the controller
//                           }
//                         },
//                       ),
//                       _buildFormField(
//                         title: "Service Area(optional)",
//                         hintText: "Enter your service area",
//                         onChanged: (val) => ctrl.landmark.value = val,
//                       ),
//                       _buildFormField(
//                         title: "Para*",
//                         hintText: "Enter your para",
//                         onChanged: (val) => ctrl.para.value = val,
//                       ),
//                       _buildFormField(
//                         title: "Village*",
//                         hintText: "Enter your village",
//                         onChanged: (val) => ctrl.village.value = val,
//                       ),
//                       _buildFormField(
//                         title: "Post Office*",
//                         hintText: "Enter your post office",
//                         onChanged: (val) => ctrl.landmark.value = val,
//                       ),
//                       _buildFormField(
//                         title: "Pin Code*",
//                         hintText: "Enter your Pin Code",
//                         onChanged: (val) => ctrl.landmark.value = val,
//                       ),
//                       _buildFormField(
//                         title: "District*",
//                         hintText: "Enter your district",
//                         onChanged: (val) => ctrl.district.value = val,
//                       ),
//                       // SizedBox(height: 30.h),
//
//                       // Confirm Order Button
//                       SizedBox(
//                         width: double.infinity,
//                         height: 50.h,
//                         child: ElevatedButton(
//                           onPressed: () => ctrl.submitForm(),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.orange,
//                             foregroundColor: Colors.white,
//                             elevation: 0,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12.r),
//                             ),
//                           ),
//                           child: Text(
//                             "Confirm Order",
//                             style: TextStyle(
//                               fontSize: 16.sp,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: 30.h),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//         // Add an Obx widget to listen to snackbar changes
//         bottomNavigationBar: Obx(() {
//           // Only show snackbar if there's a message
//           if (ctrl.snackbarMessage.value.isNotEmpty) {
//             // Schedule the snackbar to be shown after the current frame
//             WidgetsBinding.instance.addPostFrameCallback((_) {
//               // Show the snackbar using ScaffoldMessenger
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text(ctrl.snackbarMessage.value),
//                   backgroundColor: ctrl.isSnackbarSuccess.value ? Colors.green : Colors.red,
//                   duration: Duration(seconds: 3),
//                   behavior: SnackBarBehavior.floating,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   margin: EdgeInsets.all(10),
//                 ),
//               );
//
//               // Clear the snackbar message after showing it
//               ctrl.snackbarMessage.value = '';
//             });
//           }
//           // Return an empty widget
//           return SizedBox.shrink();
//         }),
//       ),
//     );
//   }
//
//   Widget _buildFormField({
//     required String title,
//     required String hintText,
//     required Function(String) onChanged,
//     TextInputType keyboardType = TextInputType.text,
//     int? maxLength,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w600,
//             color: Colors.black87,
//           ),
//         ),
//         SizedBox(height: 8.h),
//         TextField(
//           onChanged: onChanged,
//           keyboardType: keyboardType,
//           maxLength: maxLength,
//           decoration: InputDecoration(
//             hintText: hintText,
//             hintStyle: TextStyle(
//               color: Colors.grey[400],
//               fontSize: 14.sp,
//             ),
//             contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: Colors.grey[300]!),
//             ),
//             enabledBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: Colors.grey[300]!),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: Colors.orange),
//             ),
//           ),
//           style: TextStyle(
//             fontSize: 16.sp,
//             color: Colors.black87,
//           ),
//         ),
//         SizedBox(height: 16.h),
//       ],
//     );
//   }
//
//   Widget _buildDropdownField({
//     required String title,
//     required String value,
//     required List<String> items,
//     required Function(String?) onChanged,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 16.sp,
//             fontWeight: FontWeight.w600,
//             color: Colors.black87,
//           ),
//         ),
//         SizedBox(height: 8.h),
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey[300]!),
//             borderRadius: BorderRadius.circular(8.r),
//           ),
//           child: DropdownButton<String>(
//             value: value,
//             isExpanded: true,
//             underline: Container(),
//             icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
//             items: items.map((String item) {
//               return DropdownMenuItem<String>(
//                 value: item,
//                 child: Text(
//                   item,
//                   style: TextStyle(
//                     fontSize: 16.sp,
//                     color: Colors.black87,
//                   ),
//                 ),
//               );
//             }).toList(),
//             onChanged: onChanged,
//           ),
//         ),
//         SizedBox(height: 16.h),
//       ],
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'new_connection_form_controller.dart';
//
// class NewConnectionFormScreen extends StatelessWidget {
//   NewConnectionFormScreen({Key? key}) : super(key: key);
//
//   final NewConnectionFormController ctrl =
//   Get.put(NewConnectionFormController());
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
//           child: Column(
//             children: [
//               // 🔹 Header Bar
//               Container(
//                 width: double.infinity,
//                 padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
//                 child: Row(
//                   children: [
//                     IconButton(
//                       onPressed: () => Navigator.pop(context),
//                       icon: const Icon(Icons.arrow_back, color: Colors.black),
//                     ),
//                     SizedBox(width: 10.w),
//                     Expanded(
//                       child: Text(
//                         "New Connection Form",
//                         style: TextStyle(
//                           fontSize: 20.sp,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                     SizedBox(width: 40.w), // For alignment
//                   ],
//                 ),
//               ),
//
//               // 🔹 Form Section
//               Expanded(
//                 child: SingleChildScrollView(
//                   padding:
//                   EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
//                   child: Obx(
//                         () => Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         _buildFormField(
//                           title: "Full Name",
//                           hintText: "Enter your full name*",
//                           errorText: ctrl.fullNameError.value,
//                           onChanged: (val) => ctrl.fullName.value = val,
//                         ),
//                         _buildFormField(
//                           title: "Mobile Number",
//                           hintText: "Enter your mobile number*",
//                           keyboardType: TextInputType.phone,
//                           maxLength: 10,
//                           errorText: ctrl.mobileNumberError.value,
//                           onChanged: (val) => ctrl.mobileNumber.value = val,
//                         ),
//                         _buildFormField(
//                           title: "Aadhaar Number",
//                           hintText: "Enter your Aadhaar number*",
//                           keyboardType: TextInputType.number,
//                           maxLength: 12,
//                           errorText: ctrl.adhaarNumberError.value,
//                           onChanged: (val) => ctrl.adhaarNumber.value = val,
//                         ),
//                         _buildDropdownField(
//                           title: "GAS Company",
//                           value: ctrl.gasType.value,
//                           items: ctrl.gasTypes,
//                           onChanged: (val) {
//                             if (val != null) ctrl.gasType.value = val;
//                           },
//                         ),
//                         _buildFormField(
//                           title: "Service Area",
//                           hintText: "Enter your service area",
//                           onChanged: (val) => ctrl.landmark.value = val,
//                         ),
//                         _buildFormField(
//                           title: "Para*",
//                           hintText: "Enter your para",
//                           errorText: ctrl.paraError.value,
//                           onChanged: (val) => ctrl.para.value = val,
//                         ),
//                         _buildFormField(
//                           title: "Village*",
//                           hintText: "Enter your village",
//                           errorText: ctrl.villageError.value,
//                           onChanged: (val) => ctrl.village.value = val,
//                         ),
//                         _buildFormField(
//                           title: "Post Office*",
//                           hintText: "Enter your post office",
//                           errorText: ctrl.postOfficeError.value,
//                           onChanged: (val) => ctrl.postOffice.value = val,
//                         ),
//                         _buildFormField(
//                           title: "Pin Code*",
//                           hintText: "Enter your Pin Code",
//                           keyboardType: TextInputType.number,
//                           errorText: ctrl.pinCodeError.value,
//                           onChanged: (val) => ctrl.pinCode.value = val,
//                         ),
//                         _buildFormField(
//                           title: "District*",
//                           hintText: "Enter your district",
//                           errorText: ctrl.districtError.value,
//                           onChanged: (val) => ctrl.district.value = val,
//                         ),
//
//                         // 🔹 Submit Button
//                         SizedBox(height: 20.h),
//                         SizedBox(
//                           width: double.infinity,
//                           height: 50.h,
//                           child: ElevatedButton(
//                             onPressed: () => ctrl.submitForm(),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.orange,
//                               foregroundColor: Colors.white,
//                               elevation: 2,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12.r),
//                               ),
//                             ),
//                             child: Text(
//                               "Confirm Order",
//                               style: TextStyle(
//                                 fontSize: 16.sp,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: 30.h),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         // 🔹 Snackbar Listener
//         bottomNavigationBar: Obx(() {
//           if (ctrl.snackbarMessage.value.isNotEmpty) {
//             WidgetsBinding.instance.addPostFrameCallback((_) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text(ctrl.snackbarMessage.value),
//                   backgroundColor: ctrl.isSnackbarSuccess.value
//                       ? Colors.green
//                       : Colors.red,
//                   duration: const Duration(seconds: 3),
//                   behavior: SnackBarBehavior.floating,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   margin: const EdgeInsets.all(10),
//                 ),
//               );
//               ctrl.snackbarMessage.value = '';
//             });
//           }
//           return const SizedBox.shrink();
//         }),
//       ),
//     );
//   }
//
//   // 🔹 Text Field Builder with Error Handling
//   Widget _buildFormField({
//     required String title,
//     required String hintText,
//     required Function(String) onChanged,
//     String? errorText,
//     TextInputType keyboardType = TextInputType.text,
//     int? maxLength,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title,
//             style: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87)),
//         SizedBox(height: 8.h),
//         TextField(
//           onChanged: onChanged,
//           keyboardType: keyboardType,
//           maxLength: maxLength,
//           decoration: InputDecoration(
//             hintText: hintText,
//             counterText: '',
//             errorText: errorText?.isNotEmpty == true ? errorText : null,
//             hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14.sp),
//             contentPadding:
//             EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: BorderSide(color: Colors.grey[300]!),
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(8.r),
//               borderSide: const BorderSide(color: Colors.orange),
//             ),
//           ),
//           style: TextStyle(fontSize: 16.sp, color: Colors.black87),
//         ),
//         SizedBox(height: 14.h),
//       ],
//     );
//   }
//
//   // 🔹 Dropdown Builder
//   Widget _buildDropdownField({
//     required String title,
//     required String value,
//     required List<String> items,
//     required Function(String?) onChanged,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title,
//             style: TextStyle(
//                 fontSize: 16.sp,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black87)),
//         SizedBox(height: 8.h),
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: 16.w),
//           decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey[300]!),
//             borderRadius: BorderRadius.circular(8.r),
//           ),
//           child: DropdownButton<String>(
//             value: value,
//             isExpanded: true,
//             underline: Container(),
//             icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
//             items: items.map((String item) {
//               return DropdownMenuItem<String>(
//                 value: item,
//                 child: Text(item,
//                     style:
//                     TextStyle(fontSize: 16.sp, color: Colors.black87)),
//               );
//             }).toList(),
//             onChanged: onChanged,
//           ),
//         ),
//         SizedBox(height: 16.h),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'new_connection_form_controller.dart';

class NewConnectionFormScreen extends StatelessWidget {
  NewConnectionFormScreen({Key? key}) : super(key: key);

  final NewConnectionFormController ctrl = Get.put(NewConnectionFormController());

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              // 🔹 Header Bar
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.black),
                    ),
                    Expanded(
                      child: Text(
                        "New Connection Form",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(width: 40.w),
                  ],
                ),
              ),

              // 🔹 Form Section
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() => _buildFormField(
                        title: "Full Name",
                        hintText: "Enter your full name*",
                        errorText: ctrl.fullNameError.value,
                        onChanged: (val) => ctrl.fullName.value = val,
                      )),
                      Obx(() => _buildFormField(
                        title: "Mobile Number",
                        hintText: "Enter your mobile number*",
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        errorText: ctrl.mobileNumberError.value,
                        onChanged: (val) => ctrl.mobileNumber.value = val,
                      )),
                      Obx(() => _buildFormField(
                        title: "Aadhaar Number",
                        hintText: "Enter your Aadhaar number*",
                        keyboardType: TextInputType.number,
                        maxLength: 12,
                        errorText: ctrl.adhaarNumberError.value,
                        onChanged: (val) => ctrl.adhaarNumber.value = val,
                      )),
                      Obx(() => _buildDropdownField(
                        title: "GAS Company",
                        value: ctrl.gasType.value,
                        items: ctrl.gasTypes,
                        onChanged: (val) {
                          if (val != null) ctrl.gasType.value = val;
                        },
                      )),
                      _buildFormField(
                        title: "Service Area",
                        hintText: "Enter your service area",
                        onChanged: (val) => ctrl.landmark.value = val,
                      ),
                      Obx(() => _buildFormField(
                        title: "Para*",
                        hintText: "Enter your para",
                        errorText: ctrl.paraError.value,
                        onChanged: (val) => ctrl.para.value = val,
                      )),
                      Obx(() => _buildFormField(
                        title: "Village*",
                        hintText: "Enter your village",
                        errorText: ctrl.villageError.value,
                        onChanged: (val) => ctrl.village.value = val,
                      )),
                      Obx(() => _buildFormField(
                        title: "Post Office*",
                        hintText: "Enter your post office",
                        errorText: ctrl.postOfficeError.value,
                        onChanged: (val) => ctrl.postOffice.value = val,
                      )),
                      Obx(() => _buildFormField(
                        title: "Pin Code*",
                        hintText: "Enter your Pin Code",
                        keyboardType: TextInputType.number,
                        errorText: ctrl.pinCodeError.value,
                        onChanged: (val) => ctrl.pinCode.value = val,
                      )),
                      Obx(() => _buildFormField(
                        title: "District*",
                        hintText: "Enter your district",
                        errorText: ctrl.districtError.value,
                        onChanged: (val) => ctrl.district.value = val,
                      )),

                      SizedBox(height: 20.h),

                      // 🔹 Submit Button
                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                          onPressed: () => ctrl.submitForm(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange,
                            foregroundColor: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            "Confirm Order",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 30.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        // 🔹 Snackbar Listener
        bottomNavigationBar: Obx(() {
          if (ctrl.snackbarMessage.value.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(ctrl.snackbarMessage.value),
                  backgroundColor:
                  ctrl.isSnackbarSuccess.value ? Colors.green : Colors.red,
                  duration: const Duration(seconds: 3),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.all(10),
                ),
              );
              ctrl.snackbarMessage.value = '';
            });
          }
          return const SizedBox.shrink();
        }),
      ),
    );
  }

  // 🔹 Text Field Builder
  Widget _buildFormField({
    required String title,
    required String hintText,
    required Function(String) onChanged,
    String? errorText,
    TextInputType keyboardType = TextInputType.text,
    int? maxLength,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87)),
        SizedBox(height: 8.h),
        TextField(
          onChanged: onChanged,
          keyboardType: keyboardType,
          maxLength: maxLength,
          decoration: InputDecoration(
            hintText: hintText,
            counterText: '',
            errorText: errorText?.isNotEmpty == true ? errorText : null,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14.sp),
            contentPadding:
            EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Colors.orange),
            ),
          ),
          style: TextStyle(fontSize: 16.sp, color: Colors.black87),
        ),
        SizedBox(height: 14.h),
      ],
    );
  }

  // 🔹 Dropdown Builder
  Widget _buildDropdownField({
    required String title,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: Colors.black87)),
        SizedBox(height: 8.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: Container(),
            icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
            items: items.map((String item) {
              return DropdownMenuItem<String>(
                value: item,
                child: Text(item,
                    style:
                    TextStyle(fontSize: 16.sp, color: Colors.black87)),
              );
            }).toList(),
            onChanged: onChanged,
          ),
        ),
        SizedBox(height: 16.h),
      ],
    );
  }
}
