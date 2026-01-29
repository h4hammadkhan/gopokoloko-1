import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';

class AfterTransfer extends StatefulWidget {
  const AfterTransfer({super.key});

  @override
  State<AfterTransfer> createState() => _AfterTransferState();
}

class _AfterTransferState extends State<AfterTransfer> {
  bool method1 = false;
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
          "Payment History",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(
              0xff03071D,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Your Balance",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xff03071D),
                    ),
                  ),
                  Text(
                    "\$250.00",
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: const Color(
                        0xffA30100,
                      ),
                    ),
                  )
                ],
              ),
            ),
            20.verticalSpace,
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
                                Image.asset(
                                  "assets/images/Stripe logo.png",
                                  fit: BoxFit.scaleDown,
                                  height: 25.h,
                                  width: 42.w,
                                ),
                                20.h.horizontalSpace,
                                Text(
                                  "Stripe",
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
                              color: method1 ? themeColor : Colors.transparent,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            30.verticalSpace,
            Text(
              "Add New Amount",
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: const Color(
                  0xff03071D,
                ),
              ),
            ),
            10.verticalSpace,
            Container(
              width: 373.w,
              height: 90.h,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(
                  Radius.circular(20.0),
                ),
                border: Border.all(
                  color: const Color(0xff19246A).withAlpha((0.2 * 255).round()),
                ),
              ),
              child: Center(
                child: Text(
                  "\$1250",
                  style: GoogleFonts.poppins(
                    fontSize: 40,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            25.verticalSpace,
            GestureDetector(
              onTap: () {
                showDialog(
                  barrierColor:
                      const Color(0xff667080).withAlpha((0.8 * 255).round()),
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      insetPadding: EdgeInsets.zero,
                      surfaceTintColor: Colors.white,
                      actions: [
                        SizedBox(
                          width: 0.65.sw,
                          child: Column(
                            children: [
                              26.verticalSpace,
                              Text(
                                'Amount has been transfer successfully.',
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  color: const Color(0xff03071D),
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              26.verticalSpace,
                              GestureDetector(
                                onTap: () {
                                  Get.close(5);
                                },
                                child: Container(
                                  height: 50,
                                  width: 295.w,
                                  decoration: BoxDecoration(
                                    color: const Color(0xffA30100),
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Go Back",
                                      style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 35),
                child: Container(
                  height: 50.h,
                  width: 295.w,
                  decoration: BoxDecoration(
                    color: const Color(0xffA30100),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Center(
                    child: Text(
                      "Transfer",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
