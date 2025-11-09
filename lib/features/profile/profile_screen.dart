
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_agency/features/profile/profile_controller.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.put(ProfileController());

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: SafeArea(
          child: Obx(() {
            if (controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: controller.refreshProfile,
              backgroundColor: Colors.white,
              color: Colors.orange,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔶 Top Header
                    Container(
                      width: double.infinity,
                      height: 180.h,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/images/header.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'my_profile'.tr,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => controller.logout(context),
                                  icon: Icon(Icons.logout, color: Colors.white, size: 24.sp),
                                ),
                              ],
                            ),
                            SizedBox(height: 20.h),

                            // 👤 Profile Info
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 30.r,
                                  backgroundColor: const Color(0xFF87CEEB),
                                  backgroundImage: controller.userProfile.value.profileImage != null
                                      ? NetworkImage(controller.userProfile.value.profileImage!)
                                      : null,
                                  child: controller.userProfile.value.profileImage == null
                                      ? Icon(Icons.person, size: 35.sp, color: Colors.white)
                                      : null,
                                ),
                                SizedBox(width: 15.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        controller.userProfile.value.name,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        controller.userProfile.value.phoneNumber,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => controller.navigateToEditProfile(context),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                    decoration: BoxDecoration(
                                      color: Colors.grey[300],
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: Text(
                                      'edit_profile'.tr,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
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

                    // ⚪ Profile Content
                    Container(
                      width: double.infinity,
                      color: Colors.white,
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'agents'.tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 15.h),
                          ...controller.agents.map((agent) => Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: _buildAgentCard(agent, controller),
                          )),
                          SizedBox(height: 40.h),

                          // ⚙️ Settings
                          Text(
                            'settings'.tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 15.h),
                          _buildSettingItem(Icons.lock_outline, 'change_password'.tr,
                                  () => controller.changePassword(context)),
                          _buildSettingItem(Icons.language, 'language'.tr, controller.changeLanguage),
                          _buildSettingItem(Icons.location_on_outlined, 'save_address'.tr,
                              controller.saveAddress),
                          _buildSettingItem(Icons.notifications_outlined, 'notification'.tr,
                              controller.openNotificationSettings),
                          _buildSettingItem(Icons.payment_outlined, 'Payment History'.tr,
                              controller.openPaymentHistory),

                          SizedBox(height: 40.h),

                          // 🧾 About Us
                          Text(
                            'about_us'.tr,
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 15.h),
                          _buildSettingItem(Icons.help_outline, 'About App'.tr, controller.openFAQ),
                          _buildSettingItem(
                              Icons.privacy_tip_outlined, 'privacy_policy'.tr, controller.openPrivacyPolicy),
                          _buildSettingItem(
                              Icons.contact_support_outlined, 'Terms & Conditions'.tr, controller.contactUs),

                          SizedBox(height: 20.h),

                          // // ⚫ Other
                          // Text(
                          //   'other'.tr,
                          //   style: TextStyle(
                          //     color: Colors.black,
                          //     fontSize: 18.sp,
                          //     fontWeight: FontWeight.w600,
                          //   ),
                          // ),
                          // SizedBox(height: 10.h),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // Widget _buildAgentCard(Agent agent, ProfileController controller) {
  //   return Container(
  //     padding: EdgeInsets.all(16.w),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(12.r),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.grey.withOpacity(0.1),
  //           blurRadius: 8,
  //           offset: const Offset(0, 2),
  //         ),
  //       ],
  //     ),
  //     child: Row(
  //       children: [
  //         CircleAvatar(
  //           radius: 22.r,
  //           backgroundColor: const Color(0xFF87CEEB),
  //           backgroundImage:
  //           agent.profileImage != null ? NetworkImage(agent.profileImage!) : null,
  //           child: agent.profileImage == null
  //               ? Icon(Icons.person, size: 24.sp, color: Colors.white)
  //               : null,
  //         ),
  //         SizedBox(width: 12.w),
  //         Expanded(
  //           child: Column(
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               Text(agent.type,
  //                   style: TextStyle(
  //                     color: Colors.black,
  //                     fontSize: 14.sp,
  //                     fontWeight: FontWeight.w500,
  //                   )),
  //               SizedBox(height: 2.h),
  //               Text(agent.name,
  //                   style: TextStyle(
  //                     color: Colors.black,
  //                     fontSize: 16.sp,
  //                     fontWeight: FontWeight.w600,
  //                   )),
  //               SizedBox(height: 2.h),
  //               Text(
  //                 'MO : ${agent.phoneNumber}',
  //                 style: TextStyle(
  //                   color: Colors.grey[600],
  //                   fontSize: 12.sp,
  //                   fontWeight: FontWeight.w400,
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //         GestureDetector(
  //           onTap: () => controller.callAgent(agent),
  //           child: Container(
  //             padding: EdgeInsets.all(8.w),
  //             decoration: BoxDecoration(
  //               color: Colors.grey[200],
  //               borderRadius: BorderRadius.circular(8.r),
  //             ),
  //             child: Icon(Icons.phone, color: Colors.black, size: 18.sp),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
  Widget _buildAgentCard(Agent agent, ProfileController controller) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22.r,
                backgroundColor: const Color(0xFF87CEEB),
                backgroundImage:
                agent.profileImage != null ? NetworkImage(agent.profileImage!) : null,
                child: agent.profileImage == null
                    ? Icon(Icons.person, size: 24.sp, color: Colors.white)
                    : null,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      agent.type,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      agent.name,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      'MO : ${agent.phoneNumber}',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
              // ☎️ Call Button
              GestureDetector(
                onTap: () => controller.callAgent(agent),
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  margin: EdgeInsets.only(right: 8.w),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(Icons.phone, color: Colors.black, size: 18.sp),
                ),
              ),
              // 🔁 Change Agent Button (same style)
              GestureDetector(
                onTap: () => controller.changeAgent(agent),
                child: Container(
                  padding: EdgeInsets.all(8.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF6B35), // orange background
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Icon(Icons.swap_horiz, color: Colors.white, size: 18.sp),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


  Widget _buildSettingItem(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(bottom: 20.h),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: const Color(0xFFFF6B35),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(icon, color: Colors.white, size: 20.sp),
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.grey[600], size: 16.sp),
          ],
        ),
      ),
    );
  }
}
