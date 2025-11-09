
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:get/get.dart';
import 'signup_controller.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final RxMap<String, String?> _errorMessages = <String, String?>{}.obs;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final ctrl = SignUpController();
        ctrl.loadCountries();
        ctrl.loadServiceAreas(); // ✅ ADD THIS LINE
        return ctrl;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Container(
          color: Colors.white,
          child: Consumer<SignUpController>(
            builder: (context, controller, _) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Create Your Account",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      "Sign up in a few steps to start ordering LPG, water, and more.",
                      style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
                    ),
                    SizedBox(height: 20.h),

                    // Text Fields with Live Validation
                    _buildValidatedField("Full Name *", controller.fullNameController, "name"),
                    _buildValidatedField("Mobile Number *", controller.phoneController, "mobile",
                        keyboardType: TextInputType.phone),
                    _buildValidatedField("Email Address", controller.emailController, "email",
                        keyboardType: TextInputType.emailAddress),
                    _buildValidatedField("Para *", controller.paraController, "para"),
                    _buildValidatedField("Village *", controller.villageController, "village"),
                    _buildValidatedField("Post Office *", controller.postOfficeController, "post"),
                    _buildValidatedField("Police Station *", controller.policeStationController, "police"),

                    // Pincode field with listener
                    _buildValidatedField(
                      "Pincode *",
                      controller.pinCodeController,
                      "pincode",
                      keyboardType: TextInputType.number,
                      // onChanged: (value) {
                      //   if (value.length == 6) {
                      //     controller.loadAgentsByPincode(value);
                      //   }
                      // },
                    ),
                    // _buildValidatedField("Service Area", controller.policeStationController, "service"),
                    // _buildValidatedField("Service Area", controller.serviceAreaController, "service"),
                    // ✅ REPLACED TEXTFIELD WITH SEARCHABLE DROPDOWN
                    _buildSearchableDropdown(
                      context,
                      "Service Area *",
                      controller.selectedServiceArea,
                      controller.serviceAreas,
                          (val) {
                        controller.setServiceArea(val);
                        // Manually trigger validation for the dropdown
                        _validateField("service", val, null);
                      },
                    ),
                    // Agent Dropdowns
                    if (controller.lpgAgents.isNotEmpty)
                      _buildSearchableObjectDropdown(
                        context,
                        "LPG Agent",
                        controller.selectedLpgAgent,
                        controller.lpgAgents,
                            (val) => controller.setLpgAgent(val),
                        displayField: "full_name",
                      ),

                    if (controller.waterAgents.isNotEmpty)
                      _buildSearchableObjectDropdown(
                        context,
                        "Water Agent",
                        controller.selectedWaterAgent,
                        controller.waterAgents,
                            (val) => controller.setWaterAgent(val),
                        displayField: "full_name",
                      ),

                    if (controller.groceryAgents.isNotEmpty)
                      _buildSearchableObjectDropdown(
                        context,
                        "Grocery Agent",
                        controller.selectedGroceryAgent,
                        controller.groceryAgents,
                            (val) => controller.setGroceryAgent(val),
                        displayField: "full_name",
                      ),

                    SizedBox(height: 10.h),

                    // Searchable Dropdowns
                    _buildSearchableObjectDropdown(
                      context,
                      "Country",
                      controller.selectedCountry,
                      controller.countries,
                          (val) => controller.setCountry(val),
                      displayField: "country_name",
                    ),
                    _buildSearchableObjectDropdown(
                      context,
                      "State",
                      controller.selectedState,
                      controller.states,
                          (val) => controller.setState(val),
                      displayField: "state_subdivision_name",
                    ),
                    _buildSearchableObjectDropdown(
                      context,
                      "District",
                      controller.selectedDistrict,
                      controller.districts,
                          (val) => controller.setDistrict(val),
                      displayField: "district_name",
                    ),

                    SizedBox(height: 10.h),

                    _buildSearchableDropdown(
                      context,
                      "LPG Connection",
                      controller.lpgConnection,
                      ["no", "yes"],
                          (val) => controller.setLpgConnection(val),
                    ),

                    SizedBox(height: 15.h),



                    if (controller.lpgConnection == "yes") ...[
                      // _buildTextField("LPG Company Name", controller.lpgCompanyController),
                      _buildSearchableDropdown(
                        context,
                        "LPG Company Name",
                        controller.lpgCompanyController.text.isEmpty
                            ? null
                            : controller.lpgCompanyController.text,
                        ["Indane", "Bharat Gas", "HP Gas", "Super Gas", "Reliance Gas"],
                            (val) {
                          controller.lpgCompanyController.text = val;
                        },
                      ),
                      _buildTextField("LPG Register Mobile Number", controller.lpgNumberController),
                    ],

                    _buildValidatedField("Password *", controller.passwordController, "password",
                        isPassword: true),
                    _buildValidatedField("Confirm Password *",
                        controller.confirmPasswordController, "confirm",
                        isPassword: true),

                    SizedBox(height: 25.h),

                    SizedBox(
                      width: double.infinity,
                      height: 50.h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF6B3D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30.r),
                          ),
                        ),
                        onPressed: controller.isLoading
                            ? null
                            : () {
                          if (_validateForm(context, controller)) {
                            // controller.sendOtpAndNavigate(context);
                            controller.registerCustomer(context);

                          }
                        },
                        child: controller.isLoading
                            ? const CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2.5)
                            : Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ✅ TextField with live validation
  Widget _buildValidatedField(
      String label, TextEditingController controller, String fieldKey,
      {bool isPassword = false,
        TextInputType keyboardType = TextInputType.text,
        Function(String)? onChanged}) {
    return Obx(() {
      final error = _errorMessages[fieldKey];
      return Padding(
        padding: EdgeInsets.only(bottom: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller,
              obscureText: isPassword,
              keyboardType: keyboardType,
              onChanged: (value) {
                _validateField(fieldKey, value, controller);
                if (onChanged != null) onChanged(value);
              },
              style: TextStyle(fontSize: 13.sp),
              decoration: InputDecoration(
                labelText: label,
                labelStyle: TextStyle(color: Colors.grey[700], fontSize: 13.sp),
                contentPadding:
                EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                filled: true,
                fillColor: Colors.white,
                errorText: error,
              ),
            ),
          ],
        ),
      );
    });
  }

  // Regular TextField (for non-validated fields)
  Widget _buildTextField(
      String label,
      TextEditingController controller,
      {bool isPassword = false,
        TextInputType keyboardType = TextInputType.text,
        Function(String)? onChanged}
      ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        onChanged: onChanged,
        style: TextStyle(fontSize: 13.sp),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey[700], fontSize: 13.sp),
          contentPadding:
          EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.orange),
            borderRadius: BorderRadius.circular(8.r),
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  // ✅ Live validation rules
  void _validateField(String key, String value, TextEditingController? confirmController) {
    switch (key) {
      case "mobile":
        if (value.isEmpty) {
          _errorMessages[key] = "Mobile number is required";
        } else if (value.length != 10) {
          _errorMessages[key] = "Must be 10 digits";
        } else {
          _errorMessages[key] = null;
        }
        break;

      case "email":
        if (value.isNotEmpty &&
            !RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,4}$').hasMatch(value)) {
          _errorMessages[key] = "Invalid email format";
        } else {
          _errorMessages[key] = null;
        }
        break;
    // ✅ ADD THIS CASE
      case "service":
        if (value.isEmpty) {
          _errorMessages[key] = "Service area is required";
        } else {
          _errorMessages[key] = null;
        }
        break;

      case "pincode":
        if (value.isEmpty) {
          _errorMessages[key] = "Pincode is required";
        } else if (value.length != 6) {
          _errorMessages[key] = "Must be 6 digits";
        } else {
          _errorMessages[key] = null;
        }
        break;

      case "password":
        if (value.isEmpty) {
          _errorMessages[key] = "Password is required";
        } else if (value.length < 8) {
          _errorMessages[key] = "At least 8 characters";
        } else {
          _errorMessages[key] = null;
        }
        break;

      case "confirm":
      // Get password value from the password field
        final passwordValue = _errorMessages["password"] == null ? confirmController?.text : "";
        if (value.isEmpty) {
          _errorMessages[key] = "Confirm password is required";
        } else if (passwordValue != null && value != passwordValue) {
          _errorMessages[key] = "Passwords do not match";
        } else {
          _errorMessages[key] = null;
        }
        break;

      default:
        if (value.isEmpty) {
          _errorMessages[key] = "This field is required";
        } else {
          _errorMessages[key] = null;
        }
    }
  }

  Widget _buildSearchableDropdown(
      BuildContext context,
      String label,
      String? selectedValue,
      List<String> items,
      Function(String) onChanged,
      ) {
    final TextEditingController searchController = TextEditingController();
    List<String> filteredItems = List.from(items);
    bool isExpanded = false;

    return StatefulBuilder(
      builder: (context, setState) {
        void toggleDropdown() {
          setState(() {
            isExpanded = !isExpanded;
          });
        }

        return Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(fontSize: 14, color: Colors.black)),
              const SizedBox(height: 6),
              InkWell(
                onTap: toggleDropdown,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          selectedValue ?? "Select $label",
                          style: TextStyle(
                            fontSize: 13,
                            color: selectedValue != null
                                ? Colors.black
                                : Colors.grey[600],
                          ),
                        ),
                      ),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey[600],
                      ),
                    ],
                  ),
                ),
              ),
              if (isExpanded)
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))
                    ],
                  ),
                  child: Column(
                    children: [
                      TextField(
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {
                            filteredItems = items
                                .where((item) =>
                                item.toLowerCase().contains(value.toLowerCase()))
                                .toList();
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 200),
                        child: filteredItems.isEmpty
                            ? const Text("No results found")
                            : ListView.builder(
                          shrinkWrap: true,
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = filteredItems[index];
                            return ListTile(
                              dense: true,
                              title: Text(item, style: const TextStyle(fontSize: 13)),
                              onTap: () {
                                onChanged(item);
                                setState(() {
                                  isExpanded = false;
                                  searchController.clear();
                                  filteredItems = List.from(items);
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchableObjectDropdown(
      BuildContext context,
      String label,
      Map<String, dynamic>? selectedValue,
      List<Map<String, dynamic>> items,
      Function(Map<String, dynamic>) onChanged, {
        required String displayField,
      }) {
    final TextEditingController searchController = TextEditingController();
    bool isExpanded = false;
    List<Map<String, dynamic>> filteredItems = List.from(items);

    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(fontSize: 14, color: Colors.black)),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          selectedValue?[displayField] ?? "Select $label",
                          style: TextStyle(
                            fontSize: 13,
                            color: selectedValue != null
                                ? Colors.black
                                : Colors.grey[600],
                          ),
                        ),
                      ),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: Colors.grey[600],
                      ),
                    ],
                  ),
                ),
              ),
              if (isExpanded)
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: const Offset(0, 2))
                    ],
                  ),
                  child: Column(
                    children: [
                      TextField(
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {
                            filteredItems = items
                                .where((item) => (item[displayField] ?? "")
                                .toString()
                                .toLowerCase()
                                .contains(value.toLowerCase()))
                                .toList();
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 8, horizontal: 12),
                        ),
                      ),
                      const SizedBox(height: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxHeight: 200),
                        child: filteredItems.isEmpty
                            ? const Text("No results found")
                            : ListView.builder(
                          shrinkWrap: true,
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = filteredItems[index];
                            return ListTile(
                              dense: true,
                              title: Text(
                                item[displayField],
                                style: const TextStyle(fontSize: 13),
                              ),
                              onTap: () {
                                onChanged(item);
                                setState(() {
                                  isExpanded = false;
                                  searchController.clear();
                                  filteredItems = List.from(items);
                                });
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  bool _validateForm(BuildContext context, SignUpController controller) {
    // Trigger all validations
    _validateField("name", controller.fullNameController.text, null);
    _validateField("mobile", controller.phoneController.text, null);
    _validateField("email", controller.emailController.text, null);
    _validateField("village", controller.villageController.text, null);
    _validateField("post", controller.postOfficeController.text, null);
    _validateField("police", controller.policeStationController.text, null);
    _validateField("pincode", controller.pinCodeController.text, null);
    // ✅ ADD THIS LINE (use the controller's text value)
    _validateField("service", controller.serviceAreaController.text, null);
    _validateField("password", controller.passwordController.text, null);
    _validateField("confirm", controller.confirmPasswordController.text, controller.passwordController);

    if (_errorMessages.values.any((e) => e != null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fix validation errors before submitting"),
          backgroundColor: Colors.red,
        ),
      );
      return false;
    }
    return true;
  }
}