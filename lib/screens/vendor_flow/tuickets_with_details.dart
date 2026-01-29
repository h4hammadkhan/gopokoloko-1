import 'package:gopokoloko/controllers/vendorcontroller/get_vendor_ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/screens/vendor_flow/ticket_profile_screen.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

class TicketsWithDetailScreen extends StatefulWidget {
  const TicketsWithDetailScreen({super.key, this.ticketid});
  final String? ticketid;
  @override
  State<TicketsWithDetailScreen> createState() =>
      _TicketsWithDetailScreenState();
}

class _TicketsWithDetailScreenState extends State<TicketsWithDetailScreen> {
  final vt = Get.put(GetVendorTicketController());

  @override
  void initState() {
    vt.vendorticketdetailApi(context: context, ticketid: widget.ticketid);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        leading: const GetBack(child: Icon(Icons.arrow_back_rounded)),
        centerTitle: true,
        title: Text(
          'Tickets',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
      ),
      body: Obx(() {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 33.w),
          child: vt.detailedticketloader.value
              ? SizedBox(
                  height: 0.8.sh,
                  width: 1.sw,
                  child: Utils.spinkitFadingCircle,
                )
              : vt.vendorticketdetailedlist.isEmpty
                  ? SizedBox(
                      height: 0.8.sh,
                      width: 1.sw,
                      child: const Center(
                        child: Text("No ticket purchased"),
                      ),
                    )
                  : ListView.builder(
                      clipBehavior: Clip.none,
                      itemCount: vt.vendorticketdetailedlist.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final data = vt.vendorticketdetailedlist[index];
                        return GestureDetector(
                          onTap: () {
                            Get.to(() => TicketProfileScreen(
                                  data: data,
                                ));
                          },
                          child: Container(
                            padding: EdgeInsets.all(25.r),
                            margin: EdgeInsets.only(top: 20.h),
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
                                      LoaderImage(
                                        url: data.user!.profileImage.toString(),
                                      ),
                                      29.w.horizontalSpace,
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            data.user!.userName.toString(),
                                            style: TextStyle(
                                              fontSize: 17.sp,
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
                                                  data.count.toString(),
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
                                      SizedBox(
                                        width: 0.5.sw,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${formatDateFromString(data.event!.date.toString())} - ${data.event!.time.toString()}',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: regular,
                                                color: grayColor,
                                              ),
                                            ),
                                            Text(
                                              data.event!.name.toString(),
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
                                                SizedBox(
                                                  width: 0.45.sw,
                                                  child: Text(
                                                    data.event!.location
                                                        .toString(),
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontSize: 14.sp,
                                                      fontWeight: regular,
                                                      color: const Color(
                                                          0xff03071D),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                ]),
                          ),
                        );
                      },
                    ),
        );
      }),
    );
  }
}
