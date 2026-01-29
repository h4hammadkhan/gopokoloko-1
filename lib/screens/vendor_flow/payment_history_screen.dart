import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/staticData/upcoming_events_cart.dart';
import 'package:gopokoloko/screens/vendor_flow/payment_history_select.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/onpress_widget.dart';

class PaymentHistoryScreen extends StatefulWidget {
  const PaymentHistoryScreen({super.key});

  @override
  State<PaymentHistoryScreen> createState() => _PaymentHistoryScreenState();
}

class _PaymentHistoryScreenState extends State<PaymentHistoryScreen> {
  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  bool fristScreen = true;
  bool secondScreen = false;
  bool thirdScreen = false;

  void showFirstScreen() {
    setState(() {
      fristScreen = true;
      secondScreen = false;
      thirdScreen = false;
    });
  }

  void showSecondScreen() {
    setState(() {
      fristScreen = false;
      secondScreen = true;
      thirdScreen = false;
    });
  }

  void showThirdScreen() {
    setState(() {
      fristScreen = false;
      secondScreen = false;
      thirdScreen = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        leading: const GetBack(
          child: Icon(
            Icons.arrow_back_rounded,
            color: mgrey,
          ),
        ),
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          'Payment History',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          SizedBox(
            height: Get.height,
            width: Get.width,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  30.h.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Your Balance",
                          style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: medium,
                              color: darktextColor),
                        ),
                        Text(
                          "\$250.00",
                          style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: bold,
                              color: themeColor),
                        ),
                      ],
                    ),
                  ),
                  22.h.verticalSpace,
                  SizedBox(
                    height: 50.h,
                    width: 295.w,
                    child: OnPress(
                        onTap: () {
                          Get.to(() => SelectPaymentHistory());
                        },
                        child: Button1(title: "Transfer")),
                  )
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: Colors.grey.withAlpha((0.5 * 255).round()),
                        blurRadius: 24,
                        spreadRadius: 0,
                        offset: const Offset(0, -4))
                  ],
                  color: whiteColor,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(50.r),
                      topRight: Radius.circular(50.r))),
              width: Get.width,
              height: MediaQuery.of(context).size.height * 0.7,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 0.h, horizontal: 0),
                child: Column(children: [
                  30.h.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Row(
                      children: [
                        Text(
                          "Transaction History",
                          style: TextStyle(
                              fontSize: 18.sp,
                              fontWeight: bold,
                              color: darktextColor),
                        ),
                      ],
                    ),
                  ),
                  18.h.verticalSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30.w),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            showFirstScreen();
                          },
                          child: Container(
                            width: 110.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                                border: fristScreen
                                    ? null
                                    : Border.all(width: 1, color: mborderColor),
                                boxShadow: fristScreen
                                    ? [
                                        BoxShadow(
                                          color: themeColor
                                              .withAlpha((0.2 * 255).round()),
                                          offset: const Offset(
                                            5.0,
                                            5.0,
                                          ),
                                          blurRadius: 15.0,
                                          spreadRadius: 1.0,
                                        ), //BoxShadow
                                        //BoxShadow
                                      ]
                                    : [],
                                color: fristScreen ? themeColor : whiteColor,
                                borderRadius: BorderRadius.circular(100.r)),
                            child: Center(
                              child: Text(
                                "All",
                                style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    color: fristScreen ? mwhite : blackColor,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            showSecondScreen();
                          },
                          child: Container(
                            width: 110.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                                border: secondScreen
                                    ? null
                                    : Border.all(width: 1, color: mborderColor),
                                boxShadow: secondScreen
                                    ? [
                                        BoxShadow(
                                          color: themeColor
                                              .withAlpha((0.2 * 255).round()),
                                          offset: const Offset(
                                            5.0,
                                            5.0,
                                          ),
                                          blurRadius: 15.0,
                                          spreadRadius: 1.0,
                                        ), //BoxShadow
                                        //BoxShadow
                                      ]
                                    : [],
                                color: secondScreen ? themeColor : whiteColor,
                                borderRadius: BorderRadius.circular(100.r)),
                            child: Center(
                              child: Text(
                                "Credit",
                                style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    color: secondScreen ? mwhite : blackColor,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            showThirdScreen();
                          },
                          child: Container(
                            width: 110.w,
                            height: 50.h,
                            decoration: BoxDecoration(
                                border: thirdScreen
                                    ? null
                                    : Border.all(width: 1, color: mborderColor),
                                boxShadow: thirdScreen
                                    ? [
                                        BoxShadow(
                                          color: themeColor
                                              .withAlpha((0.2 * 255).round()),
                                          offset: const Offset(
                                            5.0,
                                            5.0,
                                          ),
                                          blurRadius: 15.0,
                                          spreadRadius: 1.0,
                                        ), //BoxShadow
                                        //BoxShadow
                                      ]
                                    : [],
                                color: thirdScreen ? themeColor : whiteColor,
                                borderRadius: BorderRadius.circular(100.r)),
                            child: Center(
                              child: Text(
                                "Debit",
                                style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    color: thirdScreen ? mwhite : blackColor,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  20.h.verticalSpace,
                  Visibility(
                    visible: fristScreen,
                    child: Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        clipBehavior: Clip.hardEdge,
                        itemCount: upComingList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.all(25.r),
                            margin: EdgeInsets.only(
                                top: 20.h, left: 30.w, right: 30.w),
                            width: 288.w,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    width: 1,
                                    color:
                                        mblue.withAlpha((0.5 * 255).round())),
                                borderRadius: BorderRadius.circular(30.r),
                                color: whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: grayColor
                                        .withAlpha((0.4 * 255).round()),

                                    blurRadius: 12,
                                    offset: const Offset(
                                        4, 0), // changes position of shadow
                                  )
                                ]),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: Colors.transparent,
                                        radius: 35.r,
                                        child: Image.asset(
                                          "assets/images/Ellipse 121.png",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      29.w.horizontalSpace,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "John Doe",
                                            style: TextStyle(
                                              fontSize: 17.sp,
                                              fontWeight: semiBold,
                                              color: themeColor,
                                            ),
                                          ),
                                          Text(
                                            "abc123@gmail.com",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: regular,
                                              color: grayColor,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  15.h.verticalSpace,
                                  Divider(
                                    color: grayColor
                                        .withAlpha((0.2 * 255).round()),
                                  ),
                                  15.h.verticalSpace,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        height: 78.h,
                                        width: 78.w,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: whiteColor,
                                            boxShadow: [
                                              BoxShadow(
                                                color: grayColor.withAlpha(
                                                    (0.4 * 255).round()),

                                                blurRadius: 8,
                                                offset: const Offset(2,
                                                    4), // changes position of shadow
                                              )
                                            ]),
                                        child: Center(
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "06",
                                                  style: TextStyle(
                                                    height: 0.8,
                                                    fontSize: 28.sp,
                                                    fontWeight: bold,
                                                    color: themeColor,
                                                  ),
                                                ),
                                                Text(
                                                  "Tickets",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    fontWeight: regular,
                                                    color: darktextColor,
                                                  ),
                                                ),
                                              ]),
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "5th June, 2023 - 09:30 PM",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              fontWeight: regular,
                                              color: grayColor,
                                            ),
                                          ),
                                          Text(
                                            "Dancing Competition",
                                            style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight: semiBold,
                                              color: themeColor,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                  "assets/images/Icon material-location-on.svg"),
                                              7.w.horizontalSpace,
                                              Text(
                                                "Abc, England, 12345",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: regular,
                                                  color:
                                                      const Color(0xff03071D),
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                ]),
                          );
                        },
                      ),
                    ),
                  ),
                  Visibility(
                    visible: secondScreen,
                    child: Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        clipBehavior: Clip.hardEdge,
                        itemCount: upComingList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.all(25.r),
                            margin: EdgeInsets.only(
                                top: 20.h, left: 30.w, right: 30.w),
                            width: 288.w,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    width: 1,
                                    color:
                                        mblue.withAlpha((0.5 * 255).round())),
                                borderRadius: BorderRadius.circular(30.r),
                                color: whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: grayColor
                                        .withAlpha((0.4 * 255).round()),

                                    blurRadius: 12,
                                    offset: const Offset(
                                        4, 0), // changes position of shadow
                                  )
                                ]),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: Colors.transparent,
                                        radius: 35.r,
                                        child: Image.asset(
                                          "assets/images/Ellipse 121.png",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      29.w.horizontalSpace,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "John Doe",
                                            style: TextStyle(
                                              fontSize: 17.sp,
                                              fontWeight: semiBold,
                                              color: themeColor,
                                            ),
                                          ),
                                          Text(
                                            "abc123@gmail.com",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: regular,
                                              color: grayColor,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  15.h.verticalSpace,
                                  Divider(
                                    color: grayColor
                                        .withAlpha((0.2 * 255).round()),
                                  ),
                                  15.h.verticalSpace,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        height: 78.h,
                                        width: 78.w,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: whiteColor,
                                            boxShadow: [
                                              BoxShadow(
                                                color: grayColor.withAlpha(
                                                    (0.4 * 255).round()),

                                                blurRadius: 8,
                                                offset: const Offset(2,
                                                    4), // changes position of shadow
                                              )
                                            ]),
                                        child: Center(
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "06",
                                                  style: TextStyle(
                                                    height: 0.8,
                                                    fontSize: 28.sp,
                                                    fontWeight: bold,
                                                    color: themeColor,
                                                  ),
                                                ),
                                                Text(
                                                  "Tickets",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    fontWeight: regular,
                                                    color: darktextColor,
                                                  ),
                                                ),
                                              ]),
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "5th June, 2023 - 09:30 PM",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              fontWeight: regular,
                                              color: grayColor,
                                            ),
                                          ),
                                          Text(
                                            "Dancing Competition",
                                            style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight: semiBold,
                                              color: themeColor,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                  "assets/images/Icon material-location-on.svg"),
                                              7.w.horizontalSpace,
                                              Text(
                                                "Abc, England, 12345",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: regular,
                                                  color:
                                                      const Color(0xff03071D),
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                ]),
                          );
                        },
                      ),
                    ),
                  ),
                  Visibility(
                    visible: thirdScreen,
                    child: Expanded(
                      child: ListView.builder(
                        padding: EdgeInsets.zero,
                        clipBehavior: Clip.hardEdge,
                        itemCount: upComingList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Container(
                            padding: EdgeInsets.all(25.r),
                            margin: EdgeInsets.only(
                                top: 20.h, left: 30.w, right: 30.w),
                            width: 288.w,
                            decoration: BoxDecoration(
                                border: Border.all(
                                    width: 1,
                                    color:
                                        mblue.withAlpha((0.5 * 255).round())),
                                borderRadius: BorderRadius.circular(30.r),
                                color: whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: grayColor
                                        .withAlpha((0.4 * 255).round()),

                                    blurRadius: 12,
                                    offset: const Offset(
                                        4, 0), // changes position of shadow
                                  )
                                ]),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: Colors.transparent,
                                        radius: 35.r,
                                        child: Image.asset(
                                          "assets/images/Ellipse 121.png",
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      29.w.horizontalSpace,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "John Doe",
                                            style: TextStyle(
                                              fontSize: 17.sp,
                                              fontWeight: semiBold,
                                              color: themeColor,
                                            ),
                                          ),
                                          Text(
                                            "abc123@gmail.com",
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: regular,
                                              color: grayColor,
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  15.h.verticalSpace,
                                  Divider(
                                    color: grayColor
                                        .withAlpha((0.2 * 255).round()),
                                  ),
                                  15.h.verticalSpace,
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        height: 78.h,
                                        width: 78.w,
                                        decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: whiteColor,
                                            boxShadow: [
                                              BoxShadow(
                                                color: grayColor.withAlpha(
                                                    (0.4 * 255).round()),

                                                blurRadius: 8,
                                                offset: const Offset(2,
                                                    4), // changes position of shadow
                                              )
                                            ]),
                                        child: Center(
                                          child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  "06",
                                                  style: TextStyle(
                                                    height: 0.8,
                                                    fontSize: 28.sp,
                                                    fontWeight: bold,
                                                    color: themeColor,
                                                  ),
                                                ),
                                                Text(
                                                  "Tickets",
                                                  style: TextStyle(
                                                    fontSize: 12.sp,
                                                    fontWeight: regular,
                                                    color: darktextColor,
                                                  ),
                                                ),
                                              ]),
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "5th June, 2023 - 09:30 PM",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              fontWeight: regular,
                                              color: grayColor,
                                            ),
                                          ),
                                          Text(
                                            "Dancing Competition",
                                            style: TextStyle(
                                              fontSize: 18.sp,
                                              fontWeight: semiBold,
                                              color: themeColor,
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              SvgPicture.asset(
                                                  "assets/images/Icon material-location-on.svg"),
                                              7.w.horizontalSpace,
                                              Text(
                                                "Abc, England, 12345",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: regular,
                                                  color:
                                                      const Color(0xff03071D),
                                                ),
                                              )
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  )
                                ]),
                          );
                        },
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
