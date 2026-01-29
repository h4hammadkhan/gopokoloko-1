import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';

import '../../staticData/push_notification_screen.dart';

class UserNotificationScreen extends StatefulWidget {
  const UserNotificationScreen({super.key});

  @override
  State<UserNotificationScreen> createState() => _UserNotificationScreenState();
}

class _UserNotificationScreenState extends State<UserNotificationScreen> {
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
            "Notifications",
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
                      )
                    ]),
              );
            },
          ),
        ));
  }
}
