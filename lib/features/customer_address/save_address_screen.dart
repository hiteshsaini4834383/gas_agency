//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'save_address_controller.dart';
//
// class SaveAddressScreen extends StatelessWidget {
//   const SaveAddressScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final ctrl = Get.put(SaveAddressController());
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text("Add New Address"),
//         backgroundColor: const Color(0xFF007BFF),
//         foregroundColor: Colors.white,
//         elevation: 2,
//         shape: const RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16.w),
//         child: SingleChildScrollView(
//           child: Container(
//             padding: EdgeInsets.all(16.w),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16.r),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black12,
//                   blurRadius: 8,
//                   offset: const Offset(0, 3),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Enter your address details below 👇",
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: Colors.black87,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 SizedBox(height: 16.h),
//
//                 _buildTextField(ctrl.houseNoController, "House No *"),
//                 _buildTextField(ctrl.buildingNameController, "Building Name"),
//                 _buildTextField(ctrl.areaController, "Area *"),
//                 _buildTextField(ctrl.districtController, "District *"),
//                 _buildTextField(ctrl.stateController, "State *"),
//                 _buildTextField(ctrl.countryController, "Country *"),
//                 _buildTextField(
//                   ctrl.pinCodeController,
//                   "Pincode *",
//                   keyboardType: TextInputType.number,
//                 ),
//                 _buildTextField(
//                   ctrl.addressTypeController,
//                   "Address Type (Home / Work)",
//                 ),
//
//                 SizedBox(height: 24.h),
//
//                 // Save button
//                 Obx(() {
//                   return SizedBox(
//                     width: double.infinity,
//                     height: 50.h,
//                     child: ElevatedButton(
//                       onPressed: ctrl.isLoading.value ? null : ctrl.saveAddress,
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF007BFF),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                         elevation: 2,
//                       ),
//                       child: ctrl.isLoading.value
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : Text(
//                         "Save Address",
//                         style: TextStyle(
//                           fontSize: 16.sp,
//                           fontWeight: FontWeight.w600,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   );
//                 }),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField(TextEditingController controller, String label,
//       {TextInputType keyboardType = TextInputType.text}) {
//     return Padding(
//       padding: EdgeInsets.only(bottom: 12.h),
//       child: TextField(
//         controller: controller,
//         keyboardType: keyboardType,
//         decoration: InputDecoration(
//           labelText: label,
//           labelStyle: TextStyle(fontSize: 14.sp, color: Colors.black87),
//           focusedBorder: OutlineInputBorder(
//             borderSide: const BorderSide(color: Color(0xFF007BFF), width: 1.4),
//             borderRadius: BorderRadius.circular(12.r),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
//             borderRadius: BorderRadius.circular(12.r),
//           ),
//           contentPadding:
//           EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'save_address_controller.dart';

class SaveAddressScreen extends StatelessWidget {
  const SaveAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(SaveAddressController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Obx(() => Text(
          ctrl.isEdit.value ? "Edit Address" : "Add New Address",
        )),
        backgroundColor: const Color(0xFF007BFF),
        foregroundColor: Colors.white,
        elevation: 2,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ctrl.isEdit.value
                      ? "Update your address details 👇"
                      : "Enter your address details below 👇",
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 16.h),

                _buildTextField(ctrl.houseNoController, "House No *"),
                _buildTextField(ctrl.buildingNameController, "Building Name"),
                _buildTextField(ctrl.areaController, "Area *"),
                _buildTextField(ctrl.districtController, "District *"),
                _buildTextField(ctrl.stateController, "State *"),
                _buildTextField(ctrl.countryController, "Country *"),
                _buildTextField(
                  ctrl.pinCodeController,
                  "Pincode *",
                  keyboardType: TextInputType.number,
                ),
                _buildTextField(
                  ctrl.addressTypeController,
                  "Address Type (Home / Work)",
                ),

                SizedBox(height: 24.h),

                // Save or Update button
                Obx(() {
                  return SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      onPressed: ctrl.isLoading.value
                          ? null
                          : ctrl.saveOrUpdateAddress,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF007BFF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        elevation: 2,
                      ),
                      child: ctrl.isLoading.value
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                        ctrl.isEdit.value
                            ? "Update Address"
                            : "Save Address",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(fontSize: 14.sp, color: Colors.black87),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF007BFF), width: 1.4),
            borderRadius: BorderRadius.circular(12.r),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          contentPadding:
          EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        ),
      ),
    );
  }
}
