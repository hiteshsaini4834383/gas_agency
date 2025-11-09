// //
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import '../../core/api_service.dart';
// // import 'dart:developer' as developer;
// //
// // class NewConnectionFormController extends GetxController {
// //   // Form fields
// //   var fullName = ''.obs;
// //   var mobileNumber = ''.obs;
// //   var adhaarNumber = ''.obs;
// //   var gasType = 'HP'.obs;
// //   var para = ''.obs;
// //   var village = ''.obs;
// //   var district = ''.obs;
// //   var state = ''.obs;
// //   var landmark = ''.obs;
// //
// //   // Gas type options
// //   List<String> gasTypes = ['HP', 'BP', 'IOCL', 'Other'];
// //
// //   // Mapping from gas type string to id
// //   final Map<String, int> gasTypeMap = {
// //     'HP': 1,
// //     'BP': 2,
// //     'IOCL': 3,
// //     'Other': 4,
// //   };
// //
// //   // Selected gas connection from bottom sheet
// //   var selectedGasConnectionId = 1.obs; // Default to HP (1)
// //   var selectedGasCompany = ''.obs;
// //
// //   // Snackbar message and type
// //   var snackbarMessage = ''.obs;
// //   var isSnackbarSuccess = true.obs;
// //
// //   @override
// //   void onInit() {
// //     super.onInit();
// //     // Set initial selectedGasConnectionId based on initial gasType
// //     selectedGasConnectionId.value = gasTypeMap[gasType.value] ?? 1;
// //
// //     // Listen to changes in gasType and update selectedGasConnectionId
// //     ever(gasType, (String newGasType) {
// //       selectedGasConnectionId.value = gasTypeMap[newGasType] ?? 1;
// //     });
// //   }
// //
// //   // Form validation
// //   bool validateForm() {
// //     if (fullName.value.isEmpty) {
// //       _showErrorSnackbar('Please enter your full name');
// //       return false;
// //     }
// //     if (mobileNumber.value.isEmpty || mobileNumber.value.length != 10) {
// //       _showErrorSnackbar('Please enter a valid 10-digit mobile number');
// //       return false;
// //     }
// //     if (adhaarNumber.value.isEmpty || adhaarNumber.value.length != 12) {
// //       _showErrorSnackbar('Please enter a valid 12-digit Adhaar number');
// //       return false;
// //     }
// //     if (village.value.isEmpty) {
// //       _showErrorSnackbar('Please enter your village');
// //       return false;
// //     }
// //     if (district.value.isEmpty) {
// //       _showErrorSnackbar('Please enter your district');
// //       return false;
// //     }
// //     if (selectedGasConnectionId.value == 0) {
// //       _showErrorSnackbar('Please select a gas type from the list');
// //       return false;
// //     }
// //     return true;
// //   }
// //
// //   // Submit form
// //   void submitForm() async {
// //     if (!validateForm()) return;
// //
// //     // Prepare request data
// //     final requestData = {
// //       'gasConnectionId': selectedGasConnectionId.value,
// //       'fullName': fullName.value,
// //       'mobile': mobileNumber.value,
// //       'adhaarNumber': adhaarNumber.value,
// //       'companyName': selectedGasCompany.value.isEmpty ? gasType.value : selectedGasCompany.value,
// //       'serviceArea': landmark.value,
// //       'para': para.value,
// //       'village': village.value,
// //       'postOffice': landmark.value,
// //       'district': district.value,
// //       'referral': null,
// //     };
// //
// //     // Log request data
// //     developer.log('REQUEST DATA: $requestData', name: 'API_REQUEST');
// //
// //     try {
// //       final response = await ApiService.submitGasConnectionRequest(
// //         gasConnectionId: selectedGasConnectionId.value,
// //         fullName: fullName.value,
// //         mobile: mobileNumber.value,
// //         adhaarNumber: adhaarNumber.value,
// //         companyName: selectedGasCompany.value.isEmpty ? gasType.value : selectedGasCompany.value,
// //         serviceArea: landmark.value,
// //         para: para.value,
// //         village: village.value,
// //         postOffice: landmark.value,
// //         district: district.value,
// //         referral: null,
// //       );
// //
// //       // Log response data
// //       developer.log('RESPONSE DATA: $response', name: 'API_RESPONSE');
// //
// //       if (response['status'] == 1) {
// //         _showSuccessSnackbar(response['message'] ?? 'Request submitted successfully');
// //         Get.back(); // Go back or reset form
// //       } else {
// //         _showErrorSnackbar(response['message'] ?? 'Failed to submit request');
// //       }
// //     } catch (e) {
// //       developer.log('API ERROR: $e', name: 'API_ERROR', error: e);
// //       _showErrorSnackbar('An error occurred: ${e.toString()}');
// //     }
// //   }
// //
// //   // Helper methods for snackbars
// //   void _showSuccessSnackbar(String message) {
// //     snackbarMessage.value = message;
// //     isSnackbarSuccess.value = true;
// //   }
// //
// //   void _showErrorSnackbar(String message) {
// //     snackbarMessage.value = message;
// //     isSnackbarSuccess.value = false;
// //   }
// // }
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';
// // import '../../core/api_service.dart';
// // import 'dart:developer' as developer;
// //
// // class NewConnectionFormController extends GetxController {
// //   // Text field controllers
// //   var fullName = ''.obs;
// //   var mobileNumber = ''.obs;
// //   var adhaarNumber = ''.obs;
// //   var para = ''.obs;
// //   var village = ''.obs;
// //   var postOffice = ''.obs;
// //   var pinCode = ''.obs;
// //   var district = ''.obs;
// //   var serviceArea = ''.obs;
// //
// //   // Gas type & mapping
// //   var gasType = 'HP'.obs;
// //   final gasTypeMap = {'HP': 1, 'BP': 2, 'IOCL': 3, 'Other': 4};
// //
// //   // Selected Gas ID
// //   int get selectedGasId => gasTypeMap[gasType.value] ?? 1;
// //
// //   // Snackbar handling
// //   var snackbarMessage = ''.obs;
// //   var isSnackbarSuccess = true.obs;
// //
// //   // Validation check
// //   bool validateForm() {
// //     if (fullName.value.isEmpty) return _showError('Please enter your full name');
// //     if (mobileNumber.value.isEmpty || mobileNumber.value.length != 10) {
// //       return _showError('Please enter a valid 10-digit mobile number');
// //     }
// //     if (adhaarNumber.value.isEmpty || adhaarNumber.value.length != 12) {
// //       return _showError('Please enter a valid 12-digit Aadhaar number');
// //     }
// //     if (village.value.isEmpty) return _showError('Please enter your village');
// //     if (postOffice.value.isEmpty) return _showError('Please enter your post office');
// //     if (pinCode.value.isEmpty || pinCode.value.length != 6) {
// //       return _showError('Please enter a valid 6-digit pin code');
// //     }
// //     if (district.value.isEmpty) return _showError('Please enter your district');
// //     return true;
// //   }
// //
// //   bool _showError(String msg) {
// //     snackbarMessage.value = msg;
// //     isSnackbarSuccess.value = false;
// //     return false;
// //   }
// //
// //   Future<void> submitForm() async {
// //     if (!validateForm()) return;
// //
// //     final requestBody = {
// //       "gas_connection_id": selectedGasId,
// //       "full_name": fullName.value,
// //       "mobile": mobileNumber.value,
// //       "aadhar_number": adhaarNumber.value,
// //       "company_name": gasType.value,
// //       "service_area": serviceArea.value,
// //       "para": para.value,
// //       "village": village.value,
// //       "post_office": postOffice.value,
// //       "district": district.value,
// //       "pincode": int.tryParse(pinCode.value) ?? 0,
// //       "referral": null
// //     };
// //
// //     developer.log('REQUEST BODY: $requestBody', name: 'API_REQUEST');
// //
// //     try {
// //       final response = await ApiService.submitGasConnectionRequest(
// //         requestBody: requestBody,
// //       );
// //
// //       developer.log('RESPONSE: $response', name: 'API_RESPONSE');
// //
// //       if (response['status'] == 1) {
// //         _showSuccess(response['message'] ?? 'Request submitted successfully');
// //         Get.back();
// //       } else {
// //         _showError(response['message'] ?? 'Failed to submit request');
// //       }
// //     } catch (e) {
// //       _showError('Error submitting request: $e');
// //     }
// //   }
// //
// //   void _showSuccess(String msg) {
// //     snackbarMessage.value = msg;
// //     isSnackbarSuccess.value = true;
// //   }
// // }
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../core/api_service.dart';
// import 'dart:developer' as developer;
//
// class NewConnectionFormController extends GetxController {
//   // Text fields
//   var fullName = ''.obs;
//   var mobileNumber = ''.obs;
//   var adhaarNumber = ''.obs;
//   var para = ''.obs;
//   var village = ''.obs;
//   var postOffice = ''.obs;
//   var pinCode = ''.obs;
//   var district = ''.obs;
//   var landmark = ''.obs; // ✅ Added (used for service area)
//   var serviceArea = ''.obs;
//
//   // Dropdown options
//   final gasTypes = ['HP', 'BP', 'IOCL', 'Other'];
//   var gasType = 'HP'.obs;
//
//   // Map gas type to ID
//   final gasTypeMap = {'HP': 1, 'BP': 2, 'IOCL': 3, 'Other': 4};
//   int get selectedGasId => gasTypeMap[gasType.value] ?? 1;
//
//   // Snackbar
//   var snackbarMessage = ''.obs;
//   var isSnackbarSuccess = true.obs;
//
//   // Error fields for each input ✅
//   var fullNameError = ''.obs;
//   var mobileNumberError = ''.obs;
//   var adhaarNumberError = ''.obs;
//   var paraError = ''.obs;
//   var villageError = ''.obs;
//   var postOfficeError = ''.obs;
//   var pinCodeError = ''.obs;
//   var districtError = ''.obs;
//
//   // 🔹 Validation Logic
//   bool validateForm() {
//     bool isValid = true;
//
//     fullNameError.value =
//     fullName.value.isEmpty ? 'Full name is required' : '';
//     mobileNumberError.value =
//     mobileNumber.value.length != 10 ? 'Enter valid 10-digit mobile number' : '';
//     adhaarNumberError.value =
//     adhaarNumber.value.isNotEmpty && adhaarNumber.value.length != 12
//         ? 'Aadhaar must be 12 digits'
//         : '';
//     paraError.value = para.value.isEmpty ? 'Enter para' : '';
//     villageError.value = village.value.isEmpty ? 'Enter village' : '';
//     postOfficeError.value = postOffice.value.isEmpty ? 'Enter post office' : '';
//     pinCodeError.value =
//     pinCode.value.length != 6 ? 'Enter valid 6-digit pin code' : '';
//     districtError.value = district.value.isEmpty ? 'Enter district' : '';
//
//     // If any error field is not empty, validation fails
//     if ([
//       fullNameError.value,
//       mobileNumberError.value,
//       adhaarNumberError.value,
//       paraError.value,
//       villageError.value,
//       postOfficeError.value,
//       pinCodeError.value,
//       districtError.value,
//     ].any((e) => e.isNotEmpty)) {
//       isValid = false;
//     }
//
//     if (!isValid) {
//       snackbarMessage.value = "Please correct highlighted fields";
//       isSnackbarSuccess.value = false;
//     }
//
//     return isValid;
//   }
//
//   // 🔹 Submit Form
//   Future<void> submitForm() async {
//     if (!validateForm()) return;
//
//     final requestBody = {
//       "gas_connection_id": selectedGasId,
//       "full_name": fullName.value,
//       "mobile": mobileNumber.value,
//       "aadhar_number": adhaarNumber.value,
//       "company_name": gasType.value,
//       "service_area": landmark.value,
//       "para": para.value,
//       "village": village.value,
//       "post_office": postOffice.value,
//       "district": district.value,
//       "pincode": int.tryParse(pinCode.value) ?? 0,
//       "referral": null
//     };
//
//     developer.log('REQUEST BODY: $requestBody', name: 'API_REQUEST');
//
//     try {
//       final response = await ApiService.submitGasConnectionRequest(
//         requestBody: requestBody,
//       );
//
//       developer.log('RESPONSE: $response', name: 'API_RESPONSE');
//
//       if (response['status'] == 1) {
//         _showSuccess(response['message'] ?? 'Request submitted successfully');
//         Get.back();
//       } else {
//         _showError(response['message'] ?? 'Failed to submit request');
//       }
//     } catch (e) {
//       _showError('Error submitting request: $e');
//     }
//   }
//
//   void _showSuccess(String msg) {
//     snackbarMessage.value = msg;
//     isSnackbarSuccess.value = true;
//   }
//
//   void _showError(String msg) {
//     snackbarMessage.value = msg;
//     isSnackbarSuccess.value = false;
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/api_service.dart';
import 'dart:developer' as developer;

class NewConnectionFormController extends GetxController {
  // Text fields
  var fullName = ''.obs;
  var mobileNumber = ''.obs;
  var adhaarNumber = ''.obs;
  var para = ''.obs;
  var village = ''.obs;
  var postOffice = ''.obs;
  var pinCode = ''.obs;
  var district = ''.obs;
  var landmark = ''.obs;
  var serviceArea = ''.obs;

  // Dropdown
  final gasTypes = ['HP', 'BP', 'IOCL', 'Other'];
  var gasType = 'HP'.obs;
  final gasTypeMap = {'HP': 1, 'BP': 2, 'IOCL': 3, 'Other': 4};
  int get selectedGasId => gasTypeMap[gasType.value] ?? 1;

  // Snackbar
  var snackbarMessage = ''.obs;
  var isSnackbarSuccess = true.obs;

  // Error fields
  var fullNameError = ''.obs;
  var mobileNumberError = ''.obs;
  var adhaarNumberError = ''.obs;
  var paraError = ''.obs;
  var villageError = ''.obs;
  var postOfficeError = ''.obs;
  var pinCodeError = ''.obs;
  var districtError = ''.obs;

  // 🔹 Real-time Validation
  void validateField(String fieldName) {
    switch (fieldName) {
      case 'fullName':
        fullNameError.value =
        fullName.value.isEmpty ? 'Full name is required' : '';
        break;
      case 'mobileNumber':
        mobileNumberError.value =
        mobileNumber.value.length != 10 ? 'Enter valid 10-digit mobile number' : '';
        break;
      case 'adhaarNumber':
        adhaarNumberError.value =
        adhaarNumber.value.isNotEmpty && adhaarNumber.value.length != 12
            ? 'Aadhaar must be 12 digits'
            : '';
        break;
      case 'para':
        paraError.value = para.value.isEmpty ? 'Enter para' : '';
        break;
      case 'village':
        villageError.value = village.value.isEmpty ? 'Enter village' : '';
        break;
      case 'postOffice':
        postOfficeError.value = postOffice.value.isEmpty ? 'Enter post office' : '';
        break;
      case 'pinCode':
        pinCodeError.value =
        pinCode.value.length != 6 ? 'Enter valid 6-digit pin code' : '';
        break;
      case 'district':
        districtError.value = district.value.isEmpty ? 'Enter district' : '';
        break;
    }
  }

  bool validateForm() {
    validateField('fullName');
    validateField('mobileNumber');
    validateField('adhaarNumber');
    validateField('para');
    validateField('village');
    validateField('postOffice');
    validateField('pinCode');
    validateField('district');

    return [
      fullNameError.value,
      mobileNumberError.value,
      adhaarNumberError.value,
      paraError.value,
      villageError.value,
      postOfficeError.value,
      pinCodeError.value,
      districtError.value,
    ].every((e) => e.isEmpty);
  }

  // 🔹 Submit Form
  Future<void> submitForm() async {
    if (!validateForm()) {
      snackbarMessage.value = "Please correct highlighted fields";
      isSnackbarSuccess.value = false;
      return;
    }

    final requestBody = {
      "gas_connection_id": selectedGasId,
      "full_name": fullName.value,
      "mobile": mobileNumber.value,
      "aadhar_number": adhaarNumber.value,
      "company_name": gasType.value,
      "service_area": landmark.value,
      "para": para.value,
      "village": village.value,
      "post_office": postOffice.value,
      "district": district.value,
      "pincode": int.tryParse(pinCode.value) ?? 0,
      "referral": null
    };

    developer.log('REQUEST BODY: $requestBody', name: 'API_REQUEST');

    try {
      final response = await ApiService.submitGasConnectionRequest(
        requestBody: requestBody,
      );

      developer.log('RESPONSE: $response', name: 'API_RESPONSE');

      if (response['status'] == 1) {
        _showSuccess(response['message'] ?? 'Request submitted successfully');
        Get.back();
      } else {
        _showError(response['message'] ?? 'Failed to submit request');
      }
    } catch (e) {
      _showError('Error submitting request: $e');
    }
  }

  void _showSuccess(String msg) {
    snackbarMessage.value = msg;
    isSnackbarSuccess.value = true;
  }

  void _showError(String msg) {
    snackbarMessage.value = msg;
    isSnackbarSuccess.value = false;
  }
}

