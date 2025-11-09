import 'dart:convert';

import 'package:flutter/material.dart';
import '../../core/api_service.dart';
import 'VerificationScreen.dart';

class SignUpController with ChangeNotifier {
  // Text Controllers
  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final paraController = TextEditingController(); // ✅ added this
  final serviceAreaController = TextEditingController();
  final villageController = TextEditingController();
  final postOfficeController = TextEditingController();
  final policeStationController = TextEditingController();
  final pinCodeController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final lpgCompanyController = TextEditingController();
  final lpgNumberController = TextEditingController();
  final lpgNameController = TextEditingController();
  final descriptionController = TextEditingController();

  // Dropdown selections
  String lpgConnection = "no";
  String? selectedGasType;
  String? selectedCylinderWeight;

  Map<String, dynamic>? selectedCountry;
  Map<String, dynamic>? selectedState;
  Map<String, dynamic>? selectedDistrict;
  String? selectedServiceArea; // ✅ ADD THIS LINE

  // Agent selections
  Map<String, dynamic>? selectedLpgAgent;
  Map<String, dynamic>? selectedWaterAgent;
  Map<String, dynamic>? selectedGroceryAgent;

  List<Map<String, dynamic>> countries = [];
  List<Map<String, dynamic>> states = [];
  List<Map<String, dynamic>> districts = [];
  List<String> serviceAreas = []; // ✅ ADD THIS LINE

  // Agent lists
  List<Map<String, dynamic>> lpgAgents = [];
  List<Map<String, dynamic>> waterAgents = [];
  List<Map<String, dynamic>> groceryAgents = [];

  List<String> gasTypes = ["LPG", "CNG", "PNG"];
  List<String> cylinderWeights = ["5 Kg", "14.2 Kg", "19 Kg"];

  bool isLoading = false;
  bool isLoadingAgents = false;

  // Load Countries
  Future<void> loadCountries() async {
    try {
      countries = await ApiService.getCountries();
      notifyListeners();
    } catch (e) {
      debugPrint("❌ Failed to load countries: $e");
    }
  }


  // Load States by selected Country
  Future<void> loadStates(int countryId) async {
    try {
      states = await ApiService.getStates(countryId);
      selectedState = null;
      selectedDistrict = null;
      districts = [];
      notifyListeners();
    } catch (e) {
      debugPrint("❌ Failed to load states: $e");
    }
  }

  // Load Districts by selected State
  Future<void> loadDistricts(int stateId) async {
    try {
      districts = await ApiService.getDistricts(stateId);
      selectedDistrict = null;
      notifyListeners();
    } catch (e) {
      debugPrint("❌ Failed to load districts: $e");
    }
  }
  // Load Service Areas
  Future<void> loadServiceAreas() async {
    try {
      final response = await ApiService.getActiveServiceAreas();
      if (response["success"] == true) {
        // The data is a List<dynamic>, cast it to List<String>
        serviceAreas = List<String>.from(response["data"]);
        notifyListeners();
      } else {
        debugPrint("⚠️ Failed to load service areas: ${response["message"]}");
      }
    } catch (e) {
      debugPrint("❌ Failed to load service areas: $e");
    }
  }
  void setServiceArea(String value) {
    selectedServiceArea = value;
    serviceAreaController.text = value; // IMPORTANT: Update the controller
    loadAgentsByServiceArea(value); // ✅ ADD THIS LINE TO CALL THE API
    notifyListeners();
  }
  // Send OTP and navigate to verification screen
  Future<void> sendOtpAndNavigate(BuildContext context) async {
    final mobile = phoneController.text.trim();

    if (mobile.isEmpty || mobile.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid 10-digit mobile number"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    final response = await ApiService.sendOtp(mobile);

    isLoading = false;
    notifyListeners();

    if (response["success"] == true) {
      // Show OTP in snackbar (for testing purposes)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${response["message"]} - OTP: ${response["otp"]}"),
          backgroundColor: Colors.green,
          duration: const Duration(seconds: 5),
        ),
      );

      // Navigate to verification screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => VerificationScreen(phoneNumber: mobile),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response["message"] ?? "Failed to send OTP"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Load Agents by Pincode
  // Future<void> loadAgentsByPincode(String pincode) async {
  //   if (pincode.length != 6) return;
  //
  //   try {
  //     isLoadingAgents = true;
  //     notifyListeners();
  //
  //     final response = await ApiService.getAgentsByPincode(pincode);
  //
  //     if (response["success"] == true) {
  //       lpgAgents = response["lpg_agent"] ?? [];
  //       waterAgents = response["water_agent"] ?? [];
  //       groceryAgents = response["grocery_agent"] ?? [];
  //
  //       // Reset selections when new agents are loaded
  //       selectedLpgAgent = null;
  //       selectedWaterAgent = null;
  //       selectedGroceryAgent = null;
  //
  //       debugPrint("✅ Agents loaded - LPG: ${lpgAgents.length}, Water: ${waterAgents.length}, Grocery: ${groceryAgents.length}");
  //     } else {
  //       lpgAgents = [];
  //       waterAgents = [];
  //       groceryAgents = [];
  //       debugPrint("⚠️ ${response["message"]}");
  //     }
  //
  //     isLoadingAgents = false;
  //     notifyListeners();
  //   } catch (e) {
  //     debugPrint("❌ Failed to load agents: $e");
  //     lpgAgents = [];
  //     waterAgents = [];
  //     groceryAgents = [];
  //     isLoadingAgents = false;
  //     notifyListeners();
  //   }
  // }
// ✅ Load Agents by Service Area
  Future<void> loadAgentsByServiceArea(String serviceArea) async {
    if (serviceArea.isEmpty) return;

    try {
      isLoadingAgents = true;
      notifyListeners();

      // Call the new ApiService method
      final response = await ApiService.getAgentsByServiceArea(serviceArea);

      if (response["success"] == true) {
        lpgAgents = response["lpg_agent"] ?? [];
        waterAgents = response["water_agent"] ?? [];
        groceryAgents = response["grocery_agent"] ?? [];

        // Reset selections when new agents are loaded
        selectedLpgAgent = null;
        selectedWaterAgent = null;
        selectedGroceryAgent = null;

        debugPrint("✅ Agents loaded by Service Area - LPG: ${lpgAgents.length}, Water: ${waterAgents.length}, Grocery: ${groceryAgents.length}");
      } else {
        lpgAgents = [];
        waterAgents = [];
        groceryAgents = [];
        debugPrint("⚠️ ${response["message"]}");
      }

      isLoadingAgents = false;
      notifyListeners();
    } catch (e) {
      debugPrint("❌ Failed to load agents by service area: $e");
      lpgAgents = [];
      waterAgents = [];
      groceryAgents = [];
      isLoadingAgents = false;
      notifyListeners();
    }
  }
  // Setters
  void setCountry(Map<String, dynamic> country) {
    selectedCountry = country;
    loadStates(country["country_id"]);
    notifyListeners();
  }

  void setState(Map<String, dynamic> state) {
    selectedState = state;
    loadDistricts(state["state_subdivision_id"]);
    notifyListeners();
  }

  void setDistrict(Map<String, dynamic> district) {
    selectedDistrict = district;
    notifyListeners();
  }

  void setGasType(String? value) {
    selectedGasType = value;
    notifyListeners();
  }

  void setCylinderWeight(String? value) {
    selectedCylinderWeight = value;
    notifyListeners();
  }

  void setLpgConnection(String value) {
    lpgConnection = value;
    notifyListeners();
  }

  void setLpgAgent(Map<String, dynamic> agent) {
    selectedLpgAgent = agent;
    notifyListeners();
  }

  void setWaterAgent(Map<String, dynamic> agent) {
    selectedWaterAgent = agent;
    notifyListeners();
  }

  void setGroceryAgent(Map<String, dynamic> agent) {
    selectedGroceryAgent = agent;
    notifyListeners();
  }

  // Register Customer
  // Future<void> registerCustomer(BuildContext context) async {
  //   if (selectedCountry == null ||
  //       selectedState == null ||
  //       selectedDistrict == null ||
  //       selectedGasType == null ||
  //       selectedCylinderWeight == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please select all dropdown values"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   isLoading = true;
  //   notifyListeners();
  //
  //   final response = await ApiService.registerCustomer(
  //     fullName: fullNameController.text.trim(),
  //     mobile: phoneController.text.trim(),
  //     email: emailController.text.trim(),
  //     serviceArea: serviceAreaController.text.trim(),
  //     village: villageController.text.trim(),
  //     postOffice: postOfficeController.text.trim(),
  //     policeStation: policeStationController.text.trim(),
  //     pincode: pinCodeController.text.trim(),
  //     lpgAgentId: selectedLpgAgent?["agent_id"],
  //     waterAgentId: selectedWaterAgent?["agent_id"],
  //     groceryAgentId: selectedGroceryAgent?["agent_id"],
  //     lpgConnection: lpgConnection,
  //     lpgCompanyName: lpgCompanyController.text.trim(),
  //     lpgNumber: lpgNumberController.text.trim(),
  //     lpgName: lpgNameController.text.trim(),
  //     description: descriptionController.text.trim(),
  //     gasType: selectedGasType!,
  //     cylinderWeight: selectedCylinderWeight!,
  //     countryId: selectedCountry!["country_id"],
  //     stateId: selectedState!["state_subdivision_id"],
  //     districtId: selectedDistrict!["district_id"],
  //     password: passwordController.text.trim(),
  //     confirmPassword: confirmPasswordController.text.trim(),
  //   );
  //
  //   isLoading = false;
  //   notifyListeners();
  //
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     SnackBar(
  //       content: Text(response["message"] ?? "Something went wrong"),
  //       backgroundColor: response["success"] == true ? Colors.green : Colors.red,
  //     ),
  //   );
  //
  //   // If successful, you might want to navigate to another screen
  //   if (response["success"] == true) {
  //     // Navigator.pushReplacementNamed(context, '/login');
  //   }
  // }
// Inside SignUpController

  Future<void> _registerCustomer(BuildContext context) async {
    if (selectedCountry == null ||
        selectedState == null ||
        selectedDistrict == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select all location fields."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    final response = await ApiService.registerCustomer(
      fullName: fullNameController.text.trim(),
      mobile: phoneController.text.trim(),
      email: emailController.text.trim(),
      serviceArea: serviceAreaController.text.trim(),
      village: villageController.text.trim(),
      postOffice: postOfficeController.text.trim(),
      policeStation: policeStationController.text.trim(),
      pincode: pinCodeController.text.trim(),
      lpgAgentId: selectedLpgAgent?["agent_id"] ?? 0,
      waterAgentId: selectedWaterAgent?["agent_id"] ?? 0,
      lpgConnection: lpgConnection,
      lpgCompanyName: lpgCompanyController.text.trim(),
      lpgNumber: lpgNumberController.text.trim(),
      lpgName: "Domestic LPG Cylinder", // default per your example
      description: "Standard household LPG cylinder for cooking purposes.",
      gasType: "LPG",
      cylinderWeight: "14.2 Kg",
      stateId: selectedState!["state_subdivision_id"],
      districtId: selectedDistrict!["district_id"],
      countryId: selectedCountry!["country_id"],
      password: passwordController.text.trim(),
      confirmPassword: confirmPasswordController.text.trim(),
      referralCode: "HUJ84856",
    );

    isLoading = false;
    notifyListeners();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(response["message"] ?? "Something went wrong"),
        backgroundColor: response["success"] == true ? Colors.green : Colors.red,
      ),
    );

    if (response["success"] == true) {
      // Optionally navigate to verification or login
      // Navigator.pushReplacementNamed(context, '/login');
    }
  }
  // Future<void> registerCustomer(BuildContext context) async {
  //   if (selectedCountry == null ||
  //       selectedState == null ||
  //       selectedDistrict == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please select all location fields."),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   isLoading = true;
  //   notifyListeners();
  //
  //   final response = await ApiService.registerCustomer(
  //     fullName: fullNameController.text.trim(),
  //     mobile: phoneController.text.trim(),
  //     email: emailController.text.trim(),
  //     serviceArea: serviceAreaController.text.trim(),
  //     village: villageController.text.trim(),
  //     postOffice: postOfficeController.text.trim(),
  //     policeStation: policeStationController.text.trim(),
  //     pincode: pinCodeController.text.trim(),
  //     lpgAgentId: selectedLpgAgent?["agent_id"] ?? 0,
  //     waterAgentId: selectedWaterAgent?["agent_id"] ?? 0,
  //     lpgConnection: lpgConnection,
  //     lpgCompanyName: lpgCompanyController.text.trim(),
  //     lpgNumber: lpgNumberController.text.trim(),
  //     lpgName: "Domestic LPG Cylinder",
  //     description: "Standard household LPG cylinder for cooking purposes.",
  //     gasType: "LPG",
  //     cylinderWeight: "14.2 Kg",
  //     stateId: selectedState!["state_subdivision_id"],
  //     districtId: selectedDistrict!["district_id"],
  //     countryId: selectedCountry!["country_id"],
  //     password: passwordController.text.trim(),
  //     confirmPassword: confirmPasswordController.text.trim(),
  //     referralCode: "",
  //   );
  //
  //   isLoading = false;
  //   notifyListeners();
  //
  //   if (response["success"] == true) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(response["message"] ?? "Registration successful."),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //
  //     // ✅ Automatically call Send OTP after successful registration
  //     await _sendOtpAfterRegister(context);
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(response["message"] ?? "Registration failed"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }

  // Future<void> registerCustomer(BuildContext context) async {
  //   if (selectedCountry == null ||
  //       selectedState == null ||
  //       selectedDistrict == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please select all location fields."),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   isLoading = true;
  //   notifyListeners();
  //
  //   // 🟢 Prepare request body for logging
  //   final requestBody = {
  //     "full_name": fullNameController.text.trim(),
  //     "mobile": phoneController.text.trim(),
  //     "email": emailController.text.trim(),
  //     "service_area": serviceAreaController.text.trim(),
  //     "village": villageController.text.trim(),
  //     "post_office": postOfficeController.text.trim(),
  //     "police_station": policeStationController.text.trim(),
  //     "pincode": pinCodeController.text.trim(),
  //     "lpg_agent_id": selectedLpgAgent?["agent_id"] ?? 0,
  //     "water_agent_id": selectedWaterAgent?["agent_id"] ?? 0,
  //     "lpg_connection": lpgConnection,
  //     "lpg_company_name": lpgCompanyController.text.trim(),
  //     "lpg_number": lpgNumberController.text.trim(),
  //     "lpg_name": "Domestic LPG Cylinder",
  //     "description": "Standard household LPG cylinder for cooking purposes.",
  //     "gas_type": "LPG",
  //     "cylinder_weight": "14.2 Kg",
  //     "state_id": selectedState!["state_subdivision_id"],
  //     "district_id": selectedDistrict!["district_id"],
  //     "country_id": selectedCountry!["country_id"],
  //     "password": passwordController.text.trim(),
  //     "confirm_password": confirmPasswordController.text.trim(),
  //     "referral_code": "",
  //   };
  //
  //   // 🟢 Log the full request before sending
  //   debugPrint("==============================================");
  //   debugPrint("📤 CREATE ACCOUNT API REQUEST → registerCustomer()");
  //   debugPrint("📍 Request URL: ${ApiService.baseUrl}register_customer");
  //   debugPrint("📦 Request Body: ${requestBody.toString()}");
  //   debugPrint("==============================================");
  //
  //   // 🔵 Send request
  //   final response = await ApiService.registerCustomer(
  //     fullName: fullNameController.text.trim(),
  //     mobile: phoneController.text.trim(),
  //     email: emailController.text.trim(),
  //     serviceArea: serviceAreaController.text.trim(),
  //     village: villageController.text.trim(),
  //     postOffice: postOfficeController.text.trim(),
  //     policeStation: policeStationController.text.trim(),
  //     pincode: pinCodeController.text.trim(),
  //     lpgAgentId: selectedLpgAgent?["agent_id"] ?? 0,
  //     waterAgentId: selectedWaterAgent?["agent_id"] ?? 0,
  //     lpgConnection: lpgConnection,
  //     lpgCompanyName: lpgCompanyController.text.trim(),
  //     lpgNumber: lpgNumberController.text.trim(),
  //     lpgName: "Domestic LPG Cylinder",
  //     description: "Standard household LPG cylinder for cooking purposes.",
  //     gasType: "LPG",
  //     cylinderWeight: "14.2 Kg",
  //     stateId: selectedState!["state_subdivision_id"],
  //     districtId: selectedDistrict!["district_id"],
  //     countryId: selectedCountry!["country_id"],
  //     password: passwordController.text.trim(),
  //     confirmPassword: confirmPasswordController.text.trim(),
  //     referralCode: "",
  //   );
  //
  //   // 🟣 Log API response
  //   debugPrint("==============================================");
  //   debugPrint("📥 CREATE ACCOUNT API RESPONSE:");
  //   debugPrint(response.toString());
  //   debugPrint("==============================================");
  //
  //   isLoading = false;
  //   notifyListeners();
  //
  //   if (response["success"] == true) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(response["message"] ?? "Registration successful."),
  //         backgroundColor: Colors.green,
  //       ),
  //     );
  //
  //     // ✅ Automatically call Send OTP after successful registration
  //     await _sendOtpAfterRegister(context);
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(response["message"] ?? "Registration failed"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }
  // Future<void> registerCustomer(BuildContext context) async {
  //   if (selectedCountry == null ||
  //       selectedState == null ||
  //       selectedDistrict == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please select all location fields."),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   isLoading = true;
  //   notifyListeners();
  //
  //   final requestBody = {
  //     "full_name": fullNameController.text.trim(),
  //     "mobile": phoneController.text.trim(),
  //     "email": emailController.text.trim(),
  //     "service_area": serviceAreaController.text.trim(),
  //     "village": villageController.text.trim(),
  //     "post_office": postOfficeController.text.trim(),
  //     "police_station": policeStationController.text.trim(),
  //     "pincode": pinCodeController.text.trim(),
  //     "lpg_agent_id": selectedLpgAgent?["agent_id"] ?? 0,
  //     "water_agent_id": selectedWaterAgent?["agent_id"] ?? 0,
  //     "lpg_connection": lpgConnection,
  //     "lpg_company_name": lpgCompanyController.text.trim(),
  //     "lpg_number": lpgNumberController.text.trim(),
  //     "lpg_name": "Domestic LPG Cylinder",
  //     "description": "Standard household LPG cylinder for cooking purposes.",
  //     "gas_type": "LPG",
  //     "cylinder_weight": "14.2 Kg",
  //     "state_id": selectedState!["state_subdivision_id"],
  //     "district_id": selectedDistrict!["district_id"],
  //     "country_id": selectedCountry!["country_id"],
  //     "password": passwordController.text.trim(),
  //     "confirm_password": confirmPasswordController.text.trim(),
  //     "referral_code": "",
  //   };
  //
  //   // 🟢 Log request
  //   debugPrint("==============================================");
  //   debugPrint("📤 CREATE ACCOUNT API REQUEST → registerCustomer()");
  //   debugPrint("📍 Request URL: ${ApiService.baseUrl}register_customer");
  //   debugPrint("📦 Request Body: ${requestBody.toString()}");
  //   debugPrint("==============================================");
  //
  //   try {
  //     final response = await ApiService.registerCustomer(
  //       fullName: fullNameController.text.trim(),
  //       mobile: phoneController.text.trim(),
  //       email: emailController.text.trim(),
  //       serviceArea: serviceAreaController.text.trim(),
  //       village: villageController.text.trim(),
  //       postOffice: postOfficeController.text.trim(),
  //       policeStation: policeStationController.text.trim(),
  //       pincode: pinCodeController.text.trim(),
  //       lpgAgentId: selectedLpgAgent?["agent_id"] ?? 0,
  //       waterAgentId: selectedWaterAgent?["agent_id"] ?? 0,
  //       lpgConnection: lpgConnection,
  //       lpgCompanyName: lpgCompanyController.text.trim(),
  //       lpgNumber: lpgNumberController.text.trim(),
  //       lpgName: "Domestic LPG Cylinder",
  //       description: "Standard household LPG cylinder for cooking purposes.",
  //       gasType: "LPG",
  //       cylinderWeight: "14.2 Kg",
  //       stateId: selectedState!["state_subdivision_id"],
  //       districtId: selectedDistrict!["district_id"],
  //       countryId: selectedCountry!["country_id"],
  //       password: passwordController.text.trim(),
  //       confirmPassword: confirmPasswordController.text.trim(),
  //       referralCode: "",
  //     );
  //
  //     debugPrint("==============================================");
  //     debugPrint("📥 CREATE ACCOUNT API RESPONSE:");
  //     debugPrint(response.toString());
  //     debugPrint("==============================================");
  //
  //     isLoading = false;
  //     notifyListeners();
  //
  //     final message = response["message"] ?? "Something went wrong.";
  //
  //     if (response["success"] == true) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text(message),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //
  //       await _sendOtpAfterRegister(context);
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text(message),
  //           backgroundColor: Colors.red,
  //         ),
  //       );
  //     }
  //   } catch (error) {
  //     debugPrint("❌ Error during registration: $error");
  //     isLoading = false;
  //     notifyListeners();
  //
  //     String errorMessage = "An unexpected error occurred.";
  //
  //     try {
  //       // If error includes JSON, extract it
  //       final String errorStr = error.toString();
  //       final jsonStartIndex = errorStr.indexOf('{');
  //       if (jsonStartIndex != -1) {
  //         final jsonPart = errorStr.substring(jsonStartIndex);
  //         final Map<String, dynamic> errJson = jsonDecode(jsonPart);
  //
  //         if (errJson.containsKey('message')) {
  //           errorMessage = errJson['message'];
  //         } else if (errJson.containsKey('errors')) {
  //           final errors = errJson['errors'] as Map<String, dynamic>;
  //           // Combine all field-specific messages
  //           errorMessage = errors.values
  //               .expand((v) => List<String>.from(v))
  //               .join('\n'); // multiple lines
  //         }
  //       }
  //     } catch (e) {
  //       debugPrint("⚠️ Failed to parse error message: $e");
  //     }
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(errorMessage),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }
  // Future<void> registerCustomer(BuildContext context) async {
  //   if (selectedCountry == null ||
  //       selectedState == null ||
  //       selectedDistrict == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please select all location fields."),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   isLoading = true;
  //   notifyListeners();
  //
  //   final requestBody = {
  //     "full_name": fullNameController.text.trim(),
  //     "mobile": phoneController.text.trim(),
  //     "email": emailController.text.trim(),
  //     "service_area": serviceAreaController.text.trim(),
  //     "village": villageController.text.trim(),
  //     "post_office": postOfficeController.text.trim(),
  //     "police_station": policeStationController.text.trim(),
  //     "pincode": pinCodeController.text.trim(),
  //     "lpg_agent_id": selectedLpgAgent?["agent_id"] ?? 0,
  //     "water_agent_id": selectedWaterAgent?["agent_id"] ?? 0,
  //     "lpg_connection": lpgConnection,
  //     "lpg_company_name": lpgCompanyController.text.trim(),
  //     "lpg_number": lpgNumberController.text.trim(),
  //     "lpg_name": "Domestic LPG Cylinder",
  //     "description": "Standard household LPG cylinder for cooking purposes.",
  //     "gas_type": "LPG",
  //     "cylinder_weight": "14.2 Kg",
  //     "state_id": selectedState!["state_subdivision_id"],
  //     "district_id": selectedDistrict!["district_id"],
  //     "country_id": selectedCountry!["country_id"],
  //     "password": passwordController.text.trim(),
  //     "confirm_password": confirmPasswordController.text.trim(),
  //     "referral_code": "",
  //   };
  //
  //   debugPrint("📤 [REGISTER REQUEST]: $requestBody");
  //
  //   try {
  //     final response = await ApiService.registerCustomer(
  //       fullName: fullNameController.text.trim(),
  //       mobile: phoneController.text.trim(),
  //       email: emailController.text.trim(),
  //       serviceArea: serviceAreaController.text.trim(),
  //       village: villageController.text.trim(),
  //       postOffice: postOfficeController.text.trim(),
  //       policeStation: policeStationController.text.trim(),
  //       pincode: pinCodeController.text.trim(),
  //       lpgAgentId: selectedLpgAgent?["agent_id"] ?? 0,
  //       waterAgentId: selectedWaterAgent?["agent_id"] ?? 0,
  //       lpgConnection: lpgConnection,
  //       lpgCompanyName: lpgCompanyController.text.trim(),
  //       lpgNumber: lpgNumberController.text.trim(),
  //       lpgName: "Domestic LPG Cylinder",
  //       description: "Standard household LPG cylinder for cooking purposes.",
  //       gasType: "LPG",
  //       cylinderWeight: "14.2 Kg",
  //       stateId: selectedState!["state_subdivision_id"],
  //       districtId: selectedDistrict!["district_id"],
  //       countryId: selectedCountry!["country_id"],
  //       password: passwordController.text.trim(),
  //       confirmPassword: confirmPasswordController.text.trim(),
  //       referralCode: "",
  //     );
  //
  //     debugPrint("📥 [REGISTER RESPONSE]: $response");
  //
  //     isLoading = false;
  //     notifyListeners();
  //
  //     final message = response["message"] ?? "Something went wrong.";
  //
  //     if (response["success"] == true) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text(message),
  //           backgroundColor: Colors.green,
  //         ),
  //       );
  //
  //       // ✅ Call OTP right after registration success
  //       await _sendOtpAfterRegister(context);
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text(message),
  //           backgroundColor: Colors.red,
  //         ),
  //       );
  //     }
  //   } catch (error) {
  //     debugPrint("❌ [REGISTER ERROR]: $error");
  //     isLoading = false;
  //     notifyListeners();
  //
  //     String errorMessage = "An unexpected error occurred.";
  //
  //     try {
  //       final errorStr = error.toString();
  //       final jsonStart = errorStr.indexOf('{');
  //       if (jsonStart != -1) {
  //         final jsonPart = errorStr.substring(jsonStart);
  //         final Map<String, dynamic> errJson = jsonDecode(jsonPart);
  //
  //         if (errJson.containsKey('errors')) {
  //           final errors = errJson['errors'] as Map<String, dynamic>;
  //           errorMessage = errors.values
  //               .expand((v) => List<String>.from(v))
  //               .join('\n');
  //         } else if (errJson.containsKey('message')) {
  //           errorMessage = errJson['message'];
  //         }
  //       }
  //     } catch (e) {
  //       debugPrint("⚠️ Error parsing error message: $e");
  //     }
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(errorMessage),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }
  // Future<void> registerCustomer(BuildContext context) async {
  //   if (selectedCountry == null ||
  //       selectedState == null ||
  //       selectedDistrict == null) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please select all location fields."),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   isLoading = true;
  //   notifyListeners();
  //
  //   final requestBody = {
  //     "full_name": fullNameController.text.trim(),
  //     "mobile": phoneController.text.trim(),
  //     "email": emailController.text.trim(),
  //     "service_area": serviceAreaController.text.trim(),
  //     "village": villageController.text.trim(),
  //     "post_office": postOfficeController.text.trim(),
  //     "police_station": policeStationController.text.trim(),
  //     "pincode": pinCodeController.text.trim(),
  //     "lpg_agent_id": selectedLpgAgent?["agent_id"] ?? 0,
  //     "water_agent_id": selectedWaterAgent?["agent_id"] ?? 0,
  //     "lpg_connection": lpgConnection,
  //     "lpg_company_name": lpgCompanyController.text.trim(),
  //     "lpg_number": lpgNumberController.text.trim(),
  //     "lpg_name": "Domestic LPG Cylinder",
  //     "description": "Standard household LPG cylinder for cooking purposes.",
  //     "gas_type": "LPG",
  //     "cylinder_weight": "14.2 Kg",
  //     "state_id": selectedState!["state_subdivision_id"],
  //     "district_id": selectedDistrict!["district_id"],
  //     "country_id": selectedCountry!["country_id"],
  //     "password": passwordController.text.trim(),
  //     "confirm_password": confirmPasswordController.text.trim(),
  //     "referral_code": "",
  //   };
  //
  //   debugPrint("==============================================");
  //   debugPrint("📤 [REGISTER REQUEST]: ${jsonEncode(requestBody)}");
  //   debugPrint("==============================================");
  //
  //   try {
  //     final response = await ApiService.registerCustomer(
  //       fullName: fullNameController.text.trim(),
  //       mobile: phoneController.text.trim(),
  //       email: emailController.text.trim(),
  //       serviceArea: serviceAreaController.text.trim(),
  //       village: villageController.text.trim(),
  //       postOffice: postOfficeController.text.trim(),
  //       policeStation: policeStationController.text.trim(),
  //       pincode: pinCodeController.text.trim(),
  //       lpgAgentId: selectedLpgAgent?["agent_id"] ?? 0,
  //       waterAgentId: selectedWaterAgent?["agent_id"] ?? 0,
  //       lpgConnection: lpgConnection,
  //       lpgCompanyName: lpgCompanyController.text.trim(),
  //       lpgNumber: lpgNumberController.text.trim(),
  //       lpgName: "Domestic LPG Cylinder",
  //       description: "Standard household LPG cylinder for cooking purposes.",
  //       gasType: "LPG",
  //       cylinderWeight: "14.2 Kg",
  //       stateId: selectedState!["state_subdivision_id"],
  //       districtId: selectedDistrict!["district_id"],
  //       countryId: selectedCountry!["country_id"],
  //       password: passwordController.text.trim(),
  //       confirmPassword: confirmPasswordController.text.trim(),
  //       referralCode: "",
  //     );
  //
  //     debugPrint("📥 [REGISTER RESPONSE]: $response");
  //
  //     isLoading = false;
  //     notifyListeners();
  //
  //     final message = response["message"] ?? "Something went wrong.";
  //
  //     if (response["status"] == 1 || response["success"] == true) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(message), backgroundColor: Colors.green),
  //       );
  //
  //       final mobile = phoneController.text.trim();
  //
  //       // ✅ Navigate to OTP verification screen
  //       Future.delayed(const Duration(seconds: 1), () {
  //         Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(
  //             builder: (_) => VerificationScreen(phoneNumber: mobile),
  //           ),
  //         );
  //       });
  //     } else {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(content: Text(message), backgroundColor: Colors.red),
  //       );
  //     }
  //   } catch (error) {
  //     debugPrint("❌ Error during registration: $error");
  //     isLoading = false;
  //     notifyListeners();
  //
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("An unexpected error occurred."),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }
  Future<void> registerCustomer(BuildContext context) async {
    if (selectedCountry == null || selectedState == null || selectedDistrict == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select all location fields."),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    isLoading = true;
    notifyListeners();

    final requestBody = {
      "full_name": fullNameController.text.trim(),
      "mobile": phoneController.text.trim(),
      "email": emailController.text.trim(),
      "service_area": serviceAreaController.text.trim(),
      "village": villageController.text.trim(),
      "post_office": postOfficeController.text.trim(),
      "police_station": policeStationController.text.trim(),
      "pincode": pinCodeController.text.trim(),
      "lpg_agent_id": selectedLpgAgent?["agent_id"] ?? 0,
      "water_agent_id": selectedWaterAgent?["agent_id"] ?? 0,
      "lpg_connection": lpgConnection,
      "lpg_company_name": lpgCompanyController.text.trim(),
      "lpg_number": lpgNumberController.text.trim(),
      "lpg_name": "Domestic LPG Cylinder",
      "description": "Standard household LPG cylinder for cooking purposes.",
      "gas_type": "LPG",
      "cylinder_weight": "14.2 Kg",
      "state_id": selectedState!["state_subdivision_id"],
      "district_id": selectedDistrict!["district_id"],
      "country_id": selectedCountry!["country_id"],
      "password": passwordController.text.trim(),
      "confirm_password": confirmPasswordController.text.trim(),
      "referral_code": "",
    };

    debugPrint("📤 [REGISTER REQUEST]: ${jsonEncode(requestBody)}");

    try {
      final response = await ApiService.registerCustomer(
        fullName: fullNameController.text.trim(),
        mobile: phoneController.text.trim(),
        email: emailController.text.trim(),
        serviceArea: serviceAreaController.text.trim(),
        village: villageController.text.trim(),
        postOffice: postOfficeController.text.trim(),
        policeStation: policeStationController.text.trim(),
        pincode: pinCodeController.text.trim(),
        lpgAgentId: selectedLpgAgent?["agent_id"] ?? 0,
        waterAgentId: selectedWaterAgent?["agent_id"] ?? 0,
        lpgConnection: lpgConnection,
        lpgCompanyName: lpgCompanyController.text.trim(),
        lpgNumber: lpgNumberController.text.trim(),
        lpgName: "Domestic LPG Cylinder",
        description: "Standard household LPG cylinder for cooking purposes.",
        gasType: "LPG",
        cylinderWeight: "14.2 Kg",
        stateId: selectedState!["state_subdivision_id"],
        districtId: selectedDistrict!["district_id"],
        countryId: selectedCountry!["country_id"],
        password: passwordController.text.trim(),
        confirmPassword: confirmPasswordController.text.trim(),
        referralCode: "",
      );

      debugPrint("📥 [REGISTER RESPONSE]: $response");

      isLoading = false;
      notifyListeners();

      // ✅ Handle success
      if (response["status"] == 1 || response["success"] == true) {
        final mobile = phoneController.text.trim();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(response["message"] ?? "Registered successfully"), backgroundColor: Colors.green),
        );

        // ✅ Send OTP after successful registration
        final otpResponse = await ApiService.sendOtp(mobile);
        if (otpResponse["success"]) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("OTP sent successfully!"), backgroundColor: Colors.green),
          );

          // ✅ Navigate to Verification screen
          Future.delayed(const Duration(seconds: 1), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => VerificationScreen(phoneNumber: mobile)),
            );
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(otpResponse["message"]), backgroundColor: Colors.red),
          );
        }

      } else {
        // ⚠️ Handle validation errors cleanly
        final errors = response["errors"];
        String errorMessage = response["message"] ?? "Registration failed";

        if (errors != null) {
          final errorList = <String>[];
          errors.forEach((key, value) {
            if (value is List && value.isNotEmpty) {
              errorList.add(value.first);
            }
          });
          if (errorList.isNotEmpty) errorMessage = errorList.join(", ");
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
        );
      }

    } catch (error) {
      debugPrint("❌ Error during registration: $error");
      isLoading = false;
      notifyListeners();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("An unexpected error occurred."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _sendOtpAfterRegister(BuildContext context) async {
    final mobile = phoneController.text.trim();

    if (mobile.isEmpty || mobile.length != 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter a valid 10-digit mobile number"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    debugPrint("📤 Sending OTP to $mobile ...");
    isLoading = true;
    notifyListeners();

    final response = await ApiService.sendOtp(mobile);

    isLoading = false;
    notifyListeners();
    debugPrint("📥 [OTP RESPONSE]: $response");

    if (response["success"] == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("${response["message"]}"),
          backgroundColor: Colors.green,
        ),
      );

      // ✅ Ensure navigation after snackbar delay
      Future.delayed(const Duration(milliseconds: 300), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => VerificationScreen(phoneNumber: mobile),
          ),
        );
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response["message"] ?? "Failed to send OTP"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Future<void> _sendOtpAfterRegister(BuildContext context) async {
  //   final mobile = phoneController.text.trim();
  //
  //   if (mobile.isEmpty || mobile.length != 10) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(
  //         content: Text("Please enter a valid 10-digit mobile number"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //     return;
  //   }
  //
  //   debugPrint("📤 Sending OTP after successful registration...");
  //   debugPrint("📱 Mobile: $mobile");
  //
  //   isLoading = true;
  //   notifyListeners();
  //
  //   final response = await ApiService.sendOtp(mobile);
  //
  //   isLoading = false;
  //   notifyListeners();
  //
  //   debugPrint("📥 OTP Response: $response");
  //
  //   if (response["success"] == true) {
  //     // Show OTP for debugging (can remove later)
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text("${response["message"]} - OTP: ${response["otp"]}"),
  //         backgroundColor: Colors.green,
  //         duration: const Duration(seconds: 5),
  //       ),
  //     );
  //
  //     // ✅ Navigate to verification screen
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(
  //         builder: (_) => VerificationScreen(phoneNumber: mobile),
  //       ),
  //     );
  //   } else {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(response["message"] ?? "Failed to send OTP"),
  //         backgroundColor: Colors.red,
  //       ),
  //     );
  //   }
  // }


  @override
  void dispose() {
    fullNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    paraController.dispose();
    serviceAreaController.dispose();
    villageController.dispose();
    postOfficeController.dispose();
    policeStationController.dispose();
    pinCodeController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    lpgCompanyController.dispose();
    lpgNumberController.dispose();
    lpgNameController.dispose();
    descriptionController.dispose();
    super.dispose();
  }
}
