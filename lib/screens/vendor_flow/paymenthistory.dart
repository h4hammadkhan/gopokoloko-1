import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/screens/vendor_flow/add_new_account_screen.dart';

class PaymentHistory extends StatefulWidget {
  const PaymentHistory({super.key});

  @override
  State<PaymentHistory> createState() => _PaymentHistoryState();
}

class _PaymentHistoryState extends State<PaymentHistory> {
  int startindex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            "Payment History",
            style:
                GoogleFonts.poppins(fontSize: 21, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            20.verticalSpace,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Your Balance",
                    style: GoogleFonts.poppins(
                        fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    "\$250.00",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: themeColor,
                    ),
                  )
                ],
              ),
            ),
            30.verticalSpace,
            GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      insetPadding: EdgeInsets.zero,
                      surfaceTintColor: Colors.white,
                      actions: [
                        SizedBox(
                          width: 0.8.sw,
                          child: Column(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(top: 18.h),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: const Icon(
                                        Icons.close,
                                        color: Colors.grey,
                                        size: 32,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                'Connect Account',
                                style: GoogleFonts.poppins(
                                  fontSize: 22.sp,
                                  color: const Color(0xffA30100),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              16.verticalSpace,
                              Text(
                                'Linked Bank Account',
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  color: const Color(0xff03071D),
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              26.verticalSpace,
                              Image.asset(
                                "assets/images/Stripe logo.png",
                                fit: BoxFit.scaleDown,
                              ),
                              26.verticalSpace,
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => const AddNewAccount());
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
                                      "Connect Account",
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
              child: Container(
                height: 50,
                width: 295.w,
                decoration: BoxDecoration(
                  color: const Color(0xffA30100),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Center(
                  child: Text(
                    "Transfer",
                    style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              ),
            ),
            50.verticalSpace,
            Container(
              height: 0.8.sh,
              width: 1.sw,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.r),
                    topRight: Radius.circular(50.r)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withAlpha((0.3 * 255).round()),
                    spreadRadius: 5,
                    blurRadius: 5,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Transaction History",
                      style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xff03071D)),
                    ),
                    15.verticalSpace,
                    Row(
                      children: [
                        transactionButton(title: 'All', index: 0),
                        15.horizontalSpace,
                        transactionButton(title: 'Credit', index: 1),
                        15.horizontalSpace,
                        transactionButton(title: 'Debit', index: 2),
                      ],
                    ),
                    15.verticalSpace,
                    Container(
                      width: 390.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: grayColor,
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading:
                                Image.asset("assets/images/Ellipse 121.png"),
                            title: Text(
                              "Anna Baker",
                              style: GoogleFonts.poppins(
                                  fontSize: 17, fontWeight: FontWeight.w600),
                            ),
                            subtitle: Text(
                              "abc123@gmail.com",
                              style: GoogleFonts.poppins(
                                  fontSize: 14, fontWeight: FontWeight.w400),
                            ),
                            trailing: Text(
                              "\$1234",
                              style: GoogleFonts.poppins(
                                  fontSize: 17, fontWeight: FontWeight.w600),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 25),
                            child: Divider(),
                          ),
                          15.verticalSpace,
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Row(
                              children: [
                                Container(
                                  height: 80.h,
                                  width: 80.w,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey
                                            .withAlpha((0.3 * 255).round()),
                                        spreadRadius: 5,
                                        blurRadius: 5,
                                        offset: const Offset(
                                            0, 3), // changes position of shadow
                                      ),
                                    ],
                                    // border: Border.all(color: grayColor),
                                    color: Colors.white
                                        .withAlpha((0.9 * 255).round()),
                                    borderRadius: BorderRadius.circular(
                                      100.r,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        "06",
                                        style: GoogleFonts.poppins(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        "Tickets",
                                        style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "5th June, 2023 - 09:30 PM",
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xff667080),
                                          fontSize: 16.sp,
                                        ),
                                      ),
                                      Text(
                                        "Dancing Competition",
                                        style: GoogleFonts.poppins(
                                            fontSize: 22.sp,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        "Abc, England, 12345",
                                        style: GoogleFonts.poppins(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.w500),
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          20.verticalSpace,
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget transactionButton({required String title, required int index}) {
    return GestureDetector(
      onTap: () {
        setState(() {
          startindex = index;
        });
      },
      child: Container(
        height: 50.h,
        width: 110.w,
        decoration: BoxDecoration(
          border: Border.all(color: grayColor, width: 1),
          borderRadius: BorderRadius.circular(100.r),
          color: index == startindex ? const Color(0xff03071D) : Colors.white,
        ),
        child: Center(
          child: Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: index == startindex ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}
