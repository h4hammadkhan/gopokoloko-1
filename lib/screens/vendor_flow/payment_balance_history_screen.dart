import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/utils/common_methods.dart';

class PaymentBalanceHistory extends StatefulWidget {
  const PaymentBalanceHistory({super.key});

  @override
  State<PaymentBalanceHistory> createState() => _PaymentBalanceHistoryState();
}

class _PaymentBalanceHistoryState extends State<PaymentBalanceHistory> {
  bool method1 = false;
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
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
          'Payment History',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: bold),
        ),
      ),
      body: Container(
        color: whiteColor,
        height: Get.height,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Your Balance",
                  style: TextStyle(
                      fontSize: 16.sp,
                      color: darktextColor,
                      fontWeight: medium),
                ),
                Text(
                  "\$250",
                  style: TextStyle(
                      fontSize: 22.sp, color: themeColor, fontWeight: bold),
                )
              ],
            ),
            20.h.verticalSpace,
            GestureDetector(
              onTap: () {
                setState(() {
                  method1 = !method1;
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
                                    "assets/images/Group 917.svg",
                                    fit: BoxFit.scaleDown,
                                    height: 24.h,
                                    width: 31.w,
                                  ),
                                  20.h.horizontalSpace,
                                  Text(
                                    "Bank of America",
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
                            width: 20.w,
                            height: 20.h,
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
                                size: 10,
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
            40.h.verticalSpace,
            Text(
              "Enter the amount of Transfer",
              style: GoogleFonts.poppins(
                fontWeight: regular,
                fontSize: 16.sp,
                color: darktextColor,
              ),
            ),
            20.h.verticalSpace,
            SizedBox(
              child: TextFormField(
                textAlign: TextAlign.center,
                cursorColor: mgrey,
                // controller: widget.inputController,

                keyboardType: TextInputType.number,
                style: GoogleFonts.lato(
                    fontSize: 40.sp,
                    color: themeColor,
                    fontWeight: FontWeight.w400),
                decoration: InputDecoration(
                  // prefixIcon: Icon(Icons.email),
                  filled: true,
                  fillColor: Colors.white,

                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "\$",
                      style: TextStyle(
                        fontSize: 40.sp,
                        color: themeColor,
                      ),
                    ),
                  ),
                  hintStyle: TextStyle(
                      color: Colors.grey.withAlpha((0.75 * 255).round()),
                      fontFamily: 'Poppins',
                      fontSize: 14.sp),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(color: themeColor, width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: mgrey, width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(color: themeColor, width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                        color: mgrey.withAlpha((0.3 * 255).round()),
                        width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                  ),
                ),
              ),
            ),
            24.h.verticalSpace,
            GestureDetector(
              onTap: () {
                transferSuccessDialog(context);
              },
              child: Center(
                child: SizedBox(
                  height: 50.h,
                  width: 295.w,
                  child: const Button1(title: "Transfer"),
                ),
              ),
            )
          ]),
        ),
      ),
    );
  }
}
