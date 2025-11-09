// // //
// // // import 'package:flutter/material.dart';
// // // import 'package:get/get.dart';
// // // import '../../core/api_service.dart';
// // //
// // // class SaveAddressController extends GetxController {
// // //   // Text controllers
// // //   final houseNoController = TextEditingController();
// // //   final buildingNameController = TextEditingController();
// // //   final areaController = TextEditingController();
// // //   final districtController = TextEditingController();
// // //   final stateController = TextEditingController();
// // //   final countryController = TextEditingController();
// // //   final pinCodeController = TextEditingController();
// // //   final addressTypeController = TextEditingController();
// // //
// // //   var isLoading = false.obs;
// // //
// // //   // Save Address
// // //   Future<void> saveAddress() async {
// // //     if (houseNoController.text.isEmpty ||
// // //         areaController.text.isEmpty ||
// // //         districtController.text.isEmpty ||
// // //         stateController.text.isEmpty ||
// // //         countryController.text.isEmpty ||
// // //         pinCodeController.text.isEmpty) {
// // //       Get.snackbar(
// // //         "Missing Fields",
// // //         "Please fill all required fields (*)",
// // //         backgroundColor: Colors.red,
// // //         colorText: Colors.white,
// // //         snackPosition: SnackPosition.BOTTOM,
// // //       );
// // //       return;
// // //     }
// // //
// // //     try {
// // //       isLoading.value = true;
// // //
// // //       final result = await ApiService.saveCustomerAddress(
// // //         houseNo: houseNoController.text,
// // //         buildingName: buildingNameController.text,
// // //         area: areaController.text,
// // //         district: districtController.text,
// // //         state: stateController.text,
// // //         country: countryController.text,
// // //         pinCode: pinCodeController.text,
// // //         addressType:
// // //         addressTypeController.text.isEmpty ? "Home" : addressTypeController.text,
// // //       );
// // //
// // //       if (result["success"]) {
// // //         // ✅ Success Dialog
// // //         Get.dialog(
// // //           Dialog(
// // //             shape:
// // //             RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
// // //             backgroundColor: Colors.white,
// // //             child: Padding(
// // //               padding: const EdgeInsets.all(20),
// // //               child: Column(
// // //                 mainAxisSize: MainAxisSize.min,
// // //                 children: [
// // //                   const Icon(Icons.check_circle, color: Colors.green, size: 60),
// // //                   const SizedBox(height: 10),
// // //                   const Text(
// // //                     "Address Saved!",
// // //                     style: TextStyle(
// // //                       fontSize: 18,
// // //                       fontWeight: FontWeight.w700,
// // //                     ),
// // //                   ),
// // //                   const SizedBox(height: 8),
// // //                   Text(
// // //                     result["message"] ?? "Your address has been added successfully.",
// // //                     textAlign: TextAlign.center,
// // //                     style: const TextStyle(fontSize: 14, color: Colors.black54),
// // //                   ),
// // //                   const SizedBox(height: 20),
// // //                   ElevatedButton(
// // //                     onPressed: () {
// // //                       Get.back(); // Close dialog
// // //                       Get.back(result: true); // Return to address list
// // //                     },
// // //                     style: ElevatedButton.styleFrom(
// // //                       backgroundColor: const Color(0xFF007BFF),
// // //                       shape: RoundedRectangleBorder(
// // //                         borderRadius: BorderRadius.circular(10),
// // //                       ),
// // //                     ),
// // //                     child: const Text("OK", style: TextStyle(color: Colors.white)),
// // //                   ),
// // //                 ],
// // //               ),
// // //             ),
// // //           ),
// // //         );
// // //       } else {
// // //         Get.snackbar(
// // //           "Error",
// // //           result["message"] ?? "Something went wrong",
// // //           backgroundColor: Colors.red,
// // //           colorText: Colors.white,
// // //         );
// // //       }
// // //     } catch (e) {
// // //       Get.snackbar(
// // //         "Error",
// // //         "Something went wrong: $e",
// // //         backgroundColor: Colors.red,
// // //         colorText: Colors.white,
// // //       );
// // //     } finally {
// // //       isLoading.value = false;
// // //     }
// // //   }
// // //
// // //   @override
// // //   void onClose() {
// // //     houseNoController.dispose();
// // //     buildingNameController.dispose();
// // //     areaController.dispose();
// // //     districtController.dispose();
// // //     stateController.dispose();
// // //     countryController.dispose();
// // //     pinCodeController.dispose();
// // //     addressTypeController.dispose();
// // //     super.onClose();
// // //   }
// // // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import '../../core/api_service.dart';
// //
// // class SaveAddressController extends GetxController {
// //   // Text controllers
// //   final houseNoController = TextEditingController();
// //   final buildingNameController = TextEditingController();
// //   final areaController = TextEditingController();
// //   final districtController = TextEditingController();
// //   final stateController = TextEditingController();
// //   final countryController = TextEditingController();
// //   final pinCodeController = TextEditingController();
// //   final addressTypeController = TextEditingController();
// //
// //   var isLoading = false.obs;
// //   var isEdit = false.obs;
// //   int? saveAddressId;
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     final args = Get.arguments;
// //     if (args != null && args["isEdit"] == true && args["address"] != null) {
// //       isEdit.value = true;
// //       final address = args["address"];
// //       saveAddressId = int.tryParse(address["id"].toString());
// //       houseNoController.text = address["house_no"] ?? "";
// //       buildingNameController.text = address["building_name"] ?? "";
// //       areaController.text = address["area"] ?? "";
// //       districtController.text = address["district"] ?? "";
// //       stateController.text = address["state"] ?? "";
// //       countryController.text = address["country"] ?? "";
// //       pinCodeController.text = address["pin_code"] ?? "";
// //       addressTypeController.text = address["address_type"] ?? "";
// //     }
// //   }
// //
// //   Future<void> saveOrUpdateAddress() async {
// //     if (houseNoController.text.isEmpty ||
// //         areaController.text.isEmpty ||
// //         districtController.text.isEmpty ||
// //         stateController.text.isEmpty ||
// //         countryController.text.isEmpty ||
// //         pinCodeController.text.isEmpty) {
// //       Get.snackbar(
// //         "Missing Fields",
// //         "Please fill all required fields (*)",
// //         backgroundColor: Colors.red,
// //         colorText: Colors.white,
// //         snackPosition: SnackPosition.BOTTOM,
// //       );
// //       return;
// //     }
// //
// //     try {
// //       isLoading.value = true;
// //
// //       Map<String, dynamic> result;
// //
// //       if (isEdit.value && saveAddressId != null) {
// //         // 🆕 Update existing address
// //         result = await ApiService.updateCustomerAddress(
// //           saveAddressId: saveAddressId!,
// //           houseNo: houseNoController.text,
// //           buildingName: buildingNameController.text,
// //           area: areaController.text,
// //           district: districtController.text,
// //           state: stateController.text,
// //           country: countryController.text,
// //           pinCode: pinCodeController.text,
// //           addressType: addressTypeController.text.isEmpty
// //               ? "Home"
// //               : addressTypeController.text,
// //         );
// //       } else {
// //         // ➕ Save new address
// //         result = await ApiService.saveCustomerAddress(
// //           houseNo: houseNoController.text,
// //           buildingName: buildingNameController.text,
// //           area: areaController.text,
// //           district: districtController.text,
// //           state: stateController.text,
// //           country: countryController.text,
// //           pinCode: pinCodeController.text,
// //           addressType: addressTypeController.text.isEmpty
// //               ? "Home"
// //               : addressTypeController.text,
// //         );
// //       }
// //
// //       if (result["success"]) {
// //         Get.dialog(
// //           Dialog(
// //             shape:
// //             RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
// //             backgroundColor: Colors.white,
// //             child: Padding(
// //               padding: const EdgeInsets.all(20),
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   Icon(Icons.check_circle,
// //                       color: Colors.green.shade600, size: 60),
// //                   const SizedBox(height: 10),
// //                   Text(
// //                     isEdit.value ? "Address Updated!" : "Address Saved!",
// //                     style: const TextStyle(
// //                         fontSize: 18, fontWeight: FontWeight.w700),
// //                   ),
// //                   const SizedBox(height: 8),
// //                   Text(
// //                     result["message"] ?? "Operation completed successfully.",
// //                     textAlign: TextAlign.center,
// //                     style:
// //                     const TextStyle(fontSize: 14, color: Colors.black54),
// //                   ),
// //                   const SizedBox(height: 20),
// //                   ElevatedButton(
// //                     onPressed: () {
// //                       Get.back(); // close dialog
// //                       Get.back(result: true); // return to list
// //                     },
// //                     style: ElevatedButton.styleFrom(
// //                       backgroundColor: const Color(0xFF007BFF),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(10),
// //                       ),
// //                     ),
// //                     child: const Text("OK",
// //                         style: TextStyle(color: Colors.white)),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         );
// //       } else {
// //         Get.snackbar(
// //           "Error",
// //           result["message"] ?? "Something went wrong",
// //           backgroundColor: Colors.red,
// //           colorText: Colors.white,
// //         );
// //       }
// //     } catch (e) {
// //       Get.snackbar(
// //         "Error",
// //         "Something went wrong: $e",
// //         backgroundColor: Colors.red,
// //         colorText: Colors.white,
// //       );
// //     } finally {
// //       isLoading.value = false;
// //     }
// //   }
// //
// //   @override
// //   void onClose() {
// //     houseNoController.dispose();
// //     buildingNameController.dispose();
// //     areaController.dispose();
// //     districtController.dispose();
// //     stateController.dispose();
// //     countryController.dispose();
// //     pinCodeController.dispose();
// //     addressTypeController.dispose();
// //     super.onClose();
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../core/api_service.dart';
//
// class SaveAddressController extends GetxController {
//   // Text controllers
//   final houseNoController = TextEditingController();
//   final buildingNameController = TextEditingController();
//   final areaController = TextEditingController();
//   final districtController = TextEditingController();
//   final stateController = TextEditingController();
//   final countryController = TextEditingController();
//   final pinCodeController = TextEditingController();
//   final addressTypeController = TextEditingController();
//
//   var isLoading = false.obs;
//   var isEdit = false.obs;
//   int? saveAddressId;
//
//   @override
//   void onInit() {
//     super.onInit();
//     final args = Get.arguments;
//     if (args != null) {
//       isEdit.value = args["isEdit"] ?? false;
//
//       if (isEdit.value && args["address"] != null) {
//         final address = args["address"];
//         saveAddressId = int.tryParse(address["id"].toString());
//         houseNoController.text = address["house_no"] ?? "";
//         buildingNameController.text = address["building_name"] ?? "";
//         areaController.text = address["area"] ?? "";
//         districtController.text = address["district"] ?? "";
//         stateController.text = address["state"] ?? "";
//         countryController.text = address["country"] ?? "";
//         pinCodeController.text = address["pin_code"] ?? "";
//         addressTypeController.text = address["address_type"] ?? "";
//       }
//     }
//   }
//
//   Future<void> saveOrUpdateAddress() async {
//     if (houseNoController.text.isEmpty ||
//         areaController.text.isEmpty ||
//         districtController.text.isEmpty ||
//         stateController.text.isEmpty ||
//         countryController.text.isEmpty ||
//         pinCodeController.text.isEmpty) {
//       Get.snackbar(
//         "Missing Fields",
//         "Please fill all required fields (*)",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//         snackPosition: SnackPosition.BOTTOM,
//       );
//       return;
//     }
//
//     try {
//       isLoading.value = true;
//
//       Map<String, dynamic> result;
//
//       if (isEdit.value && saveAddressId != null) {
//         // ✅ Update existing address
//         result = await ApiService.updateCustomerAddress(
//           saveAddressId: saveAddressId!,
//           houseNo: houseNoController.text,
//           buildingName: buildingNameController.text,
//           area: areaController.text,
//           district: districtController.text,
//           state: stateController.text,
//           country: countryController.text,
//           pinCode: pinCodeController.text,
//           addressType: addressTypeController.text.isEmpty
//               ? "Home"
//               : addressTypeController.text,
//         );
//       } else {
//         // ➕ Save new address
//         result = await ApiService.saveCustomerAddress(
//           houseNo: houseNoController.text,
//           buildingName: buildingNameController.text,
//           area: areaController.text,
//           district: districtController.text,
//           state: stateController.text,
//           country: countryController.text,
//           pinCode: pinCodeController.text,
//           addressType: addressTypeController.text.isEmpty
//               ? "Home"
//               : addressTypeController.text,
//         );
//       }
//
//       if (result["success"]) {
//         Get.dialog(
//           Dialog(
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(14)),
//             backgroundColor: Colors.white,
//             child: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(Icons.check_circle,
//                       color: Colors.green.shade600, size: 60),
//                   const SizedBox(height: 10),
//                   Text(
//                     isEdit.value ? "Address Updated!" : "Address Saved!",
//                     style: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.w700),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     result["message"] ?? "Operation completed successfully.",
//                     textAlign: TextAlign.center,
//                     style:
//                     const TextStyle(fontSize: 14, color: Colors.black54),
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: () {
//                       Get.back(); // close dialog
//                       Get.back(result: true); // return to list
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF007BFF),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                     child: const Text("OK",
//                         style: TextStyle(color: Colors.white)),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         );
//       } else {
//         Get.snackbar(
//           "Error",
//           result["message"] ?? "Something went wrong",
//           backgroundColor: Colors.red,
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         "Error",
//         "Something went wrong: $e",
//         backgroundColor: Colors.red,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
//
//   @override
//   void onClose() {
//     houseNoController.dispose();
//     buildingNameController.dispose();
//     areaController.dispose();
//     districtController.dispose();
//     stateController.dispose();
//     countryController.dispose();
//     pinCodeController.dispose();
//     addressTypeController.dispose();
//     super.onClose();
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';

class SaveAddressController extends GetxController {
  final houseNoController = TextEditingController();
  final buildingNameController = TextEditingController();
  final areaController = TextEditingController();
  final districtController = TextEditingController();
  final stateController = TextEditingController();
  final countryController = TextEditingController();
  final pinCodeController = TextEditingController();
  final addressTypeController = TextEditingController();

  var isLoading = false.obs;
  var isEdit = false.obs;
  int? saveAddressId;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null) {
      isEdit.value = args["isEdit"] ?? false;

      if (isEdit.value && args["address"] != null) {
        final address = args["address"];
        saveAddressId = int.tryParse(address["save_address_id"].toString());
        houseNoController.text = address["house_no"] ?? "";
        buildingNameController.text = address["building_name"] ?? "";
        areaController.text = address["area"] ?? "";
        districtController.text = address["district"] ?? "";
        stateController.text = address["state"] ?? "";
        countryController.text = address["country"] ?? "";
        pinCodeController.text = address["pin_code"] ?? "";
        addressTypeController.text = address["address_type"] ?? "";
      }
    }
  }

  Future<void> saveOrUpdateAddress() async {
    if (houseNoController.text.isEmpty ||
        areaController.text.isEmpty ||
        districtController.text.isEmpty ||
        stateController.text.isEmpty ||
        countryController.text.isEmpty ||
        pinCodeController.text.isEmpty) {
      Get.snackbar(
        "Missing Fields",
        "Please fill all required fields (*)",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isLoading.value = true;
      Map<String, dynamic> result;

      if (isEdit.value && saveAddressId != null) {
        // ✅ Call Update API
        result = await ApiService.updateCustomerAddress(
          saveAddressId: saveAddressId!,
          houseNo: houseNoController.text,
          buildingName: buildingNameController.text,
          area: areaController.text,
          district: districtController.text,
          state: stateController.text,
          country: countryController.text,
          pinCode: pinCodeController.text,
          addressType: addressTypeController.text.isEmpty
              ? "Home"
              : addressTypeController.text,
        );
      } else {
        // ➕ Call Save API
        result = await ApiService.saveCustomerAddress(
          houseNo: houseNoController.text,
          buildingName: buildingNameController.text,
          area: areaController.text,
          district: districtController.text,
          state: stateController.text,
          country: countryController.text,
          pinCode: pinCodeController.text,
          addressType: addressTypeController.text.isEmpty
              ? "Home"
              : addressTypeController.text,
        );
      }

      if (result["success"] == true || result["status"] == 1) {
        Get.dialog(
          Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle,
                      color: Colors.green.shade600, size: 60),
                  const SizedBox(height: 10),
                  Text(
                    isEdit.value ? "Address Updated!" : "Address Saved!",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    result["message"] ?? "Operation completed successfully.",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Get.back();
                      Get.back(result: true);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF007BFF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text("OK",
                        style: TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            ),
          ),
        );
      } else {
        Get.snackbar(
          "Error",
          result["message"] ?? "Something went wrong",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Something went wrong: $e",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
