import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'about_app_controller.dart';

class AboutAppScreen extends StatelessWidget {
  AboutAppScreen({Key? key}) : super(key: key);

  final AboutAppController ctrl = Get.put(AboutAppController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "About App",
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),
      body: Obx(() {
        if (ctrl.isLoading.value) {
          return Center(
            child: SizedBox(
              height: 40.h,
              width: 40.h,
              child: CircularProgressIndicator(strokeWidth: 3.w),
            ),
          );
        }

        if (ctrl.aboutAppList.isEmpty) {
          return Center(
            child: Text(
              "No information found.",
              style: TextStyle(fontSize: 16.sp),
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          itemCount: ctrl.aboutAppList.length,
          itemBuilder: (context, index) {
            final item = ctrl.aboutAppList[index];
            return _AboutCard(
              title: item["title"] ?? "",
              content: item["content"] ?? "",
            );
          },
        );
      }),
    );
  }
}

class _AboutCard extends StatefulWidget {
  final String title;
  final String content;

  const _AboutCard({Key? key, required this.title, required this.content})
      : super(key: key);

  @override
  State<_AboutCard> createState() => _AboutCardState();
}

class _AboutCardState extends State<_AboutCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16.r),
          onTap: () => setState(() => isExpanded = !isExpanded),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: Colors.grey[600],
                      size: 24.sp,
                    ),
                  ],
                ),
                if (isExpanded) ...[
                  SizedBox(height: 12.h),
                  Text(
                    widget.content,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.grey[800],
                      height: 1.5.h,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
