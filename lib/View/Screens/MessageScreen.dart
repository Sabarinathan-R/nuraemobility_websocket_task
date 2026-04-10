import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nuraetask/Controllers/MessageController.dart';
import 'package:nuraetask/Theme/Colors.dart';
import 'package:nuraetask/Theme/Fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nuraetask/Theme/appTheme.dart';
import 'package:nuraetask/View/Widgets/StatusBadge.dart';

class MessageScreen extends StatelessWidget {
  MessageScreen({super.key});

  final MessageController controller = Get.put(MessageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppTheme.iconAppBar(
        implyLeading: false,
        title: const Text('Nurae WebSocket Task'),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // List Section (Responses)
            Expanded(
              child: Obx(() {
                if (controller.logs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.feed_outlined,
                          size: 50.sp,
                          color: Colors.grey.shade300,
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          'Logs will appear here',
                          style: AppTextStyles.label.withColor(
                            Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  controller: controller.scrollController,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(vertical: 10.h),
                  itemCount: controller.logs.length,
                  itemBuilder: (context, index) {
                    return LogItem(logText: controller.logs[index]);
                  },
                );
              }),
            ),

            SizedBox(height: 15.h),

            Container(
              padding: EdgeInsets.fromLTRB(20.w, 30.h, 20.w, 20.h),
              decoration: const BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0C000000),
                    blurRadius: 15,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    'Server Health & Ping',
                    style: AppTextStyles.title.copyWith(fontSize: 22.sp),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    'Instantly monitor live WebSocket feeds and API recovery states seamlessly.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.withColor(Colors.grey.shade600),
                  ),
                  SizedBox(height: 25.h),
                  Obx(
                    () => InkWell(
                      onTap: controller.isRunning.value
                          ? null
                          : controller.runTask,
                      borderRadius: BorderRadius.circular(15.r),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: double.infinity,
                        height: 55.h,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: controller.isRunning.value
                                ? [Colors.grey.shade400, Colors.grey.shade500]
                                : [kPrimaryColor, const Color(0xFF1E88E5)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(15.r),
                          boxShadow: controller.isRunning.value
                              ? []
                              : [
                                  BoxShadow(
                                    color: kPrimaryColor.withOpacity(0.3),
                                    blurRadius: 10,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                        ),
                        child: Center(
                          child: controller.isRunning.value
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 20.sp,
                                      height: 20.sp,
                                      child: const CircularProgressIndicator(
                                        color: whiteColor,
                                        strokeWidth: 2.5,
                                      ),
                                    ),
                                    SizedBox(width: 10.w),
                                    Text(
                                      'Processing Data...',
                                      style: AppTextStyles.subHeading.withColor(
                                        whiteColor,
                                      ),
                                    ),
                                  ],
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.play_arrow_rounded,
                                      color: whiteColor,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      'Execute Test Run',
                                      style: AppTextStyles.subHeading.withColor(
                                        whiteColor,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LogItem extends StatelessWidget {
  final String logText;

  const LogItem({required this.logText});

  @override
  Widget build(BuildContext context) {
    // bool isReceived = logText.startsWith('Received');
    bool isStatus =
        logText.startsWith('---') ||
        logText.startsWith('Waiting') ||
        logText.startsWith('POST') ||
        logText.startsWith('Connecting') ||
        logText.startsWith('Sending') ||
        logText.startsWith('Server messages') ||
        logText.startsWith('Some') ||
        logText.startsWith('Successfully');
    bool isWarning =
        logText.contains('Exception') ||
        logText.contains('Failed') ||
        logText.contains('Warning');

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 6.h),
      child: isStatus
          ? StatusBadge(text: logText)
          : Container(
              padding: EdgeInsets.all(15.r),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.circular(12.r),
                border: Border(
                  left: BorderSide(
                    color: isWarning
                        ? Colors.redAccent
                        : const Color(0xFF42A5F5),
                    width: 4.w,
                  ),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x08000000),
                    blurRadius: 8,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isWarning
                        ? Icons.error_outline
                        : Icons.check_circle_outline,
                    color: isWarning
                        ? Colors.redAccent
                        : const Color(0xFF42A5F5),
                    size: 20.sp,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      logText,
                      style: AppTextStyles.monospace.copyWith(
                        color: Colors.grey.shade800,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
