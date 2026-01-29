import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/models/userFlowModels/ticket_purchase_model.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrTicketScreen extends StatefulWidget {
  final PurchaseTicketModel? eventdata;
  const QrTicketScreen({super.key, required this.eventdata});

  @override
  State<QrTicketScreen> createState() => _QrTicketScreenState();
}

class _QrTicketScreenState extends State<QrTicketScreen> {
  @override
  Widget build(BuildContext context) {
    final data = widget.eventdata;
    return Scaffold(
      appBar: AppBar(
        leading: const GetBack(
          child: Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        title: Text(
          textAlign: TextAlign.center,
          'Tickets',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: bold),
        ),
      ),
      body: SingleChildScrollView(
        // physics: const NeverScrollableScrollPhysics(),
        child: Column(
          children: [
            Center(
              child: QrImageView(size: 180, data: "Gopokoloko"),
            ),
            25.verticalSpace,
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
              child: Column(
                children: [
                  25.verticalSpace,
                  Container(
                    margin: const EdgeInsets.symmetric(
                      vertical: 5,
                    ),
                    height: 142,
                    width: 380,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/ticketimage.png"),
                      ),
                    ),
                    child: Column(
                      children: [
                        13.verticalSpace,
                        Text(
                          formatDateFromString(data!.event!.date!),
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: themeColor,
                              fontWeight: medium),
                        ),
                        4.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              alignment: Alignment.center,
                              width: 85,
                              height: 85,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    data.count.toString(),
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      color: themeColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "Tickets",
                                    style: TextStyle(
                                      fontSize: 10.sp,
                                      color: themeColor,
                                      fontWeight: semiBold,
                                      height: 0.2,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            20.horizontalSpace,
                            Container(
                              alignment: Alignment.center,
                              width: 85,
                              height: 85,
                              child: Text(
                                data.event!.name.toString(),
                                style: TextStyle(
                                  fontSize: 15.sp,
                                  color: themeColor,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            20.horizontalSpace,
                            SizedBox(
                              width: 85,
                              height: 85,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "AT ${data.event!.time.toString()}",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: themeColor,
                                      fontWeight: semiBold,
                                      height: 1,
                                    ),
                                  ),
                                  Text(
                                    getTimeOfDayFromTimeString(
                                        data.event!.time!),
                                    style: TextStyle(
                                      fontSize: 9.sp,
                                      color: themeColor,
                                      fontWeight: semiBold,
                                    ),
                                  ),
                                  SizedBox(
                                    width: 130.w,
                                    height: 15.h,
                                    child: Text(
                                      data.event!.location!,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 10.sp,
                                        color: themeColor,
                                        fontWeight: semiBold,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                      height: 50.h,
                      width: 50.w,
                      child: Divider(
                        color: grayColor.withAlpha((0.2 * 255).round()),
                      )),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total",
                          style: GoogleFonts.poppins(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        Text(
                          "\$${data.price.toString()}",
                          style: TextStyle(
                              color: themeColor, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Container(
                      height: 350.h,
                      width: Get.width,
                      padding: EdgeInsets.all(25.r),
                      margin: EdgeInsets.only(top: 20.h),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30.r),
                          color: whiteColor,
                          boxShadow: [
                            BoxShadow(
                              color: grayColor.withAlpha((0.4 * 255).round()),

                              blurRadius: 24,
                              offset: const Offset(
                                  0, 0), // changes position of shadow
                            )
                          ]),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Invoice Details',
                              style: TextStyle(
                                  fontSize: 18.sp,
                                  color: darktextColor,
                                  fontWeight: bold),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Participants Name',
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: darktextColor,
                                            fontWeight: medium),
                                      ),
                                      Text(
                                        data.user!.userName.toString(),
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: themeColor,
                                            fontWeight: regular),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                    height: 50.h,
                                    width: 50.w,
                                    child: VerticalDivider(
                                      color: grayColor
                                          .withAlpha((0.2 * 255).round()),
                                    )),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Invoice Date',
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: darktextColor,
                                            fontWeight: medium),
                                      ),
                                      Text(
                                        formateMMMDDYYYYHHMM(
                                            data.createdAt.toString()),
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: themeColor,
                                            fontWeight: regular),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            20.h.verticalSpace,
                            Divider(
                              color: grayColor.withAlpha((0.2 * 255).round()),
                            ),
                            20.h.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Participants Num',
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: darktextColor,
                                            fontWeight: medium),
                                      ),
                                      Text(
                                        data.user!.phoneNumber.toString(),
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: themeColor,
                                            fontWeight: regular),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                    height: 50.h,
                                    width: 50.w,
                                    child: VerticalDivider(
                                      color: grayColor
                                          .withAlpha((0.2 * 255).round()),
                                    )),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Event Name',
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: darktextColor,
                                            fontWeight: medium),
                                      ),
                                      Text(
                                        data.event!.name.toString(),
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: themeColor,
                                            fontWeight: regular),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            20.h.verticalSpace,
                            Divider(
                              color: grayColor.withAlpha((0.2 * 255).round()),
                            ),
                            20.h.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Tickets',
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: darktextColor,
                                            fontWeight: medium),
                                      ),
                                      Text(
                                        data.count.toString(),
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: themeColor,
                                            fontWeight: regular),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                    height: 50.h,
                                    width: 50.w,
                                    child: VerticalDivider(
                                      color: grayColor
                                          .withAlpha((0.2 * 255).round()),
                                    )),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Amount',
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            color: darktextColor,
                                            fontWeight: medium),
                                      ),
                                      Text(
                                        '\$${data.price}',
                                        style: TextStyle(
                                            fontSize: 11.sp,
                                            color: themeColor,
                                            fontWeight: regular),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ]),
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
