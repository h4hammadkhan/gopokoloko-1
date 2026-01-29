import 'package:gopokoloko/utils/common_methods.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  bool method1 = false;
  bool method2 = false;
  bool method3 = false;
  bool method4 = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const GetBack(
          child: Icon(
            Icons.arrow_back_rounded,
            color: mgrey,
          ),
        ),
        centerTitle: true,
        title: Text(
          textAlign: TextAlign.center,
          'Payment Method',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            14.h.verticalSpace,
            GestureDetector(
              onTap: () {
                setState(() {
                  method1 = !method1;
                  method3 = false;
                  method2 = false;
                  method4 = false;
                });
              },
              child: Container(
                width: Get.width,
                padding: EdgeInsets.symmetric(horizontal: 13.w),
                decoration: BoxDecoration(
                    border: Border.all(
                        width: 1, color: method1 ? mblue : const Color(
                            // ignore: use_full_hex_values_for_flutter_colors
                            0xff1B76A933) //                   <--- border width here
                        ),
                    boxShadow: [
                      method1
                          ? BoxShadow(
                              color: Colors.grey.withAlpha((0.5 * 255).round()),

                              blurRadius: 20,
                              offset: const Offset(
                                  0, 10), // changes position of shadow
                            )
                          : BoxShadow(
                              color: Colors.grey.withAlpha((0.2 * 255).round()),

                              blurRadius: 2,
                              offset: const Offset(
                                  0, 0), // changes position of shadow
                            ),
                    ],
                    borderRadius: BorderRadius.circular(100.r),
                    color: Colors.white),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 15.h),
                        child: Column(
                          children: [
                            Center(
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    "assets/icons/Icon metro-apple.svg",
                                    fit: BoxFit.scaleDown,
                                    height: 24.h,
                                    width: 31.w,
                                  ),
                                  20.h.horizontalSpace,
                                  Text(
                                    "Apple Pay",
                                    style: GoogleFonts.poppins(
                                      fontWeight: medium,
                                      fontSize: 16.sp,
                                      color: method1
                                          ? mgrey
                                          : const Color(0xffB7B7B7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 17.w,
                            height: 17.h,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    width: 2.w,
                                    color: method1
                                        ? themeColor
                                        : const Color(0xffBFBFBF))),
                            child: Center(
                              child: Icon(
                                Icons.circle,
                                size: 8.5.r,
                                color:
                                    method1 ? themeColor : Colors.transparent,
                              ),
                            ),
                          ),
                        ],
                      )
                    ]),
              ),
            ),
            14.h.verticalSpace,
            GestureDetector(
              onTap: () {
                setState(() {
                  method2 = !method2;
                  method3 = false;
                  method1 = false;
                  method4 = false;
                });
              },
              child: Container(
                width: Get.width,
                padding: EdgeInsets.symmetric(horizontal: 13.w),
                decoration: BoxDecoration(
                    border: Border.all(
                        width: 1, color: method2 ? mblue : const Color(
                            // ignore: use_full_hex_values_for_flutter_colors
                            0xff1B76A933) //                   <--- border width here
                        ),
                    boxShadow: [
                      method2
                          ? BoxShadow(
                              color: Colors.grey.withAlpha((0.5 * 255).round()),

                              blurRadius: 20,
                              offset: const Offset(
                                  0, 10), // changes position of shadow
                            )
                          : BoxShadow(
                              color: Colors.grey.withAlpha((0.2 * 255).round()),

                              blurRadius: 2,
                              offset: const Offset(
                                  0, 0), // changes position of shadow
                            ),
                    ],
                    borderRadius: BorderRadius.circular(100.r),
                    color: Colors.white),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 15.h),
                        child: Column(
                          children: [
                            Center(
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    "assets/icons/Group 2114.svg",
                                    fit: BoxFit.scaleDown,
                                    height: 24.h,
                                    width: 31.w,
                                  ),
                                  20.h.horizontalSpace,
                                  Text(
                                    "Google Pay",
                                    style: GoogleFonts.poppins(
                                      fontWeight: medium,
                                      fontSize: 16.sp,
                                      color: method2
                                          ? mgrey
                                          : const Color(0xffB7B7B7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 17.w,
                            height: 17.h,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    width: 2.w,
                                    color: method2
                                        ? themeColor
                                        : const Color(0xffBFBFBF))),
                            child: Center(
                              child: Icon(
                                Icons.circle,
                                size: 8.5.r,
                                color:
                                    method2 ? themeColor : Colors.transparent,
                              ),
                            ),
                          ),
                        ],
                      )
                    ]),
              ),
            ),
            14.h.verticalSpace,
            GestureDetector(
              onTap: () {
                setState(() {
                  method3 = !method3;
                  method1 = false;
                  method2 = false;
                  method4 = false;
                });
              },
              child: Container(
                width: Get.width,
                padding: EdgeInsets.symmetric(horizontal: 13.w),
                decoration: BoxDecoration(
                    border: Border.all(
                        width: 1, color: method3 ? mblue : const Color(
                            // ignore: use_full_hex_values_for_flutter_colors
                            0xff1B76A933) //                   <--- border width here
                        ),
                    boxShadow: [
                      method3
                          ? BoxShadow(
                              color: Colors.grey.withAlpha((0.5 * 255).round()),

                              blurRadius: 20,
                              offset: const Offset(
                                  0, 10), // changes position of shadow
                            )
                          : BoxShadow(
                              color: Colors.grey.withAlpha((0.2 * 255).round()),

                              blurRadius: 2,
                              offset: const Offset(
                                  0, 0), // changes position of shadow
                            ),
                    ],
                    borderRadius: BorderRadius.circular(100.r),
                    color: Colors.white),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 15.h),
                        child: Column(
                          children: [
                            Center(
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    "assets/icons/Group 2115.svg",
                                    fit: BoxFit.scaleDown,
                                    height: 24.h,
                                    width: 31.w,
                                  ),
                                  20.h.horizontalSpace,
                                  Text(
                                    "Paypal",
                                    style: GoogleFonts.poppins(
                                      fontWeight: medium,
                                      fontSize: 16.sp,
                                      color: method3
                                          ? mgrey
                                          : const Color(0xffB7B7B7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 17.w,
                            height: 17.h,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    width: 2.w,
                                    color: method3
                                        ? themeColor
                                        : const Color(0xffBFBFBF))),
                            child: Center(
                              child: Icon(
                                Icons.circle,
                                size: 8.5.r,
                                color:
                                    method3 ? themeColor : Colors.transparent,
                              ),
                            ),
                          ),
                        ],
                      )
                    ]),
              ),
            ),
            14.h.verticalSpace,
            GestureDetector(
              onTap: () {
                setState(() {
                  method3 = false;
                  method1 = false;
                  method2 = false;
                  method4 = !method4;
                });
              },
              child: Container(
                width: Get.width,
                padding: EdgeInsets.symmetric(horizontal: 13.w),
                decoration: BoxDecoration(
                    border: Border.all(
                        width: 1, color: method4 ? mblue : const Color(
                            // ignore: use_full_hex_values_for_flutter_colors
                            0xff1B76A933) //                   <--- border width here
                        ),
                    boxShadow: [
                      method4
                          ? BoxShadow(
                              color: Colors.grey.withAlpha((0.5 * 255).round()),

                              blurRadius: 20,
                              offset: const Offset(
                                  0, 10), // changes position of shadow
                            )
                          : BoxShadow(
                              color: Colors.grey.withAlpha((0.2 * 255).round()),

                              blurRadius: 2,
                              offset: const Offset(
                                  0, 0), // changes position of shadow
                            ),
                    ],
                    borderRadius: BorderRadius.circular(100.r),
                    color: Colors.white),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 15.h),
                        child: Column(
                          children: [
                            Center(
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    "assets/icons/Group 2116.svg",
                                    fit: BoxFit.scaleDown,
                                    height: 24.h,
                                    width: 31.w,
                                  ),
                                  20.h.horizontalSpace,
                                  Text(
                                    "**** **** **** 4569",
                                    style: GoogleFonts.poppins(
                                      fontWeight: medium,
                                      fontSize: 16.sp,
                                      color: method4
                                          ? mgrey
                                          : const Color(0xffB7B7B7),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 17.w,
                            height: 17.h,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    width: 2.w,
                                    color: method4
                                        ? themeColor
                                        : const Color(0xffBFBFBF))),
                            child: Center(
                              child: Icon(
                                Icons.circle,
                                size: 8.5.r,
                                color:
                                    method4 ? themeColor : Colors.transparent,
                              ),
                            ),
                          ),
                        ],
                      )
                    ]),
              ),
            ),
            20.h.verticalSpace,
            GestureDetector(
              onTap: () {
                addNewCardDialog(context);
              },
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(
                    Icons.add_box_rounded,
                    color: themeColor,
                  ),
                  Text(
                    "Add Card",
                    style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: mgrey,
                        fontWeight: medium),
                  ),
                ],
              ),
            ),
            30.h.verticalSpace,
            GestureDetector(
              onTap: () async {
                await paymentSuccessDialog(context);
                Get.close(3);
                // Get.offAll(() => const VendorHomeScreen());
              },
              child: Center(
                child: SizedBox(
                  height: 50.h,
                  width: 0.72.sw,
                  child: const Button1(title: "Pay Now"),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
