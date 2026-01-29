import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/models/vendormodels/vendor_ticket_detailed_model.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

import 'invoice_screen.dart';

class TicketProfileScreen extends StatefulWidget {
  const TicketProfileScreen({super.key, required this.data});
  final VendorTicketDetailedModel data;
  @override
  State<TicketProfileScreen> createState() => _TicketProfileScreenState();
}

class _TicketProfileScreenState extends State<TicketProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return Scaffold(
        appBar: AppBar(
          leading: const GetBack(child: Icon(Icons.arrow_back_rounded)),
          centerTitle: true,
          title: Text(
            'Tickets',
            style: GoogleFonts.poppins(
                fontSize: 22.sp,
                color: blackColor,
                fontWeight: FontWeight.w600),
          ),
        ),
        backgroundColor: whiteColor,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(
              children: [
                LoaderImage(
                  url: data.user!.profileImage.toString(),
                  height: 70,
                  width: 70,
                ),
                16.w.horizontalSpace,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        data.user!.userName.toString(),
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: semiBold,
                          color: themeColor,
                        ),
                      ),
                      Text(
                        data.user!.email.toString(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: regular,
                          color: grayColor,
                        ),
                      ),
                      Text(
                        data.user!.phoneNumber.toString(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: regular,
                          color: grayColor,
                        ),
                      ),
                      Text(
                        data.event!.about.toString(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: regular,
                          color: grayColor,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            10.h.verticalSpace,
            Divider(
              height: 32.h,
              color: darktextColor.withAlpha((0.2 * 255).round()),
            ),
            10.h.verticalSpace,
            Container(
              margin: const EdgeInsets.symmetric(vertical: 5),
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
                    formatDateFromString(data.event!.date.toString()),
                    style: TextStyle(
                        fontSize: 14.sp, color: themeColor, fontWeight: medium),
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
                            fontSize: 13.sp,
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
                              "AT ${data.event!.time}",
                              style: TextStyle(
                                fontSize: 14.sp,
                                color: themeColor,
                                fontWeight: semiBold,
                                height: 1,
                              ),
                            ),
                            Text(
                              getTimeOfDayFromTimeString(
                                  data.event!.time.toString()),
                              style: TextStyle(
                                fontSize: 8.sp,
                                color: themeColor,
                                fontWeight: semiBold,
                              ),
                            ),
                            SizedBox(
                              width: 130.w,
                              height: 15.h,
                              child: Text(
                                data.event!.location.toString(),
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
            20.h.verticalSpace,
            Divider(
              height: 32.h,
              color: darktextColor.withAlpha((0.2 * 255).round()),
            ),
            20.h.verticalSpace,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: medium,
                    color: darktextColor,
                  ),
                ),
                Text(
                  "\$${data.price}",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: medium,
                    color: themeColor,
                  ),
                ),
              ],
            ),
            25.h.verticalSpace,
            Center(
              child: SizedBox(
                height: 50.h,
                width: 295.w,
                child: GestureDetector(
                  onTap: () => Get.to(() => InvoiceScreen(
                        data: data,
                      )),
                  child: const Button1(title: "View Invoice"),
                ),
              ),
            )
          ]),
        ));
  }
}
