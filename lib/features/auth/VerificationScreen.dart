import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_agency/features/auth/login_screen.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../core/api_service.dart';

class VerificationScreen extends StatefulWidget {
  final String phoneNumber;
  const VerificationScreen({super.key, required this.phoneNumber});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  TextEditingController otpController = TextEditingController();
  late Timer _timer;
  int _start = 180; // 3 minutes

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _start = 180;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        _timer.cancel();
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  String get timerText {
    int minutes = _start ~/ 60;
    int seconds = _start % 60;
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    _timer.cancel();
    // otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black, size: 24.sp),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            Text(
              "Verification Code",
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              "We have sent the code verification to your number ${widget.phoneNumber}",
              style: TextStyle(fontSize: 14.sp, color: Colors.grey),
            ),
            SizedBox(height: 24.h),

            // OTP Input
            PinCodeTextField(
              appContext: context,
              length: 4,
              controller: otpController,
              keyboardType: TextInputType.number,
              animationType: AnimationType.fade,
              cursorColor: Colors.black, // <-- change cursor to black
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(12.r),
                fieldHeight: 50.h,
                fieldWidth: 55.w,
                activeFillColor: Colors.grey.shade100,
                selectedFillColor: Colors.grey.shade100,
                inactiveFillColor: Colors.grey.shade100,
                inactiveColor: Colors.grey.shade300,
                selectedColor: Colors.orange,
                activeColor: Colors.orange,
              ),
              enableActiveFill: true,
              onChanged: (value) {},
            ),

            SizedBox(height: 16.h),

            // Timer
            Center(
              child: Text(
                timerText,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),

            SizedBox(height: 24.h),

            // Submit Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                // onPressed: () {
                //   // TODO: Handle OTP verification
                //   debugPrint("Entered OTP: ${otpController.text}");
                // },
                // onPressed: () {
                //   // Navigate to OTP verification screen
                //   Navigator.pushReplacement(
                //     context,
                //     MaterialPageRoute(builder: (_) => const LoginScreen()),
                //   );
                // },
                onPressed: () async {
                  final otp = otpController.text.trim();
                  if (otp.isEmpty || otp.length != 4) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please enter a valid 4-digit OTP")),
                    );
                    return;
                  }

                  // Show loader
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => const Center(child: CircularProgressIndicator()),
                  );

                  final result = await ApiService.verifyOtp(
                    mobile: widget.phoneNumber,
                    otp: otp,
                  );

                  Navigator.pop(context); // Close loader

                  if (result["success"]) {
                    // ✅ Success SnackBar - Green
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(result["message"] ?? "OTP verified successfully"),
                        backgroundColor: Colors.green,
                      ),
                    );

                    // ✅ Navigate to login screen after success
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  } else {
                    // ❌ Failure SnackBar - Red
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(result["message"] ?? "OTP verification failed"),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.r),
                  ),
                ),
                child: Text(
                  "Submit",
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Resend
            Center(
              child: GestureDetector(
                onTap: () {
                  if (_start == 0) {
                    startTimer();
                  }
                },
                child: Text.rich(
                  TextSpan(
                    text: "Didn't receive the code? ",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                    children: [
                      TextSpan(
                        text: "Resend",
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: _start == 0 ? Colors.orange : Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
