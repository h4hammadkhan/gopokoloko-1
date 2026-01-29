import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/auth/login_screen.dart';
import 'package:gopokoloko/services/notification/notification-service.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/widgets/buttons.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  FireBaseNotificationServices notificationServices =
      FireBaseNotificationServices();
  int buttonIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 466.h,
              width: Get.width,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(50),
                  bottomRight: Radius.circular(50),
                ),
                child: Image.asset(
                  "assets/images/pexels-josh-sorenson-976866.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
            39.h.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.w),
              child: Column(
                children: [
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: 'Welcome ',
                      style: GoogleFonts.poppins(
                          fontSize: 35.sp,
                          color: themeColor,
                          fontWeight: FontWeight.bold),
                      children: <TextSpan>[
                        TextSpan(
                            text: 'To \nGopokoloko',
                            style: TextStyle(
                                fontSize: 35.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  11.h.verticalSpace,
                  Text(
                    textAlign: TextAlign.center,
                    'Discover and book amazing events tailored just for you. Let the adventure begin!',
                    style: GoogleFonts.poppins(
                        fontSize: 16.sp,
                        color: blackColor,
                        fontWeight: FontWeight.w300),
                  ),
                ],
              ),
            ),
            28.h.verticalSpace,
            GestureDetector(
              onTap: () {
                setState(() {
                  buttonIndex = 0;
                  flow = 1;
                });
                if (GlobalVaribles.deviceToken.isEmpty) {
                  notificationServices.getDeviceToken();
                }
                // Utils.dialogSpinkit(context: context);
                Timer(const Duration(milliseconds: 500),
                    () => Get.to(() => const LoginScreen()));
              },
              child: SizedBox(
                width: 186.w,
                height: 50.h,
                child: buttonIndex == 0
                    ? const Button1(
                        title: "User",
                      )
                    : const Button2(title: "User"),
              ),
            ),
            8.h.verticalSpace,
            GestureDetector(
              onTap: () {
                setState(() {
                  buttonIndex = 1;
                  flow = 2;
                  if (GlobalVaribles.deviceToken.isEmpty) {
                    notificationServices.getDeviceToken();
                  }
                  Timer(const Duration(milliseconds: 500),
                      () => Get.to(() => const LoginScreen()));
                });
              },
              child: SizedBox(
                  width: 186.w,
                  height: 50.h,
                  child: buttonIndex == 1
                      ? const Button1(
                          title: "Vendor",
                        )
                      : const Button2(title: "Vendor")),
            ),
            8.h.verticalSpace,
            // GestureDetector(
            //   onTap: () {
            //     setState(() {
            //       buttonIndex = 2;
            //       flow = 3;
            //       Timer(const Duration(milliseconds: 500), () => Get.to(() => const LoginScreen()));
            //     });
            //   },
            //   child: SizedBox(
            //       width: 186.w,
            //       height: 50.h,
            //       child: buttonIndex == 2
            //           ? const Button1(
            //               title: "Service Provider",
            //             )
            //           : const Button2(
            //               title: "Service Provider",
            //             )),
            // ),
            30.verticalSpace,
          ],
        ),
      ),
    );
  }
}
