import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = "https://gasagencyapis.easyranna.in/public/api/";

  // Get all countries
  static Future<List<Map<String, dynamic>>> getCountries() async {
    final url = "${baseUrl}get_all_countries";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data["countries"]);
    } else {
      throw Exception("Failed to load countries");
    }
  }

  // Get states by country ID
  static Future<List<Map<String, dynamic>>> getStates(int countryId) async {
    final url = "${baseUrl}get_states?country_id=$countryId";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data["states"]);
    } else {
      throw Exception("Failed to load states");
    }
  }

  // Get districts by state ID
  static Future<List<Map<String, dynamic>>> getDistricts(int stateId) async {
    final url = "${baseUrl}get_districts?state_id=$stateId";
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<Map<String, dynamic>>.from(data["districts"]);
    } else {
      throw Exception("Failed to load districts");
    }
  }

  // Get Agents by Pincode
  // static Future<Map<String, dynamic>> getAgentsByPincode(String pincode) async {
  //   final url = "${baseUrl}get_agents_data_customer";
  //
  //   try {
  //     debugPrint("🟢 [API REQUEST] POST → $url");
  //     debugPrint("📨 Request Body: {\"pin_code\": $pincode}");
  //
  //     final response = await http.post(
  //       Uri.parse(url),
  //       headers: {
  //         "Content-Type": "application/json",
  //         "Accept": "application/json",
  //       },
  //       body: jsonEncode({"pin_code": int.parse(pincode)}),
  //     );
  //
  //     debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
  //     debugPrint("📥 Response Body: ${response.body}");
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       return {
  //         "success": data["status"] == 1,
  //         "message": data["message"] ?? "Agents loaded successfully",
  //         "lpg_agent": List<Map<String, dynamic>>.from(data["lpg_agent"] ?? []),
  //         "water_agent": List<Map<String, dynamic>>.from(data["water_agent"] ?? []),
  //         "grocery_agent": List<Map<String, dynamic>>.from(data["grocery_agent"] ?? []),
  //       };
  //     } else {
  //       return {
  //         "success": false,
  //         "message": "Failed to load agents",
  //         "lpg_agent": [],
  //         "water_agent": [],
  //         "grocery_agent": [],
  //       };
  //     }
  //   } catch (e, stack) {
  //     debugPrint("❌ Error loading agents: $e");
  //     debugPrint("📛 Stack: $stack");
  //     return {
  //       "success": false,
  //       "message": "Network error: Unable to connect to server",
  //       "lpg_agent": [],
  //       "water_agent": [],
  //       "grocery_agent": [],
  //     };
  //   }
  // }
// 🆕 Get Agents by Service Area (Replaces getAgentsByPincode)
  static Future<Map<String, dynamic>> getAgentsByServiceArea(String serviceArea) async {
    final url = "${baseUrl}get_agents_data_customer";

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      // Updated request body to use "service_area"
      debugPrint("📨 Request Body: {\"service_area\": \"$serviceArea\"}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        // Updated body to send "service_area" as a string
        body: jsonEncode({"service_area": serviceArea}),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Agents loaded successfully",
          "lpg_agent": List<Map<String, dynamic>>.from(data["lpg_agent"] ?? []),
          "water_agent": List<Map<String, dynamic>>.from(data["water_agent"] ?? []),
          "grocery_agent": List<Map<String, dynamic>>.from(data["grocery_agent"] ?? []),
        };
      } else {
        return {
          "success": false,
          "message": "Failed to load agents (HTTP ${response.statusCode})",
          "lpg_agent": [],
          "water_agent": [],
          "grocery_agent": [],
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error loading agents by service area: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "lpg_agent": [],
        "water_agent": [],
        "grocery_agent": [],
      };
    }
  }
  // Send OTP
  static Future<Map<String, dynamic>> sendOtp(String mobile) async {
    final url = "${baseUrl}send-otp";

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: {\"mobile\": $mobile}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({"mobile": mobile}),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "OTP sent successfully",
          "otp": data["otp"],
        };
      } else {
        final data = jsonDecode(response.body);
        return {
          "success": false,
          "message": data["message"] ?? "Failed to send OTP",
          "otp": null,
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error sending OTP: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "otp": null,
      };
    }
  }
  // Verify OTP
  static Future<Map<String, dynamic>> verifyOtp({
    required String mobile,
    required String otp,
  }) async {
    final url = "${baseUrl}verify-otp";

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: {\"mobile\": $mobile, \"otp\": $otp}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "mobile": mobile,
          "otp": int.parse(otp),
        }),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "OTP verified successfully",
        };
      } else {
        return {
          "success": false,
          "message": "Failed to verify OTP",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error verifying OTP: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }
// Register Customer API
  static Future<Map<String, dynamic>> registerCustomer({
    required String fullName,
    required String mobile,
    required String email,
    required String serviceArea,
    required String village,
    required String postOffice,
    required String policeStation,
    required String pincode,
    int? lpgAgentId,
    int? waterAgentId,
    required String lpgConnection,
    required String lpgCompanyName,
    required String lpgNumber,
    required String lpgName,
    required String description,
    required String gasType,
    required String cylinderWeight,
    required int stateId,
    required int districtId,
    required int countryId,
    required String password,
    required String confirmPassword,
    String? referralCode,
  }) async {
    final url = Uri.parse("${baseUrl}register_customer");

    final Map<String, dynamic> body = {
      "full_name": fullName,
      "mobile": mobile,
      "email": email,
      "service_area": serviceArea,
      "village": village,
      "post_office": postOffice,
      "police_station": policeStation,
      "pincode": pincode,
      "agent_for_lpg": lpgAgentId ?? 0,
      "agent_for_water": waterAgentId ?? 0,
      "lpg_connection": lpgConnection,
      "lpg_company_name": lpgCompanyName,
      "lpg_number": lpgNumber,
      "lpg_name": lpgName,
      "description": description,
      "gas_type": gasType,
      "cylinder_weight": cylinderWeight,
      "state_id": stateId,
      "district_id": districtId,
      "country_id": countryId,
      "password": password,
      "password_confirmation": confirmPassword,
      "referral_code": referralCode ?? "",
    };

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      // ✅ If success (200–201)
      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      }

      // ❌ If error – handle gracefully
      else {
        String errorMessage = "Something went wrong (${response.statusCode})";

        try {
          // Try to decode backend error JSON
          final Map<String, dynamic> errJson = jsonDecode(response.body);

          if (errJson.containsKey('message')) {
            errorMessage = errJson['message'];
          } else if (errJson.containsKey('errors')) {
            final errors = errJson['errors'] as Map<String, dynamic>;
            errorMessage = errors.values
                .expand((v) => List<String>.from(v))
                .join('\n'); // multiple lines
          }
        } catch (_) {
          // If body is not JSON, fallback
          errorMessage = "Error ${response.statusCode}";
        }

        return {"success": false, "message": errorMessage};
      }
    } catch (e) {
      return {"success": false, "message": "Network error: $e"};
    }
  }

  // // Register Customer API
  // static Future<Map<String, dynamic>> registerCustomer({
  //   required String fullName,
  //   required String mobile,
  //   required String email,
  //   required String serviceArea,
  //   required String village,
  //   required String postOffice,
  //   required String policeStation,
  //   required String pincode,
  //   int? lpgAgentId,
  //   int? waterAgentId,
  //   required String lpgConnection,
  //   required String lpgCompanyName,
  //   required String lpgNumber,
  //   required String lpgName,
  //   required String description,
  //   required String gasType,
  //   required String cylinderWeight,
  //   required int stateId,
  //   required int districtId,
  //   required int countryId,
  //   required String password,
  //   required String confirmPassword,
  //   String? referralCode,
  // }) async {
  //   final url = Uri.parse("${baseUrl}register_customer");
  //
  //   final Map<String, dynamic> body = {
  //     "full_name": fullName,
  //     "mobile": mobile,
  //     "email": email,
  //     "service_area": serviceArea,
  //     "village": village,
  //     "post_office": postOffice,
  //     "police_station": policeStation,
  //     "pincode": pincode,
  //     "agent_for_lpg": lpgAgentId ?? 0,
  //     "agent_for_water": waterAgentId ?? 0,
  //     "lpg_connection": lpgConnection,
  //     "lpg_company_name": lpgCompanyName,
  //     "lpg_number": lpgNumber,
  //     "lpg_name": lpgName,
  //     "description": description,
  //     "gas_type": gasType,
  //     "cylinder_weight": cylinderWeight,
  //     "state_id": stateId,
  //     "district_id": districtId,
  //     "country_id": countryId,
  //     "password": password,
  //     "password_confirmation": confirmPassword,
  //     "referral_code": referralCode ?? "",
  //   };
  //
  //   try {
  //     final response = await http.post(
  //       url,
  //       headers: {"Content-Type": "application/json"},
  //       body: jsonEncode(body),
  //     );
  //
  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       return jsonDecode(response.body);
  //     } else {
  //       return {
  //         "success": false,
  //         "message": "Error ${response.statusCode}: ${response.body}"
  //       };
  //     }
  //   } catch (e) {
  //     return {"success": false, "message": "Exception: $e"};
  //   }
  // }
  // Register Customer
  static Future<Map<String, dynamic>> _registerCustomer({
    required String fullName,
    required String mobile,
    required String email,
    required String serviceArea,
    required String village,
    required String postOffice,
    required String policeStation,
    required String pincode,
    int? lpgAgentId,
    int? waterAgentId,
    int? groceryAgentId,
    required String lpgConnection,
    required String lpgCompanyName,
    required String lpgNumber,
    required String lpgName,
    required String description,
    required String gasType,
    required String cylinderWeight,
    required int stateId,
    required int districtId,
    required int countryId,
    required String password,
    required String confirmPassword,
    String? referralCode,
  }) async {
    final url = "${baseUrl}register_customer";
    final body = {
      "full_name": fullName,
      "mobile": mobile,
      "email": email,
      "service_area": serviceArea,
      "village": village,
      "post_office": postOffice,
      "police_station": policeStation,
      "pincode": pincode,
      if (lpgAgentId != null) "agent_for_lpg": lpgAgentId,
      if (waterAgentId != null) "agent_for_water": waterAgentId,
      if (groceryAgentId != null) "agent_for_grocery": groceryAgentId,
      "lpg_connection": lpgConnection,
      "lpg_company_name": lpgCompanyName,
      "lpg_number": lpgNumber,
      "lpg_name": lpgName,
      "description": description,
      "gas_type": gasType,
      "cylinder_weight": cylinderWeight,
      "state_id": stateId,
      "district_id": districtId,
      "country_id": countryId,
      "password": password,
      "password_confirmation": confirmPassword,
      if (referralCode != null) "referral_code": referralCode,
    };

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: ${jsonEncode(body)}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(body),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Registration successful",
          "customer_id": data["customer_id"] ?? "",
        };
      } else {
        String errorMessage = "";
        if (data is Map && data["errors"] != null) {
          Map<String, dynamic> errors = data["errors"];
          errorMessage = errors.values
              .map((e) => (e is List ? e.join(", ") : e.toString()))
              .join("\n");
        } else if (data["message"] != null) {
          errorMessage = data["message"].toString();
        } else {
          errorMessage = "Something went wrong. Please try again.";
        }
        return {"success": false, "message": errorMessage};
      }
    } catch (e, stack) {
      debugPrint("❌ Network Error: $e");
      debugPrint("📛 Stack: $stack");
      return {"success": false, "message": "Network error: Unable to connect to server"};
    }
  }


  // ✅ Login Customer API (Final Fixed Version)
  static Future<Map<String, dynamic>> loginCustomer({
    required String mobile,
    required String password,
  }) async {
    final url = "${baseUrl}login_customer";

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: {\"mobile\": $mobile, \"password\": $password}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "mobile": mobile,
          "password": password,
        }),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      // ✅ Try decoding response body always (even if status ≠ 200)
      Map<String, dynamic> data = {};
      try {
        data = jsonDecode(response.body);
      } catch (e) {
        debugPrint("⚠️ Failed to decode response JSON: $e");
      }

      if (response.statusCode == 200) {
        if (data["status"] == 1) {
          // ✅ Success
          return {
            "success": true,
            "message": data["message"] ?? "Login successful",
            "data": data["data"],
            "token": data["token"],
          };
        } else {
          return {
            "success": false,
            "message": data["message"] ?? "Invalid credentials",
          };
        }
      } else {
        // ❌ Non-200 but still may have valid message
        return {
          "success": false,
          "message": data["message"] ?? "Failed to login (${response.statusCode})",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error during login: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }

  // 🔒 Logout Customer API
  static Future<Map<String, dynamic>> logoutCustomer(String token) async {
    final url = "${baseUrl}logout_customer";

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      Map<String, dynamic> data = {};
      try {
        data = jsonDecode(response.body);
      } catch (e) {
        debugPrint("⚠️ Failed to decode JSON: $e");
      }

      if (response.statusCode == 200) {
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Logout successful",
        };
      } else {
        // For 401 or similar responses
        return {
          "success": false,
          "message": data["message"] ?? "Unauthorized: Invalid or missing token.",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error during logout: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }

  /// Fetch Gas Connection List (requires auth token)
  static Future<Map<String, dynamic>> getGasConnections() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    if (token == null || token.isEmpty) {
      return {"status": 0, "message": "No token found"};
    }

    final url = Uri.parse("${baseUrl}get_gas_connection_customer");

    try {
      // ✅ Change POST → GET
      final response = await http.get(
        url,
        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );

      debugPrint("🟢 API Response Code: ${response.statusCode}");
      debugPrint("🟢 API Raw Response: ${response.body}");

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "status": 0,
          "message": "Failed to load connections (code: ${response.statusCode})"
        };
      }
    } catch (e) {
      debugPrint("❌ Error fetching gas connections: $e");
      return {"status": 0, "message": "Something went wrong"};
    }
  }
  /// Submit gas connection request
  static Future<Map<String, dynamic>> submitGasConnectionRequest({
    required Map<String, dynamic> requestBody,
  }) async {
    final url = "${baseUrl}gas_connection_request_customer";
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    try {
      debugPrint("🟢 POST → $url");
      debugPrint("📦 Request Body: ${jsonEncode(requestBody)}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(requestBody),
      );

      debugPrint("🔵 RESPONSE Status: ${response.statusCode}");
      debugPrint("📥 RESPONSE Body: ${response.body}");

      return jsonDecode(response.body);
    } catch (e, stack) {
      debugPrint("❌ Error: $e");
      debugPrint("📛 Stack: $stack");
      return {"status": 0, "message": "Network error. Please try again."};
    }
  }
  /// Submit new gas connection request
  static Future<Map<String, dynamic>> _submitGasConnectionRequest({
    required int gasConnectionId,
    required String fullName,
    required String mobile,
    required String adhaarNumber,
    required String companyName,
    required String serviceArea,
    required String para,
    required String village,
    required String postOffice,
    required String district,
    String? referral,
  }) async {
    final url = "${baseUrl}gas_connection_request_customer";

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: ${jsonEncode({
        "gas_connection_id": gasConnectionId,
        "full_name": fullName,
        "mobile": mobile,
        "aadhar_number": adhaarNumber,
        "company_name": companyName,
        "service_area": serviceArea,
        "para": para,
        "village": village,
        "post_office": postOffice,
        "district": district,
        "referral": referral,
      })}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "gas_connection_id": gasConnectionId,
          "full_name": fullName,
          "mobile": mobile,
          "aadhar_number": adhaarNumber,
          "company_name": companyName,
          "service_area": serviceArea,
          "para": para,
          "village": village,
          "post_office": postOffice,
          "district": district,
          "referral": referral,
        }),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      final data = jsonDecode(response.body);
      return data;
    } catch (e, stack) {
      debugPrint("❌ Error submitting request: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to submit request"
      };
    }
  }
  /// Get LPG Refill Customer Details
  static Future<Map<String, dynamic>> getLpgRefillCustomer() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}get_lpg_refill_customer";

    try {
      debugPrint("🟢 [API REQUEST] GET → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to fetch LPG refill details (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching LPG refill details: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to fetch LPG refill details"
      };
    }
  }
  // Add this method to your ApiService class

  /// Get Water Refill Customer Details
  static Future<Map<String, dynamic>> getWaterRefillCustomer() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}get_water_refill_customer";

    try {
      debugPrint("🟢 [API REQUEST] GET → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to fetch water refill details (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching water refill details: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to fetch water refill details"
      };
    }
  }

  /// Water Refill Request Customer API
  static Future<Map<String, dynamic>> waterRefillRequestCustomer({
    required int waterRefillId,
    required int agentId,
    required String mobileNumber,
    required String companyName,
    required String serviceArea,
    required String village,
    required String postOffice,
    required String policeStation,
    required String district,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}water_refill_request_customer";

    final requestBody = {
      "water_refill_id": waterRefillId,
      "agent_id": agentId,
      "mobile_number": mobileNumber,
      "company_name": companyName,
      "service_area": serviceArea,
      "village": village,
      "post_office": postOffice,
      "police_station": policeStation,
      "district": district,
    };

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: ${jsonEncode(requestBody)}");
      debugPrint("🔑 Headers: {Authorization: Bearer $token}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(requestBody),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to submit water refill request (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error submitting water refill request: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to submit water refill request"
      };
    }
  }
  /// Get All Product List Customer API
  static Future<Map<String, dynamic>> getAllProductListCustomer() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}get_all_product_list_customer";

    try {
      debugPrint("🟢 [API REQUEST] GET → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to fetch product list (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching product list: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to fetch product list"
      };
    }
  }
  // Add to Cart API
  static Future<Map<String, dynamic>> addToCart({
    required int productId,
    required int quantity,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}addToCart";

    final requestBody = {
      "product_id": productId,
      "quantity": quantity,
    };

    try {
      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: ${jsonEncode(requestBody)}");
      debugPrint("🔑 Headers: {Authorization: Bearer $token}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(requestBody),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to add product to cart (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error adding product to cart: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to add product to cart"
      };
    }
  }
  // View Cart API
  // static Future<Map<String, dynamic>> viewCart() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final token = prefs.getString('auth_token') ?? '';
  //
  //   final url = "${baseUrl}viewCart";
  //
  //   try {
  //     debugPrint("🟢 [API REQUEST] GET → $url");
  //     debugPrint("📨 Headers: {Authorization: Bearer $token}");
  //
  //     final response = await http.get(
  //       Uri.parse(url),
  //       headers: {
  //         "Content-Type": "application/json",
  //         "Accept": "application/json",
  //         "Authorization": "Bearer $token",
  //       },
  //     );
  //
  //     debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
  //     debugPrint("📥 Response Body: ${response.body}");
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       return data;
  //     } else {
  //       return {
  //         "status": 0,
  //         "message": "Failed to fetch cart items (code: ${response.statusCode})"
  //       };
  //     }
  //   } catch (e, stack) {
  //     debugPrint("❌ Error fetching cart items: $e");
  //     debugPrint("📛 Stack: $stack");
  //     return {
  //       "status": 0,
  //       "message": "Network error: Unable to fetch cart items"
  //     };
  //   }
  // }
  // View Cart API
  static Future<Map<String, dynamic>> viewCart() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}viewCart";

    try {
      debugPrint("🟢 [API REQUEST] GET → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // Return the full structure with lpg, water, and grocery arrays
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to fetch cart items (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching cart items: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to fetch cart items"
      };
    }
  }
  // Get My Profile Customer API

  static Future<Map<String, dynamic>> getMyProfileCustomer() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}get_my_profile_customer";

    try {
      debugPrint("🟢 [API REQUEST] GET → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to fetch profile data (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching profile data: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to fetch profile data"
      };
    }
  }
  // Add this method to your ApiService class

  /// Get Customer Home Page Data
  static Future<Map<String, dynamic>> getCustomerHomePage() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}customer_home_page";

    try {
      debugPrint("🟢 [API REQUEST] GET → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        return {
          "status": 0,
          "message": "Failed to fetch home page data (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching home page data: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "status": 0,
        "message": "Network error: Unable to fetch home page data"
      };
    }
  }
  // 🟢 Update Cart Quantity API
  static Future<Map<String, dynamic>> updateCartQuantity({
    required int productId,
    required int quantity,
  }) async {
    final url = "${baseUrl}update_cart_quantity";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("auth_token") ?? "";

      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: {\"product_id\": $productId, \"quantity\": $quantity}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "product_id": productId,
          "quantity": quantity,
        }),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["status"] == 1) {
        return {
          "success": true,
          "message": data["message"] ?? "Cart quantity updated successfully.",
        };
      } else {
        return {
          "success": false,
          "message": data["message"] ?? "Failed to update quantity.",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error updating quantity: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to update quantity",
      };
    }
  }
  static Future<Map<String, dynamic>> removeCartItem({
    required int productId,
  }) async {
    final url = "${baseUrl}remove_cart_item";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("auth_token") ?? "";

      debugPrint("🗑️ [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: {\"product_id\": $productId}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "product_id": productId,
        }),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["status"] == 1) {
        return {
          "success": true,
          "message": data["message"] ?? "Item removed successfully.",
        };
      } else {
        return {
          "success": false,
          "message": data["message"] ?? "Failed to remove item.",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error removing item: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to remove item",
      };
    }
  }

  /// 🧾 Fetch product checkout details
  static Future<Map<String, dynamic>> fetchCheckoutDetails({
    required String productType,
  }) async {
    final url = "${baseUrl}product_checkout_customer";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("auth_token") ?? "";

      debugPrint("🟢 [API REQUEST] POST → $url");
      debugPrint("📨 Request Body: {\"product_type\": \"$productType\"}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode({
          "product_type": productType,
        }),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data["status"] == 1) {
        return {
          "success": true,
          "data": data,
        };
      } else {
        return {
          "success": false,
          "message": data["message"] ?? "Failed to fetch checkout details.",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching checkout details: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to fetch checkout data.",
      };
    }
  }
  // Add this method to your ApiService class
  //
  // /// 📦 Place Order Request Customer API
  // static Future<Map<String, dynamic>> orderRequestCustomer({
  //   required int agentId,
  //   required int saveAddressId,
  //   required String checkoutType,
  //   required double totalAmount,
  //   required List<Map<String, dynamic>> items,
  // }) async {
  //   final prefs = await SharedPreferences.getInstance();
  //   final token = prefs.getString('auth_token') ?? '';
  //
  //   final url = "${baseUrl}order_request_customer";
  //
  //   final requestBody = {
  //     "agent_id": agentId,
  //     "save_address_id": saveAddressId,
  //     "checkout_type": checkoutType,
  //     "total_amount": totalAmount,
  //     "items": items,
  //   };
  //
  //   try {
  //     debugPrint("🟢 [API REQUEST] POST → $url");
  //     debugPrint("📨 Request Body: ${jsonEncode(requestBody)}");
  //     debugPrint("🔑 Headers: {Authorization: Bearer $token}");
  //
  //     final response = await http.post(
  //       Uri.parse(url),
  //       headers: {
  //         "Content-Type": "application/json",
  //         "Accept": "application/json",
  //         "Authorization": "Bearer $token",
  //       },
  //       body: jsonEncode(requestBody),
  //     );
  //
  //     debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
  //     debugPrint("📥 Response Body: ${response.body}");
  //
  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       return {
  //         "success": data["status"] == 1,
  //         "message": data["message"] ?? "Order placed successfully",
  //       };
  //     } else {
  //       return {
  //         "success": false,
  //         "message": "Failed to place order (code: ${response.statusCode})"
  //       };
  //     }
  //   } catch (e, stack) {
  //     debugPrint("❌ Error placing order: $e");
  //     debugPrint("📛 Stack: $stack");
  //     return {
  //       "success": false,
  //       "message": "Network error: Unable to place order"
  //     };
  //   }
  // }
  /// 📦 Place Order Request Customer API
  static Future<Map<String, dynamic>> orderRequestCustomer({
    required int agentId,
    required int saveAddressId,
    required String checkoutType,
    required double totalAmount,
    required List<Map<String, dynamic>> items,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token') ?? '';

    final url = "${baseUrl}order_request_customer";

    final requestBody = {
      "agent_id": agentId,
      "save_address_id": saveAddressId,
      "checkout_type": checkoutType,
      "total_amount": totalAmount,
      "items": items,
    };

    try {
      // 🧠 Log the request in detail
      log("📤 [ORDER REQUEST] → $url");
      log("🔑 Headers: ${jsonEncode({
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      })}");
      log("🧾 Request Body:\n${const JsonEncoder.withIndent('  ').convert(requestBody)}");

      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
        body: jsonEncode(requestBody),
      );

      // 🧠 Log the full API response
      log("📥 [ORDER RESPONSE] Status: ${response.statusCode}");
      log("📦 Response Body:\n${const JsonEncoder.withIndent('  ').convert(jsonDecode(response.body))}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Order placed successfully",
        };
      } else {
        log("⚠️ Unexpected Status Code: ${response.statusCode}");
        return {
          "success": false,
          "message": "Failed to place order (code: ${response.statusCode})"
        };
      }
    } catch (e, stack) {
      // 🧠 Log errors with stack trace
      log("❌ Exception in orderRequestCustomer: $e", stackTrace: stack);
      return {
        "success": false,
        "message": "Network error: Unable to place order"
      };
    }
  }
  // ✅ Get all saved addresses for logged-in customer
  static Future<Map<String, dynamic>> getCustomerAllAddress() async {
    const url = "${baseUrl}get_customer_all_address";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("auth_token"); // stored token after login

      if (token == null) {
        return {"success": false, "message": "User not logged in"};
      }

      debugPrint("🟢 [API REQUEST] GET → $url");
      debugPrint("📨 Headers: {Authorization: Bearer $token}");

      final response = await http.get(
        Uri.parse(url),
        headers: {
          "Accept": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Addresses loaded successfully",
          "data": List<Map<String, dynamic>>.from(data["data"] ?? []),
        };
      } else {
        return {
          "success": false,
          "message": "Failed to fetch addresses (${response.statusCode})",
          "data": [],
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error loading addresses: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "data": [],
      };
    }
  }
  // 🆕 Save Customer Address
  static Future<Map<String, dynamic>> saveCustomerAddress({
    required String houseNo,
    required String buildingName,
    required String area,
    required String district,
    required String state,
    required String country,
    required String pinCode,
    required String addressType,
  }) async {
    final url = "${baseUrl}save_customer_address";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token'); // 🔑 your bearer token

      if (token == null) {
        throw Exception("Authentication token not found");
      }

      final headers = {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };

      final body = {
        "house_no": houseNo,
        "building_name": buildingName,
        "area": area,
        "district": district,
        "state": state,
        "country": country,
        "pin_code": pinCode,
        "address_type": addressType,
      };

      debugPrint("📤 [API REQUEST] POST → $url");
      debugPrint("🧾 Headers: $headers");
      debugPrint("📦 Body: $body");

      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Address saved successfully",
          "data": data["data"],
        };
      } else {
        return {
          "success": false,
          "message": "Failed to save address",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error saving address: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }
// 🆕 Update Customer Address
  static Future<Map<String, dynamic>> updateCustomerAddress({
    required int saveAddressId,
    required String houseNo,
    required String buildingName,
    required String area,
    required String district,
    required String state,
    required String country,
    required String pinCode,
    required String addressType,
  }) async {
    final url = "${baseUrl}update_customer_address";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      if (token == null) {
        throw Exception("Authentication token not found");
      }

      final headers = {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };

      final body = {
        "save_address_id": saveAddressId,
        "house_no": houseNo,
        "building_name": buildingName,
        "area": area,
        "district": district,
        "state": state,
        "country": country,
        "pin_code": pinCode,
        "address_type": addressType,
      };

      debugPrint("📤 [API REQUEST] POST → $url");
      debugPrint("📦 Body: $body");

      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Address updated successfully",
          "data": data["data"],
        };
      } else {
        return {
          "success": false,
          "message": "Failed to update address",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error updating address: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }
  // 🗑️ Delete (Status Change) Customer Address
  static Future<Map<String, dynamic>> deleteCustomerAddress({
    required int saveAddressId,
  }) async {
    final url = "${baseUrl}status_chnage_customer_address";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      if (token == null) throw Exception("Authentication token not found");

      final headers = {
        "Content-Type": "application/json",
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };

      final body = {
        "save_address_id": saveAddressId,
      };

      debugPrint("📤 [API REQUEST] POST → $url");
      debugPrint("📦 Body: $body");

      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Address deleted successfully",
        };
      } else {
        return {
          "success": false,
          "message": "Failed to delete address",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error deleting address: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }
  // 🆕 Get Single Profile Customer
  static Future<Map<String, dynamic>> getSingleProfileCustomer() async {
    final url = "${baseUrl}get_sigle_profile_customer";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      if (token == null) {
        throw Exception("Authentication token not found");
      }

      final headers = {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };

      debugPrint("📤 [API REQUEST] GET → $url");

      final response = await http.get(Uri.parse(url), headers: headers);

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Customer profile fetched successfully",
          "data": data["data"],
        };
      } else {
        return {
          "success": false,
          "message": "Failed to fetch profile",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching profile: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }
// 📦 Get Customer My Orders
  static Future<Map<String, dynamic>> getCustomerMyOrders() async {
    final url = "${baseUrl}customer_my_orders";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      if (token == null) {
        throw Exception("Authentication token not found");
      }

      final headers = {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };

      debugPrint("📤 [API REQUEST] GET → $url");

      final response = await http.get(Uri.parse(url), headers: headers);

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Orders fetched successfully",
          "data": data["data"] ?? [],
        };
      } else {
        return {
          "success": false,
          "message": "Failed to fetch orders",
          "data": [],
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching orders: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "data": [],
      };
    }
  }
  // 🆕 Update Customer Profile
  static Future<Map<String, dynamic>> updateCustomerProfile({
    required String customerUniqueId,
    required String fullName,
    String? email,
    String? mobile,
    String? altMobile,
    String? address,
    String? pincode,
    String? districtId,
    String? stateId,
    String? countryId,
  }) async {
    final url = "${baseUrl}update_customer_profile";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      if (token == null) {
        throw Exception("Authentication token not found");
      }

      final request = http.MultipartRequest('POST', Uri.parse(url));
      request.headers.addAll({
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      });

      request.fields['customer_unique_id'] = customerUniqueId;
      request.fields['full_name'] = fullName;
      if (email != null) request.fields['email'] = email;
      if (mobile != null) request.fields['mobile'] = mobile;
      if (altMobile != null) request.fields['alt_mobile'] = altMobile;
      if (address != null) request.fields['address'] = address;
      if (pincode != null) request.fields['pincode'] = pincode;
      if (districtId != null) request.fields['district_id'] = districtId;
      if (stateId != null) request.fields['state_id'] = stateId;
      if (countryId != null) request.fields['country_id'] = countryId;

      debugPrint("📤 [API REQUEST] POST → $url");
      debugPrint("📤 Fields: ${request.fields}");

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Profile updated successfully",
          "data": data["data"] ?? {},
        };
      } else {
        return {
          "success": false,
          "message": "Failed to update profile",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error updating profile: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }
  // 🆕 Change Customer Password
  static Future<Map<String, dynamic>> changeCustomerPassword({
    required String currentPassword,
    required String newPassword,
    required String confirmPassword,
  }) async {
    final url = "${baseUrl}change_password_customer";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      if (token == null) {
        throw Exception("Authentication token not found");
      }

      final headers = {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      };

      final body = {
        "current_password": currentPassword,
        "new_password": newPassword,
        "confirm_password": confirmPassword,
      };

      debugPrint("📤 [API REQUEST] POST → $url");
      debugPrint("📤 Body: $body");

      final response = await http.post(
        Uri.parse(url),
        headers: headers,
        body: jsonEncode(body),
      );

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Password changed successfully",
          "data": data["data"] ?? {},
        };
      } else {
        return {
          "success": false,
          "message": "Failed to change password",
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error changing password: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
      };
    }
  }
  // 🆕 Get Privacy Policy
  static Future<Map<String, dynamic>> getPrivacyPolicy() async {
    final url = "${baseUrl}get_privacy_policy";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      // if (token == null) {
      //   throw Exception("Authentication token not found");
      // }

      final headers = {
        "Accept": "application/json",
        "Authorization": "Bearer $token",
      };

      debugPrint("📤 [API REQUEST] GET → $url");

      final response = await http.get(Uri.parse(url), headers: headers);

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Privacy Policy fetched successfully",
          "data": data["privacy_policy"] ?? [],
        };
      } else {
        return {
          "success": false,
          "message": "Failed to fetch privacy policy",
          "data": [],
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching privacy policy: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "data": [],
      };
    }
  }
  // 🆕 Get About App
  static Future<Map<String, dynamic>> getAboutApp() async {
    final url = "${baseUrl}get_about_app";

    try {
      final prefs = await SharedPreferences.getInstance();
      // final token = prefs.getString('auth_token');

      final headers = <String, String>{
        "Accept": "application/json",
      };

      // Include token if required by API
      // if (token != null) {
      //   headers["Authorization"] = "Bearer $token";
      // }

      debugPrint("📤 [API REQUEST] GET → $url");

      final response = await http.get(Uri.parse(url), headers: headers);

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "About App fetched successfully",
          "data": data["about_app"] ?? [],
        };
      } else {
        return {
          "success": false,
          "message": "Failed to fetch About App",
          "data": [],
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching About App: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "data": [],
      };
    }
  }
// 🆕 Get Terms & Conditions
  static Future<Map<String, dynamic>> getTermsCondition() async {
    final url = "${baseUrl}get_terms_condition";

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      final headers = <String, String>{
        "Accept": "application/json",
      };

      // // Include token if required by API
      // if (token != null) {
      //   headers["Authorization"] = "Bearer $token";
      // }

      debugPrint("📤 [API REQUEST] GET → $url");

      final response = await http.get(Uri.parse(url), headers: headers);

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return {
          "success": data["status"] == 1,
          "message": data["message"] ?? "Terms & Conditions fetched successfully",
          "data": data["terms_condition"] ?? [],
        };
      } else {
        return {
          "success": false,
          "message": "Failed to fetch Terms & Conditions",
          "data": [],
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching Terms & Conditions: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "data": [],
      };
    }
  }
// 🆕 Get Active Service Areas
  static Future<Map<String, dynamic>> getActiveServiceAreas() async {
    final url = "${baseUrl}get_active_service_areas";

    try {
      final headers = <String, String>{
        "Accept": "application/json",
      };

      debugPrint("📤 [API REQUEST] GET → $url");

      final response = await http.get(Uri.parse(url), headers: headers);

      debugPrint("🔵 [API RESPONSE] Status: ${response.statusCode}");
      debugPrint("📥 Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Check if the API request was successful according to your status key
        if (data["status"] == 1) {
          // Return the list of strings from the 'service_areas' key
          return {
            "success": true,
            "message": data["message"] ?? "Service areas fetched successfully",
            "data": data["service_areas"] ?? [],
          };
        } else {
          // Handle API-level error (e.g., status: 0)
          return {
            "success": false,
            "message": data["message"] ?? "Failed to fetch service areas",
            "data": [],
          };
        }
      } else {
        // Handle HTTP error (e.g., 404, 500)
        return {
          "success": false,
          "message": "Server error: ${response.statusCode}",
          "data": [],
        };
      }
    } catch (e, stack) {
      debugPrint("❌ Error fetching Service Areas: $e");
      debugPrint("📛 Stack: $stack");
      return {
        "success": false,
        "message": "Network error: Unable to connect to server",
        "data": [],
      };
    }
  }
}







