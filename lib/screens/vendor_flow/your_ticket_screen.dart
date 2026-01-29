import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/screens/vendor_flow/tuickets_with_details.dart';

// import '../../models/ticket_detailed_model.dart';
import '../../staticData/ticket_model.dart';

class TicketDetailed extends StatefulWidget {
  const TicketDetailed({super.key});

  @override
  State<TicketDetailed> createState() => _TicketDetailedState();
}

class _TicketDetailedState extends State<TicketDetailed> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: ListView.builder(
          padding: EdgeInsets.only(bottom: 50.h),
          shrinkWrap: true,
          itemCount: ticketdetails.length,
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(top: 28.h, left: 20.w, right: 20.w),
              padding: EdgeInsets.all(25.r),
              width: 390.w,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                      offset: const Offset(4, 6),
                      blurRadius: 12,
                      color: grayColor.withAlpha((0.1 * 255).round())),
                ],
                image: const DecorationImage(
                    image: AssetImage("assets/images/Ticket_Detailed.png"),
                    fit: BoxFit.fill),
              ),
              child: Row(children: [
                Container(
                  height: 78.h,
                  width: 78.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: whiteColor,
                    boxShadow: [
                      BoxShadow(
                        color: grayColor.withAlpha((0.4 * 255).round()),

                        blurRadius: 8,
                        offset:
                            const Offset(2, 4), // changes position of shadow
                      ),
                    ],
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const TicketsWithDetailScreen()),
                      );
                    },
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            ticketdetails[index].ticket,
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
                16.w.horizontalSpace,
                GestureDetector(
                  onTap: () {
                    Get.to(() => const TicketsWithDetailScreen());
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        ticketdetails[index].date,
                        style: TextStyle(
                            fontSize: 14.sp,
                            color: grayColor,
                            fontWeight: medium),
                      ),
                      5.h.verticalSpace,
                      Text(
                        ticketdetails[index].title,
                        style: TextStyle(
                            fontSize: 20.sp,
                            color: themeColor,
                            fontWeight: semiBold),
                      ),
                      5.h.verticalSpace,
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
                              color: const Color(0xff03071D),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ]),
            );
          },
        ));
  }
}
