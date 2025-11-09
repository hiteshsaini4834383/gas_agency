
import 'package:gas_agency/features/about_app/about_app_screen.dart';
import 'package:gas_agency/features/auth/change_password_screen.dart';
import 'package:gas_agency/features/customer_address/customer_address_screen.dart';
import 'package:gas_agency/features/privacy_policy/privacy_policy_screen.dart';
import 'package:gas_agency/features/profile/edit_profile_screen.dart';
import 'package:gas_agency/features/splash/splash_screen.dart';
import 'package:gas_agency/features/terms_condition/terms_condition_screen.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/api_service.dart';
import '../../payment_history/payment_history_screen.dart';
import '../notifications/notifications_screen.dart';

/// Models
class UserProfile {
  final String name;
  final String phoneNumber;
  final String? profileImage;
  final String? customerId;
  final String? customerUniqueId;

  UserProfile({
    required this.name,
    required this.phoneNumber,
    this.profileImage,
    this.customerId,
    this.customerUniqueId,
  });
}

class Agent {
  final String id;
  final String type;
  final String name;
  final String phoneNumber;
  final String? profileImage;

  Agent({
    required this.id,
    required this.type,
    required this.name,
    required this.phoneNumber,
    this.profileImage,
  });
}

class ProfileController extends GetxController {
  /// Observable variables
  final Rx<UserProfile> userProfile = UserProfile(
    name: 'Micheal Sam',
    phoneNumber: '+91 6584154265',
  ).obs;

  final RxList<Agent> agents = <Agent>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isLoggingOut = false.obs;
  final RxInt selectedBottomNavIndex = 3.obs;
  final RxString selectedLanguage = 'English'.obs;
  final RxBool notificationsEnabled = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserProfile();
    loadAgents();
    loadSavedLanguage(); // ✅ Added to restore saved language
  }

  /// ✅ Load saved language
  Future<void> loadSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    final savedLanguage = prefs.getString('selected_language');

    if (savedLanguage != null) {
      selectedLanguage.value = savedLanguage;

      if (savedLanguage == 'Bengali') {
        Get.updateLocale(const Locale('bn', 'BD'));
      } else {
        Get.updateLocale(const Locale('en', 'US'));
      }
    }
  }

  /// Load user profile data
  Future<void> loadUserProfile() async {
    isLoading.value = true;
    try {
      final response = await ApiService.getMyProfileCustomer();

      if (response['status'] == 1) {
        final customerData = response['customer_data'] as Map<String, dynamic>;

        userProfile.value = UserProfile(
          name: customerData['full_name'] ?? 'Unknown',
          phoneNumber: customerData['mobile'] ?? '',
          profileImage: customerData['profile_image'],
          customerId: customerData['customer_id']?.toString(),
          customerUniqueId: customerData['customer_unique_id'],
        );
      } else {
        Get.snackbar(
          'error'.tr,
          response['message'] ?? 'failed_load_profile'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        '${'failed_load_profile'.tr}: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Load agents data
//   Future<void> loadAgents() async {
//     try {
//       final response = await ApiService.getMyProfileCustomer();
//
//       if (response['status'] == 1) {
//         agents.clear();
//
//         // final lpgAgent = response['lpg_agent'] as Map<String, dynamic>?;
//         // if (lpgAgent != null && lpgAgent.isNotEmpty) {
//         //   agents.add(Agent(
//         //     id: lpgAgent['agent_id']?.toString() ?? '',
//         //     type: 'LPG Agent',
//         //     name: lpgAgent['full_name'] ?? '',
//         //     phoneNumber: lpgAgent['mobile'] ?? '',
//         //   ));
//         // }
//         //
//         // final waterAgent = response['water_agent'] as Map<String, dynamic>?;
//         // if (waterAgent != null && waterAgent.isNotEmpty) {
//         //   agents.add(Agent(
//         //     id: waterAgent['agent_id']?.toString() ?? '',
//         //     type: 'Water Agent',
//         //     name: waterAgent['full_name'] ?? '',
//         //     phoneNumber: waterAgent['mobile'] ?? '',
//         //   ));
//         // }
//         //
//         // final groceryAgent = response['grocery_agent'] as Map<String, dynamic>?;
//         // if (groceryAgent != null && groceryAgent.isNotEmpty) {
//         //   agents.add(Agent(
//         //     id: groceryAgent['agent_id']?.toString() ?? '',
//         //     type: 'Grocery Agent',
//         //     name: groceryAgent['full_name'] ?? '',
//         //     phoneNumber: groceryAgent['mobile'] ?? '',
//         //   ));
//         // }
//         // LPG Agent
//         final lpgAgentsList = response['lpg_agent'] as List<dynamic>?;
//
//         if (lpgAgentsList != null && lpgAgentsList.isNotEmpty) {
//           for (var agentData in lpgAgentsList) {
//             agents.add(Agent(
//               id: agentData['agent_id']?.toString() ?? '',
//               type: 'LPG Agent',
//               name: agentData['full_name'] ?? '',
//               phoneNumber: agentData['mobile'] ?? '',
//             ));
//           }
//         }
//
// // Water Agent
//         final waterAgentsList = response['water_agent'] as List<dynamic>?;
//
//         if (waterAgentsList != null && waterAgentsList.isNotEmpty) {
//           for (var agentData in waterAgentsList) {
//             agents.add(Agent(
//               id: agentData['agent_id']?.toString() ?? '',
//               type: 'Water Agent',
//               name: agentData['full_name'] ?? '',
//               phoneNumber: agentData['mobile'] ?? '',
//             ));
//           }
//         }
//
// // Grocery Agent (if present)
//         final groceryAgentsList = response['grocery_agent'] as List<dynamic>?;
//
//         if (groceryAgentsList != null && groceryAgentsList.isNotEmpty) {
//           for (var agentData in groceryAgentsList) {
//             agents.add(Agent(
//               id: agentData['agent_id']?.toString() ?? '',
//               type: 'Grocery Agent',
//               name: agentData['full_name'] ?? '',
//               phoneNumber: agentData['mobile'] ?? '',
//             ));
//           }
//         }
//
//       } else {
//         Get.snackbar(
//           'error'.tr,
//           response['message'] ?? 'failed_load_agents'.tr,
//           snackPosition: SnackPosition.BOTTOM,
//           backgroundColor: Colors.red.withOpacity(0.8),
//           colorText: Colors.white,
//         );
//       }
//     } catch (e) {
//       Get.snackbar(
//         'error'.tr,
//         '${'failed_load_agents'.tr}: ${e.toString()}',
//         snackPosition: SnackPosition.BOTTOM,
//         backgroundColor: Colors.red.withOpacity(0.8),
//         colorText: Colors.white,
//       );
//     }
//   }
  Future<void> loadAgents() async {
    try {
      final response = await ApiService.getMyProfileCustomer();

      if (response['status'] == 1) {
        agents.clear();

        // LPG Agent
        final lpgAgent = response['lpg_agent'] as Map<String, dynamic>?;
        if (lpgAgent != null && lpgAgent.isNotEmpty) {
          agents.add(Agent(
            id: lpgAgent['agent_id']?.toString() ?? '',
            type: 'LPG Agent',
            name: lpgAgent['full_name'] ?? '',
            phoneNumber: lpgAgent['mobile'] ?? '',
          ));
        }

        // Water Agent
        final waterAgent = response['water_agent'] as Map<String, dynamic>?;
        if (waterAgent != null && waterAgent.isNotEmpty) {
          agents.add(Agent(
            id: waterAgent['agent_id']?.toString() ?? '',
            type: 'Water Agent',
            name: waterAgent['full_name'] ?? '',
            phoneNumber: waterAgent['mobile'] ?? '',
          ));
        }

        // Grocery Agent (this is already a List)
        final groceryAgentsList = response['grocery_agent'] as List<dynamic>?;
        if (groceryAgentsList != null && groceryAgentsList.isNotEmpty) {
          for (var agentData in groceryAgentsList) {
            agents.add(Agent(
              id: agentData['agent_id']?.toString() ?? '',
              type: 'Grocery Agent',
              name: agentData['full_name'] ?? '',
              phoneNumber: agentData['mobile'] ?? '',
            ));
          }
        }
      } else {
        Get.snackbar(
          'error'.tr,
          response['message'] ?? 'failed_load_agents'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        '${'failed_load_agents'.tr}: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    }
  }

  /// Navigation methods
  void navigateToEditProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        // builder: (context) => EditProfileScreen(userProfile: userProfile.value),
        builder: (context) => EditProfileScreen(),

      ),
    ).then((_) => loadUserProfile());
  }

  void callAgent(Agent agent) async {
    try {
      final Uri phoneUri = Uri(scheme: 'tel', path: agent.phoneNumber);
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(phoneUri);
      } else {
        Get.snackbar(
          'error'.tr,
          'cannot_make_call'.tr,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withOpacity(0.8),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'error'.tr,
        '${'failed_make_call'.tr}: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );
    }
  }

  void changePassword(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ChangePasswordScreen()),
    );
  }

  /// ✅ Updated Language Change Function
  void changeLanguage() {
    Get.bottomSheet(
      Container(
        height: 300,
        decoration: const BoxDecoration(
          color: Color(0xFF2A2A2A),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'select_language'.tr,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                children: [
                  _buildLanguageOption('English', const Locale('en', 'US')),
                  _buildLanguageOption('Bengali', const Locale('bn', 'BD')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String language, Locale locale) {
    return Obx(() => ListTile(
      title: Text(
        language,
        style: const TextStyle(color: Colors.white),
      ),
      trailing: selectedLanguage.value == language
          ? const Icon(Icons.check, color: Colors.orange)
          : null,
      onTap: () async {
        selectedLanguage.value = language;
        Get.updateLocale(locale);

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('selected_language', language);

        Get.back();
        Get.snackbar(
          'language_changed'.tr,
          '${'language_changed_to'.tr} $language',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.8),
          colorText: Colors.white,
        );
      },
    ));
  }

  void saveAddress() => Get.to(() => CustomerAddressScreen());

  void toggleNotifications() {
    notificationsEnabled.value = !notificationsEnabled.value;
    Get.snackbar(
      'notifications'.tr,
      notificationsEnabled.value
          ? 'notifications_enabled'.tr
          : 'notifications_disabled'.tr,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.blue.withOpacity(0.8),
      colorText: Colors.white,
    );
  }

  // void openNotificationSettings() => Get.toNamed('/notification-settings');
  void openNotificationSettings() {
    Get.to(() => NotificationScreen());
  }

  void openFAQ() =>  Get.to(() => AboutAppScreen());
  void openPrivacyPolicy() =>  Get.to(() => PrivacyPolicyScreen());

  void contactUs() =>  Get.to(() => TermsConditionScreen());



  Future<void> refreshProfile() async {
    await loadUserProfile();
    await loadAgents();
  }



  void logout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => Obx(
            () => AlertDialog(
          backgroundColor: const Color(0xFF1E1E1E),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          content: const Text(
            'Are you sure you want to logout?',
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          actionsPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              style: TextButton.styleFrom(
                backgroundColor: Colors.grey[800],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              child: const Text(
                'Cancel',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(dialogContext).pop(); // Close dialog
                isLoggingOut.value = true;

                try {
                  final prefs = await SharedPreferences.getInstance();
                  final token = prefs.getString('auth_token') ?? '';

                  if (token.isNotEmpty) {
                    final response = await ApiService.logoutCustomer(token);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(response['message'] ?? 'Logged out successfully'),
                        backgroundColor: Colors.green,
                        duration: const Duration(seconds: 1),
                      ),
                    );
                  }

                  await prefs.remove('auth_token');

                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => SplashScreen()),
                        (route) => false,
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Network error: Logging out locally'),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 1),
                    ),
                  );
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.remove('auth_token');

                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => SplashScreen()),
                        (route) => false,
                  );
                } finally {
                  isLoggingOut.value = false;
                }
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.red[600],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              child: isLoggingOut.value
                  ? SizedBox(
                width: 20,
                height: 20,
                child: const CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
                  : const Text(
                'Logout',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void onClose() {
    super.onClose();
  }

  void openPaymentHistory() {
    Get.to(() => PaymentHistoryScreen());
  }

  void changeAgent(Agent agent) {
    Get.snackbar(
      "Change Agent",
      "You selected ${agent.name} as your new agent.",
      backgroundColor: Colors.orange,
      colorText: Colors.white,
    );

    // TODO: Add logic to update agent on backend or local state
  }


}
