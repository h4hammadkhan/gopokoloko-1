import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:gopokoloko/controllers/authControllers/logout_controller.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/screens/auth/signup_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/payment_history_screen.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';

Future<dynamic> rejectDialog(BuildContext context) {
  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: const <BoxShadow>[
                      BoxShadow(offset: Offset(0, 2), color: Color(0xff494546), blurRadius: 10) //blur radius of shadow
                    ],
                    borderRadius: BorderRadius.circular(20.r),
                    color: mwhite,
                  ),
                  width: 320.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      41.h.verticalSpace,
                      Center(
                        child: Text(
                          "Are you sure you\nwant to reject?",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: blackColor, fontFamily: 'Quicksand', fontSize: 16.sp, decoration: TextDecoration.none, fontWeight: FontWeight.w500),
                        ),
                      ),
                      30.h.verticalSpace,
                      Material(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 25.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: SizedBox(width: 124.w, height: 50.h, child: const Button2(title: "No"))),
                              GestureDetector(
                                  onTap: () {
                                    Get.close(2);
                                  },
                                  child: SizedBox(width: 124.w, height: 50.h, child: const Button1(title: "Yes")))
                            ],
                          ),
                        ),
                      ),
                      41.h.verticalSpace,
                    ],
                  ),
                ),
              ]);
            },
          ));
}

Future<dynamic> successDialog(BuildContext context) {
  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: const <BoxShadow>[
                      BoxShadow(offset: Offset(0, 2), color: Color(0xff494546), blurRadius: 10) //blur radius of shadow
                    ],
                    borderRadius: BorderRadius.circular(20.r),
                    color: mwhite,
                  ),
                  width: 320.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      41.h.verticalSpace,
                      Center(
                        child: Text(
                          "Success",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: themeColor, fontFamily: 'Quicksand', fontSize: 16.sp, decoration: TextDecoration.none, fontWeight: FontWeight.w500),
                        ),
                      ),
                      10.h.verticalSpace,
                      Center(
                        child: Text(
                          "You event has been shared\nto your social account",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: blackColor, fontFamily: 'Quicksand', fontSize: 16.sp, decoration: TextDecoration.none, fontWeight: FontWeight.w500),
                        ),
                      ),
                      41.h.verticalSpace,
                    ],
                  ),
                ),
              ]);
            },
          ));
}

Future<dynamic> addNewCardDialog(BuildContext context) {
  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Dialog(
                surfaceTintColor: mwhite,
                backgroundColor: mwhite,
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: SingleChildScrollView(
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r),
                                  color: mwhite,
                                ),
                                width: 0.9.sw,
                                child: Column(
                                  children: [
                                    Text(
                                      "Add New Card",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          color: themeColor, fontFamily: 'Quicksand', fontSize: 22.sp, decoration: TextDecoration.none, fontWeight: semiBold),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 22.w),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          48.h.verticalSpace,
                                          Text(
                                            'Card Holder',
                                            style: GoogleFonts.poppins(fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
                                          ),
                                          4.h.verticalSpace,
                                          const NormalTextField(text: "John Doe"),
                                          24.h.verticalSpace,
                                          Text(
                                            'Card Number',
                                            style: GoogleFonts.poppins(fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
                                          ),
                                          4.h.verticalSpace,
                                          const NormalTextField(text: "****** ****** ****** ******"),
                                          24.h.verticalSpace,
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Expiry Date',
                                                    style: GoogleFonts.poppins(fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
                                                  ),
                                                  4.h.verticalSpace,
                                                  SizedBox(width: 125.w, height: 80.h, child: const NormalTextField(text: "10 / 25")),
                                                ],
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'CVV',
                                                    style: GoogleFonts.poppins(fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
                                                  ),
                                                  4.h.verticalSpace,
                                                  SizedBox(width: 125.w, height: 80.h, child: const NormalTextField(text: "456")),
                                                ],
                                              )
                                            ],
                                          ),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Save card details',
                                                style: GoogleFonts.poppins(fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
                                              ),
                                              Transform.scale(
                                                alignment: Alignment.centerRight,
                                                scale: 0.6,
                                                child: CupertinoSwitch(
                                                  // This bool value toggles the switch.
                                                  value: isSwitched,
                                                  activeColor: themeColor,

                                                  onChanged: (bool? value) {
                                                    // This is called when the user toggles the switch.
                                                    setState(() {
                                                      isSwitched = value ?? false;
                                                    });
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              Navigator.pop(context);
                                            },
                                            child: SizedBox(
                                              height: 50.h,
                                              width: 0.75.sw,
                                              child: const Button1(title: "Add Card"),
                                            ),
                                          ),
                                          20.h.verticalSpace
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                right: 0,
                                child: InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: const Icon(
                                    Icons.close_rounded,
                                    color: mgrey,
                                    size: 35,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ]),
                  ),
                ),
              );
            },
          ));
}

Future<dynamic> paymentSuccessDialog(BuildContext context) {
  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: const <BoxShadow>[
                      BoxShadow(offset: Offset(0, 2), color: Color(0xff494546), blurRadius: 10) //blur radius of shadow
                    ],
                    borderRadius: BorderRadius.circular(20.r),
                    color: mwhite,
                  ),
                  width: 320.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      41.h.verticalSpace,
                      Center(
                        child: Text(
                          "Payment Success",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.quicksand(
                            fontSize: 16.sp,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.bold,
                            color: themeColor,
                          ),
                        ),
                      ),
                      10.h.verticalSpace,
                      Center(
                        child: Text(
                          "You have purchased ticket for\nLorem Ipsum Dolor 2023 Event",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.quicksand(
                            fontSize: 16.sp,
                            decoration: TextDecoration.none,
                            fontWeight: FontWeight.w500,
                            color: blackColor,
                          ),
                        ),
                      ),
                      41.h.verticalSpace,
                    ],
                  ),
                ),
              ]);
            },
          ));
}

Future<dynamic> messageSubmissionDialog(BuildContext context) {
  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Dialog(
                surfaceTintColor: mwhite,
                backgroundColor: mwhite,
                child: Padding(
                  padding: EdgeInsets.only(top: 20.w, right: 20.w),
                  child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.r),
                            color: mwhite,
                          ),
                          width: 320.w,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Icon(
                                      Icons.close_rounded,
                                      color: mgrey,
                                      size: 35,
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 20.w),
                                child: Column(
                                  children: [
                                    SvgPicture.asset("assets/images/Group 11486.svg"),
                                    41.h.verticalSpace,
                                    Center(
                                      child: Text(
                                        "Success",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: themeColor,
                                            fontFamily: 'Quicksand',
                                            fontSize: 16.sp,
                                            decoration: TextDecoration.none,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                    10.h.verticalSpace,
                                    Center(
                                      child: Text(
                                        "You message has \n",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: blackColor,
                                            fontFamily: 'Quicksand',
                                            fontSize: 16.sp,
                                            decoration: TextDecoration.none,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                    41.h.verticalSpace,
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ]),
                ),
              );
            },
          ));
}

Future<dynamic> addBankDialog(BuildContext context) {
  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Dialog(
                surfaceTintColor: mwhite,
                backgroundColor: mwhite,
                child: Padding(
                  padding: EdgeInsets.all(20.w),
                  child: SingleChildScrollView(
                    child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              color: mwhite,
                            ),
                            width: 320.w,
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                        left: 100.w,
                                      ),
                                      child: Text(
                                        "Add Bank",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: themeColor, fontFamily: 'Quicksand', fontSize: 22.sp, decoration: TextDecoration.none, fontWeight: semiBold),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 60.w),
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        child: Icon(
                                          Icons.close_rounded,
                                          color: mgrey,
                                          size: 35.r,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 22.w),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      48.h.verticalSpace,
                                      Text(
                                        'Select Bank',
                                        style: GoogleFonts.poppins(fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
                                      ),
                                      10.h.verticalSpace,
                                      DropdownButtonFormField2<String>(
                                        isExpanded: true,
                                        decoration: InputDecoration(
                                          // prefixIcon: Icon(Icons.email),
                                          filled: true,
                                          fillColor: Colors.white,

                                          hintStyle: TextStyle(color: Colors.grey.withAlpha((0.75 * 255).round()), fontFamily: 'Poppins', fontSize: 14.sp),
                                          contentPadding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                                          border: OutlineInputBorder(
                                            borderSide: const BorderSide(color: themeColor, width: 1.5),
                                            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: mgrey, width: 1.5),
                                            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: const BorderSide(color: themeColor, width: 1.5),
                                            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(color: mgrey.withAlpha((0.3 * 255).round()), width: 1.5),
                                            borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                                          ),
                                        ),
                                        hint: Text(
                                          'Bank Name',
                                          style: TextStyle(color: Colors.grey.withAlpha((0.75 * 255).round()), fontFamily: 'Poppins', fontSize: 14.sp),
                                        ),
                                        items: bankNames
                                            .map((item) => DropdownMenuItem<String>(
                                                  value: item,
                                                  child: Text(
                                                    item,
                                                    style: TextStyle(
                                                      fontSize: 14.sp,
                                                    ),
                                                  ),
                                                ))
                                            .toList(),
                                        validator: (value) {
                                          if (value == null) {
                                            return 'Please select gender.';
                                          }
                                          return null;
                                        },
                                        onChanged: (value) {
                                          //Do something when selected item is changed.
                                        },
                                        onSaved: (value) {
                                          selectedValue = value.toString();
                                        },
                                        buttonStyleData: const ButtonStyleData(
                                          padding: EdgeInsets.only(right: 8),
                                        ),
                                        iconStyleData: const IconStyleData(
                                          icon: Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            color: mgrey,
                                          ),
                                          iconSize: 24,
                                        ),
                                        dropdownStyleData: DropdownStyleData(
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(15),
                                          ),
                                        ),
                                        menuItemStyleData: const MenuItemStyleData(
                                          padding: EdgeInsets.symmetric(horizontal: 16),
                                        ),
                                      ),
                                      24.h.verticalSpace,
                                      Text(
                                        'Account Number',
                                        style: GoogleFonts.poppins(fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
                                      ),
                                      10.h.verticalSpace,
                                      const NormalTextField(text: "****** ****** ****** ******"),
                                      24.h.verticalSpace,
                                      GestureDetector(
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        child: SizedBox(
                                          height: 50.h,
                                          width: 0.75.sw,
                                          child: const Button1(title: "Add Bank"),
                                        ),
                                      ),
                                      20.h.verticalSpace
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ]),
                  ),
                ),
              );
            },
          ));
}

Future<dynamic> transferSuccessDialog(BuildContext context) {
  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: const <BoxShadow>[
                      BoxShadow(offset: Offset(0, 2), color: Color(0xff494546), blurRadius: 10) //blur radius of shadow
                    ],
                    borderRadius: BorderRadius.circular(20.r),
                    color: mwhite,
                  ),
                  width: 320.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      41.h.verticalSpace,
                      Center(
                        child: Text(
                          "Transfer Successful!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: Colors.black, fontFamily: 'Quicksand', fontSize: 16.sp, decoration: TextDecoration.none, fontWeight: FontWeight.normal),
                        ),
                      ),
                      10.h.verticalSpace,
                      Material(
                        child: GestureDetector(
                          onTap: () {
                            Get.to(() => const PaymentHistoryScreen());
                          },
                          child: SizedBox(
                              height: 50.h,
                              width: 270.w,
                              child: const Button1(
                                title: "Go Back",
                              )),
                        ),
                      ),
                      41.h.verticalSpace,
                    ],
                  ),
                ),
              ]);
            },
          ));
}

Future<dynamic> signOutDialog(BuildContext context) {
  final al = Get.put(LogoutController());

  return showDialog(
      barrierDismissible: true,
      context: context,
      builder: (ctx) => StatefulBuilder(
            builder: (context, setState) {
              return Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center, children: [
                Container(
                  decoration: BoxDecoration(
                    boxShadow: const <BoxShadow>[
                      BoxShadow(offset: Offset(0, 2), color: Color(0xff494546), blurRadius: 10) //blur radius of shadow
                    ],
                    borderRadius: BorderRadius.circular(20.r),
                    color: mwhite,
                  ),
                  width: 320.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      41.h.verticalSpace,
                      Center(
                        child: Text(
                          "Are you sure you\nwant to logout?",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              color: blackColor, fontFamily: 'Quicksand', fontSize: 16.sp, decoration: TextDecoration.none, fontWeight: FontWeight.w500),
                        ),
                      ),
                      30.h.verticalSpace,
                      Material(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 25.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: SizedBox(width: 124.w, height: 50.h, child: const Button2(title: "No"))),
                              GestureDetector(
                                  onTap: () {
                                    Purchases.logOut();
                                    al.logoutApi(context: context);
                                  },
                                  child: SizedBox(width: 124.w, height: 50.h, child: const Button1(title: "Yes")))
                            ],
                          ),
                        ),
                      ),
                      41.h.verticalSpace,
                    ],
                  ),
                ),
              ]);
            },
          ));
}
