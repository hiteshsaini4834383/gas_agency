// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../bottom_navbar/bottom_nav_bar.dart';
// import 'forgot_password.dart';
// import 'login_controller.dart';
//
// class LoginScreen extends StatefulWidget {
//   const LoginScreen({Key? key}) : super(key: key);
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final LoginController controller = LoginController();
//   int selectedTab = 1; // 0 = Sign Up, 1 = Sign In
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white, // ✅ Set background to white
//       body: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: 40.h),
//             // Back button
//             GestureDetector(
//               onTap: () => Navigator.pop(context),
//               child: CircleAvatar(
//                 radius: 20.r,
//                 backgroundColor: Colors.grey.shade100,
//                 child: Icon(Icons.arrow_back, color: Colors.black, size: 20.sp),
//               ),
//             ),
//             SizedBox(height: 30.h),
//
//             // Title
//             Text(
//               "Customer Login",
//               style: TextStyle(
//                 fontSize: 22.sp,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 5.h),
//             Text(
//               "Get great experience with tracky",
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 color: Colors.grey,
//               ),
//             ),
//             SizedBox(height: 25.h),
//
//             // Toggle Tabs
//             Container(
//               height: 50.h,
//               width: double.infinity,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(30.r),
//                 color: Colors.grey.shade100,
//               ),
//               child: Row(
//                 children: [
//                   _buildTab("Sign Up", 0),
//                   _buildTab("Sign In", 1),
//                 ],
//               ),
//             ),
//             SizedBox(height: 30.h),
//
//             // Phone number
//             Text(
//               "Phone Number",
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 8.h),
//             TextField(
//               controller: controller.phoneController,
//               keyboardType: TextInputType.phone,
//               decoration: InputDecoration(
//                 hintText: "Enter your number",
//                 prefixIcon: Icon(Icons.phone, size: 20.sp),
//                 contentPadding: EdgeInsets.symmetric(vertical: 14.h),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//               ),
//             ),
//             SizedBox(height: 20.h),
//
//             // Password
//             Text(
//               "Password",
//               style: TextStyle(
//                 fontSize: 14.sp,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black,
//               ),
//             ),
//             SizedBox(height: 8.h),
//             TextField(
//               controller: controller.passwordController,
//               obscureText: true,
//               decoration: InputDecoration(
//                 hintText: "Enter your password",
//                 prefixIcon: Icon(Icons.lock, size: 20.sp),
//                 contentPadding: EdgeInsets.symmetric(vertical: 14.h),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10.r),
//                 ),
//               ),
//             ),
//             SizedBox(height: 30.h),
//
//             // Sign In button
//             // SizedBox(
//             //   width: double.infinity,
//             //   height: 55.h,
//             //   child: ElevatedButton(
//             //     onPressed: () => controller.signIn(),
//             //     style: ElevatedButton.styleFrom(
//             //       backgroundColor: Colors.deepOrange,
//             //       shape: RoundedRectangleBorder(
//             //         borderRadius: BorderRadius.circular(30.r),
//             //       ),
//             //     ),
//             //     child: Text(
//             //       "Sign In",
//             //       style: TextStyle(fontSize: 16.sp, color: Colors.white),
//             //     ),
//             //   ),
//             // ),
//             // Sign In button
//             SizedBox(
//               width: double.infinity,
//               height: 55.h,
//               child: ElevatedButton(
//                 // onPressed: () {
//                 //   controller.signIn(); // your login logic
//                 //
//                 //   // 👉 After successful login, navigate to BottomNavBar
//                 //   Navigator.pushReplacement(
//                 //     context,
//                 //     MaterialPageRoute(builder: (context) => const BottomNavBar()),
//                 //   );
//                 // },
//                 onPressed: () async {
//                   await controller.signIn(context);
//                 },
//
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.deepOrange,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30.r),
//                   ),
//                 ),
//                 child: Text(
//                   "Sign In",
//                   style: TextStyle(fontSize: 16.sp, color: Colors.white),
//                 ),
//               ),
//             ),
//
//             SizedBox(height: 20.h),
//
//             // Forgot password
//             Center(
//               child: GestureDetector(
//                 // onTap: () {
//                 //   debugPrint("Forgot password clicked");
//                 // },
//                 onTap: () {
//                   debugPrint("Forgot password clicked");
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
//                   );
//                 },
//
//                 child: Text(
//                   "Forgot Password",
//                   style: TextStyle(
//                     fontSize: 14.sp,
//                     color: Colors.deepOrange,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // Tab builder
//   Expanded _buildTab(String text, int index) {
//     bool isSelected = selectedTab == index;
//     return Expanded(
//       child: GestureDetector(
//         onTap: () => setState(() => selectedTab = index),
//         child: Container(
//           alignment: Alignment.center,
//           decoration: BoxDecoration(
//             color: isSelected ? Colors.white : Colors.transparent,
//             borderRadius: BorderRadius.circular(30.r),
//             boxShadow: isSelected
//                 ? [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.2),
//                 blurRadius: 8,
//                 offset: Offset(0, 2),
//               )
//             ]
//                 : [],
//           ),
//           child: Text(
//             text,
//             style: TextStyle(
//               fontSize: 15.sp,
//               fontWeight: FontWeight.w500,
//               color: isSelected ? Colors.black : Colors.grey,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../bottom_navbar/bottom_nav_bar.dart';
import 'forgot_password.dart';
import 'login_controller.dart';
import 'signup_screen.dart'; // ✅ added import for SignUpScreen

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final LoginController controller = LoginController();
  int selectedTab = 1; // 0 = Sign Up, 1 = Sign In

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SizedBox(height: 40.h),

              // Back button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: CircleAvatar(
                  radius: 20.r,
                  backgroundColor: Colors.grey.shade100,
                  child: Icon(Icons.arrow_back, color: Colors.black, size: 20.sp),
                ),
              ),
              SizedBox(height: 30.h),

              // Title
              Text(
                "Customer Login",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 5.h),
              Text(
                "Get great experience with tracky",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey,
                ),
              ),
              SizedBox(height: 25.h),

              // Toggle Tabs
              Container(
                height: 50.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.r),
                  color: Colors.grey.shade100,
                ),
                child: Row(
                  children: [
                    _buildTab("Sign Up", 0),
                    _buildTab("Sign In", 1),
                  ],
                ),
              ),
              SizedBox(height: 30.h),

              // Phone number
              Text(
                "Phone Number",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8.h),
              TextField(
                controller: controller.phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: "Enter your number",
                  prefixIcon: Icon(Icons.phone, size: 20.sp),
                  contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              // Password
              Text(
                "Password",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 8.h),
              TextField(
                controller: controller.passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Enter your password",
                  prefixIcon: Icon(Icons.lock, size: 20.sp),
                  contentPadding: EdgeInsets.symmetric(vertical: 14.h),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
              SizedBox(height: 30.h),

              // Sign In button
              SizedBox(
                width: double.infinity,
                height: 55.h,
                child: ElevatedButton(
                  onPressed: () async {
                    await controller.signIn(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                  child: Text(
                    "Sign In",
                    style: TextStyle(fontSize: 16.sp, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: 20.h),

              // Forgot password
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                    );
                  },
                  child: Text(
                    "Forgot Password",
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.deepOrange,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ Tab builder
  Expanded _buildTab(String text, int index) {
    bool isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedTab = index);
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) =>  SignUpScreen()),
            );
          }
        },
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(30.r),
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 2),
              )
            ]
                : [],
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.black : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
