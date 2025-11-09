// // import 'package:flutter/material.dart';
// // import 'package:flutter_screenutil/flutter_screenutil.dart';
// // import 'package:gas_agency/features/customer_address/save_address_screen.dart';
// // import 'package:get/get.dart';
// // import 'customer_address_controller.dart';
// //
// // class CustomerAddressScreen extends StatelessWidget {
// //   const CustomerAddressScreen({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final ctrl = Get.put(CustomerAddressController());
// //
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         title: Text(
// //           "My Addresses",
// //           style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
// //         ),
// //         centerTitle: true,
// //         backgroundColor: Colors.white,
// //         elevation: 0,
// //         foregroundColor: Colors.black,
// //       ),
// //       body: Obx(() {
// //         if (ctrl.isLoading.value) {
// //           return const Center(child: CircularProgressIndicator());
// //         }
// //
// //         if (ctrl.errorMessage.isNotEmpty) {
// //           return Center(
// //             child: Text(
// //               ctrl.errorMessage.value,
// //               style: TextStyle(fontSize: 14.sp, color: Colors.red),
// //             ),
// //           );
// //         }
// //
// //         if (ctrl.addressList.isEmpty) {
// //           return Center(
// //             child: Text(
// //               "No addresses found.",
// //               style: TextStyle(fontSize: 15.sp, color: Colors.grey),
// //             ),
// //           );
// //         }
// //
// //         return Padding(
// //           padding: EdgeInsets.all(12.w),
// //           child: ListView.builder(
// //             itemCount: ctrl.addressList.length,
// //             itemBuilder: (context, index) {
// //               final address = ctrl.addressList[index];
// //               return Container(
// //                 margin: EdgeInsets.only(bottom: 12.h),
// //                 padding: EdgeInsets.all(14.w),
// //                 decoration: BoxDecoration(
// //                   color: Colors.white,
// //                   borderRadius: BorderRadius.circular(12.r),
// //                   border: Border.all(
// //                     color: const Color(0xFF007BFF), // 💙 Blue outline border
// //                     width: 1.5,
// //                   ),
// //                   boxShadow: [
// //                     BoxShadow(
// //                       color: Colors.black12,
// //                       blurRadius: 6.r,
// //                       offset: const Offset(0, 3),
// //                     ),
// //                   ],
// //                 ),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     Row(
// //                       children: [
// //                         Icon(
// //                           Icons.location_on_outlined,
// //                           color: const Color(0xFF007BFF), // 💙 Blue icon
// //                           size: 22.sp,
// //                         ),
// //                         SizedBox(width: 6.w),
// //                         Text(
// //                           address["address_type"] ?? "Address",
// //                           style: TextStyle(
// //                             fontSize: 15.sp,
// //                             fontWeight: FontWeight.w600,
// //                             color: Colors.black,
// //                           ),
// //                         ),
// //                         const Spacer(),
// //                         if (address["is_default"] == 1)
// //                           Container(
// //                             padding: EdgeInsets.symmetric(
// //                                 horizontal: 8.w, vertical: 4.h),
// //                             decoration: BoxDecoration(
// //                               color: Colors.blue.shade100,
// //                               borderRadius: BorderRadius.circular(8.r),
// //                             ),
// //                             child: Text(
// //                               "Default",
// //                               style: TextStyle(
// //                                 fontSize: 12.sp,
// //                                 color: Colors.blue.shade800,
// //                                 fontWeight: FontWeight.w500,
// //                               ),
// //                             ),
// //                           ),
// //                       ],
// //                     ),
// //                     SizedBox(height: 6.h),
// //                     Text(
// //                       "${address["house_no"] ?? ""}, ${address["building_name"] ?? ""}",
// //                       style: TextStyle(fontSize: 13.sp, color: Colors.black87),
// //                     ),
// //                     Text(
// //                       "${address["area"] ?? ""}, ${address["district"] ?? ""}",
// //                       style: TextStyle(fontSize: 13.sp, color: Colors.black87),
// //                     ),
// //                     Text(
// //                       "${address["state"] ?? ""}, ${address["country"] ?? ""} - ${address["pin_code"] ?? ""}",
// //                       style: TextStyle(fontSize: 13.sp, color: Colors.black87),
// //                     ),
// //                     SizedBox(height: 8.h),
// //                     Text(
// //                       "📅 Added on: ${address["created_at"] ?? ""}",
// //                       style: TextStyle(
// //                         fontSize: 12.sp,
// //                         color: Colors.grey[600],
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               );
// //             },
// //           ),
// //         );
// //       }),
// //
// //       // 💙 Floating button to add new address
// //       floatingActionButton: FloatingActionButton.extended(
// //         onPressed: () => Get.to(() => SaveAddressScreen()),
// //         backgroundColor: const Color(0xFF007BFF),
// //         icon: const Icon(Icons.add, color: Colors.white),
// //         label: const Text(
// //           "Add New Address",
// //           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
// //         ),
// //       ),
// //     );
// //   }
// // }
//
//
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart'; // 👈 add this import at the top
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:gas_agency/features/customer_address/save_address_screen.dart';
// import 'package:get/get.dart';
// import 'customer_address_controller.dart';
//
// class CustomerAddressScreen extends StatelessWidget {
//   const CustomerAddressScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final ctrl = Get.put(CustomerAddressController());
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: Text(
//           "My Addresses",
//           style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         elevation: 0,
//         foregroundColor: Colors.black,
//       ),
//       body: Obx(() {
//         if (ctrl.isLoading.value) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (ctrl.errorMessage.isNotEmpty) {
//           return Center(
//             child: Text(
//               ctrl.errorMessage.value,
//               style: TextStyle(fontSize: 14.sp, color: Colors.red),
//             ),
//           );
//         }
//
//         if (ctrl.addressList.isEmpty) {
//           return Center(
//             child: Text(
//               "No addresses found.",
//               style: TextStyle(fontSize: 15.sp, color: Colors.grey),
//             ),
//           );
//         }
//
//         return Padding(
//           // padding: EdgeInsets.all(12.w),
//           padding: EdgeInsets.only(
//             left: 12.w,
//             right: 12.w,
//             top: 12.w,
//             bottom: 60.h, // 👈 Extra bottom padding added
//           ),
//           child: ListView.builder(
//             itemCount: ctrl.addressList.length,
//             itemBuilder: (context, index) {
//               final address = ctrl.addressList[index];
//               return Container(
//                 margin: EdgeInsets.only(bottom: 12.h),
//                 padding: EdgeInsets.all(14.w),
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(12.r),
//                   border: Border.all(
//                     color: const Color(0xFF007BFF),
//                     width: 1.5,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black12,
//                       blurRadius: 6.r,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // 👇 Row with title, default badge, and edit/delete icons
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Icon(
//                           Icons.location_on_outlined,
//                           color: const Color(0xFF007BFF),
//                           size: 22.sp,
//                         ),
//                         SizedBox(width: 6.w),
//                         Expanded(
//                           child: Text(
//                             address["address_type"] ?? "Address",
//                             style: TextStyle(
//                               fontSize: 15.sp,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black,
//                             ),
//                           ),
//                         ),
//                         if (address["is_default"] == 1)
//                           Container(
//                             padding: EdgeInsets.symmetric(
//                                 horizontal: 8.w, vertical: 4.h),
//                             decoration: BoxDecoration(
//                               color: Colors.blue.shade100,
//                               borderRadius: BorderRadius.circular(8.r),
//                             ),
//                             child: Text(
//                               "Default",
//                               style: TextStyle(
//                                 fontSize: 12.sp,
//                                 color: Colors.blue.shade800,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         SizedBox(width: 8.w),
//
//                         // ✏️ Edit Icon
//                         // InkWell(
//                         //   onTap: () {
//                         //     Get.to(() => SaveAddressScreen(),
//                         //         arguments: address);
//                         //   },
//                         //   child: Icon(
//                         //     Icons.edit,
//                         //     color: Colors.blue,
//                         //     size: 22.sp,
//                         //   ),
//                         // ),
//                         // Inside your edit InkWell in CustomerAddressScreen
//                         InkWell(
//                           onTap: () {
//                             Get.to(
//                                   () => const SaveAddressScreen(),
//                               arguments: {
//                                 "isEdit": true,
//                                 "address": address, // pass entire address map
//                               },
//                             );
//                           },
//                           child: Icon(
//                             Icons.edit,
//                             color: Colors.blue,
//                             size: 22.sp,
//                           ),
//                         ),
//
//                         SizedBox(width: 8.w),
//
//                         // 🗑️ Delete Icon
//                         InkWell(
//                           onTap: () {
//                             Get.defaultDialog(
//                               title: "Delete Address",
//                               middleText:
//                               "Are you sure you want to delete this address?",
//                               textConfirm: "Yes",
//                               textCancel: "No",
//                               confirmTextColor: Colors.white,
//                               onConfirm: () {
//                                 ctrl.deleteAddress(address["id"]);
//                                 Get.back();
//                               },
//                             );
//                           },
//                           child: Icon(
//                             Icons.delete,
//                             color: Colors.red,
//                             size: 22.sp,
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     SizedBox(height: 6.h),
//                     Text(
//                       "${address["house_no"] ?? ""}, ${address["building_name"] ?? ""}",
//                       style: TextStyle(fontSize: 13.sp, color: Colors.black87),
//                     ),
//                     Text(
//                       "${address["area"] ?? ""}, ${address["district"] ?? ""}",
//                       style: TextStyle(fontSize: 13.sp, color: Colors.black87),
//                     ),
//                     Text(
//                       "${address["state"] ?? ""}, ${address["country"] ?? ""} - ${address["pin_code"] ?? ""}",
//                       style: TextStyle(fontSize: 13.sp, color: Colors.black87),
//                     ),
//                     SizedBox(height: 8.h),
//                     // Text(
//                     //   "📅 Added on: ${address["created_at"] ?? ""}",
//                     //   style: TextStyle(
//                     //     fontSize: 12.sp,
//                     //     color: Colors.grey[600],
//                     //   ),
//                     // ),
//                     Text(
//                       "📅 Added on: ${_formatIndianDateTime(address["created_at"])}",
//                       style: TextStyle(
//                         fontSize: 12.sp,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         );
//       }),
//
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => Get.to(() => SaveAddressScreen()),
//         backgroundColor: const Color(0xFF007BFF),
//         icon: const Icon(Icons.add, color: Colors.white),
//         label: const Text(
//           "Add New Address",
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
//         ),
//       ),
//     );
//   }
//   String _formatIndianDateTime(String? dateTimeStr) {
//     if (dateTimeStr == null || dateTimeStr.isEmpty) return "";
//
//     try {
//       final utcTime = DateTime.parse(dateTimeStr).toUtc();
//       final indiaTime = utcTime.add(const Duration(hours: 5, minutes: 30)); // Convert to IST
//       final formatter = DateFormat('dd MMM yyyy, hh:mm a'); // e.g., 06 Nov 2025, 08:15 PM
//       return formatter.format(indiaTime);
//     } catch (e) {
//       return dateTimeStr; // fallback in case of parse error
//     }
//   }
//
// }

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_agency/features/customer_address/save_address_screen.dart';
import 'package:get/get.dart';
import 'customer_address_controller.dart';

class CustomerAddressScreen extends StatefulWidget {
  const CustomerAddressScreen({super.key});

  @override
  State<CustomerAddressScreen> createState() => _CustomerAddressScreenState();
}

class _CustomerAddressScreenState extends State<CustomerAddressScreen>
    with WidgetsBindingObserver {
  final ctrl = Get.put(CustomerAddressController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    debugPrint("🟢 CustomerAddressScreen → initState called");
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      debugPrint("🔵 Screen resumed → refreshing address list...");
      ctrl.fetchCustomerAddresses();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    debugPrint("🔄 Pull-to-refresh triggered → calling API...");
    await ctrl.fetchCustomerAddresses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "My Addresses",
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: RefreshIndicator(
        color: const Color(0xFF007BFF),
        onRefresh: _handleRefresh,
        child: Obx(() {
          if (ctrl.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          if (ctrl.errorMessage.isNotEmpty) {
            return Center(
              child: Text(
                ctrl.errorMessage.value,
                style: TextStyle(fontSize: 14.sp, color: Colors.red),
              ),
            );
          }

          if (ctrl.addressList.isEmpty) {
            return ListView(
              children: [
                SizedBox(height: 200.h),
                Center(
                  child: Text(
                    "No addresses found.",
                    style: TextStyle(fontSize: 15.sp, color: Colors.grey),
                  ),
                ),
              ],
            );
          }

          return Padding(
            padding: EdgeInsets.only(
              left: 12.w,
              right: 12.w,
              top: 12.w,
              bottom: 60.h,
            ),
            child: ListView.builder(
              itemCount: ctrl.addressList.length,
              itemBuilder: (context, index) {
                final address = ctrl.addressList[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 12.h),
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: const Color(0xFF007BFF),
                      width: 1.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6.r,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.location_on_outlined,
                              color: const Color(0xFF007BFF), size: 22.sp),
                          SizedBox(width: 6.w),
                          Expanded(
                            child: Text(
                              address["address_type"] ?? "Address",
                              style: TextStyle(
                                fontSize: 15.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          if (address["is_default"] == 1)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: Colors.blue.shade100,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                "Default",
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  color: Colors.blue.shade800,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          SizedBox(width: 8.w),

                          // Edit icon
                          InkWell(
                            onTap: () async {
                              debugPrint("✏️ Edit pressed for ID: ${address["save_address_id"]}");
                              final result = await Get.to(
                                    () => const SaveAddressScreen(),
                                arguments: {
                                  "isEdit": true,
                                  "address": address,
                                },
                              );

                              if (result == true) {
                                debugPrint("✅ Returned from edit screen → refreshing data");
                                ctrl.fetchCustomerAddresses();
                              }
                            },
                            child: Icon(Icons.edit,
                                color: Colors.blue, size: 22.sp),
                          ),
                          SizedBox(width: 8.w),

                          // Delete icon
                          // InkWell(
                          //   onTap: () {
                          //     Get.defaultDialog(
                          //       title: "Delete Address",
                          //       middleText:
                          //       "Are you sure you want to delete this address?",
                          //       textConfirm: "Yes",
                          //       textCancel: "No",
                          //       confirmTextColor: Colors.white,
                          //       onConfirm: () {
                          //         ctrl.deleteAddress(address["save_address_id"]);
                          //         Get.back();
                          //       },
                          //     );
                          //   },
                          //   child: Icon(Icons.delete,
                          //       color: Colors.red, size: 22.sp),
                          // ),
                          // 🗑️ Delete icon
                          InkWell(
                            onTap: () {
                              Get.dialog(
                                Dialog(
                                  backgroundColor: Colors.white, // 👈 White card background
                                  elevation: 6, // 👈 Subtle shadow for depth
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16.r),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.w),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.delete_forever_rounded,
                                          color: Colors.redAccent,
                                          size: 48.sp,
                                        ),
                                        SizedBox(height: 12.h),
                                        Text(
                                          "Delete Address?",
                                          style: TextStyle(
                                            fontSize: 18.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        SizedBox(height: 8.h),
                                        Text(
                                          "Are you sure you want to remove this address permanently?",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            color: Colors.grey[700],
                                            height: 1.4,
                                          ),
                                        ),
                                        SizedBox(height: 20.h),
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                          children: [
                                            // Cancel button
                                            Expanded(
                                              child: TextButton(
                                                style: TextButton.styleFrom(
                                                  backgroundColor: Colors.grey.shade100,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(10.r),
                                                  ),
                                                  padding: EdgeInsets.symmetric(vertical: 10.h),
                                                ),
                                                onPressed: () => Get.back(),
                                                child: Text(
                                                  "Cancel",
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    color: Colors.black87,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                            ),
                                            SizedBox(width: 10.w),
                                            // Confirm delete button
                                            Expanded(
                                              child: TextButton(
                                                style: TextButton.styleFrom(
                                                  backgroundColor: Colors.redAccent,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius: BorderRadius.circular(10.r),
                                                  ),
                                                  padding: EdgeInsets.symmetric(vertical: 10.h),
                                                ),
                                                onPressed: () {
                                                  Get.back();
                                                  ctrl.deleteAddress(address["save_address_id"]);
                                                },
                                                child: Text(
                                                  "Delete",
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                            child: Icon(Icons.delete, color: Colors.red, size: 22.sp),
                          ),


                        ],
                      ),

                      SizedBox(height: 6.h),
                      Text(
                        "${address["house_no"] ?? ""}, ${address["building_name"] ?? ""}",
                        style: TextStyle(fontSize: 13.sp, color: Colors.black87),
                      ),
                      Text(
                        "${address["area"] ?? ""}, ${address["district"] ?? ""}",
                        style: TextStyle(fontSize: 13.sp, color: Colors.black87),
                      ),
                      Text(
                        "${address["state"] ?? ""}, ${address["country"] ?? ""} - ${address["pin_code"] ?? ""}",
                        style: TextStyle(fontSize: 13.sp, color: Colors.black87),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        "📅 Added on: ${_formatIndianDateTime(address["created_at"])}",
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        }),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await Get.to(() => const SaveAddressScreen());
          if (result == true) {
            debugPrint("✅ Returned from add screen → refreshing data");
            ctrl.fetchCustomerAddresses();
          }
        },
        backgroundColor: const Color(0xFF007BFF),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Add New Address",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  String _formatIndianDateTime(String? dateTimeStr) {
    if (dateTimeStr == null || dateTimeStr.isEmpty) return "";
    try {
      final utcTime = DateTime.parse(dateTimeStr).toUtc();
      final indiaTime =
      utcTime.add(const Duration(hours: 5, minutes: 30)); // Convert to IST
      final formatter = DateFormat('dd MMM yyyy, hh:mm a');
      return formatter.format(indiaTime);
    } catch (e) {
      debugPrint("⚠️ Date parse error: $e");
      return dateTimeStr;
    }
  }
}
