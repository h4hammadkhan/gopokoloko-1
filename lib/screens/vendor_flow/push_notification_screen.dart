import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/onpress_widget.dart';

import '../../staticData/push_notification_screen.dart';
import 'create_notification_screen.dart';

class PushNotificationScreen extends StatefulWidget {
  const PushNotificationScreen({super.key});

  @override
  State<PushNotificationScreen> createState() => _PushNotificationScreenState();
}

class _PushNotificationScreenState extends State<PushNotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back)),
        centerTitle: true,
        title: Text(
          "Push Notifications",
          style: TextStyle(
              fontSize: 21.sp, fontWeight: bold, color: darktextColor),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w),
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: notificationList.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(top: 20.h),
              padding: EdgeInsets.all(20.r),
              height: 137.h,
              width: Get.width,
              decoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: mblue.withAlpha((0.5 * 255).round()),
                  ),
                  borderRadius: BorderRadius.circular(20.r)),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notificationList[index].title,
                      style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: medium,
                          color: themeColor),
                    ),
                    Text(
                      notificationList[index].insideText,
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: regular,
                          color: darktextColor),
                    ),
                  ]),
            );
          },
        ),
      ),
      floatingActionButton: OnPress(
        onTap: () {
          Get.to(() => CreateNotificationScreen());
        },
        child: Container(
          width: 80.w,
          height: 80.h,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: whiteColor,
              boxShadow: [
                BoxShadow(
                  color: grayColor.withAlpha((0.4 * 255).round()),

                  blurRadius: 8,
                  offset: const Offset(2, 4), // changes position of shadow
                )
              ]),
          child: SvgPicture.asset(
            "assets/icons/Group 11304.svg",
            width: 27.w,
            height: 29.h,
          ),
        ),
      ),
    );
  }
}
