import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/staticData/upcoming_events_cart.dart';
import 'package:gopokoloko/screens/User%20Flow/music_event_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/onpress_widget.dart';
import 'package:share_plus/share_plus.dart';

class LiveStream extends StatefulWidget {
  const LiveStream({super.key});

  @override
  State<LiveStream> createState() => _LiveStreamState();
}

class _LiveStreamState extends State<LiveStream> {
  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  int selecteIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: upComingList.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return OnPress(
            onTap: () {
              Get.to(() => MusicEventScreen());
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 10.h, left: 20.w, right: 20.w),
              height: 329.h,
              width: 288.w,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: whiteColor,
                  boxShadow: [
                    BoxShadow(
                      color: grayColor.withAlpha((0.4 * 255).round()),

                      blurRadius: 12,
                      offset: const Offset(4, 0), // changes position of shadow
                    )
                  ]),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 163.h,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              image: DecorationImage(
                                  image: AssetImage(upComingList[index].imgae),
                                  fit: BoxFit.cover)),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: EdgeInsets.all(15.r),
                                  height: 32.h,
                                  width: 32.w,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: whiteColor,
                                  ),
                                  child: Center(
                                    child: SvgPicture.asset(
                                      "assets/images/Path 2635.svg",
                                      height: 18.h,
                                      width: 18.w,
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                ),
                              ]),
                        ),
                        Positioned(
                          bottom: -20,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              Share.share('This is some text to share.');
                            },
                            child: Container(
                              margin: EdgeInsets.all(15.r),
                              height: 32.h,
                              width: 32.w,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: themeColor,
                                  border:
                                      Border.all(width: 2, color: whiteColor)),
                              child: Center(
                                child: SvgPicture.asset(
                                  "assets/images/Path 2636.svg",
                                  height: 18.h,
                                  width: 18.w,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    16.h.verticalSpace,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            upComingList[index].dateTime,
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: regular,
                              color: const Color(0xff667080),
                            ),
                          ),
                          4.h.verticalSpace,
                          Text(
                            upComingList[index].event,
                            style: TextStyle(
                              fontSize: 22.sp,
                              fontWeight: bold,
                              color: themeColor,
                            ),
                          ),
                          7.h.verticalSpace,
                          Row(
                            children: [
                              SvgPicture.asset(
                                  "assets/images/Icon material-location-on.svg"),
                              7.w.horizontalSpace,
                              Text(
                                upComingList[index].location,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: regular,
                                  color: const Color(0xff03071D),
                                ),
                              )
                            ],
                          ),
                          12.h.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "56 joined",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: regular,
                                  color: grayColor,
                                ),
                              ),
                              const Spacer(),
                              Expanded(
                                child: AvatarStack(
                                  settings: settings,
                                  height: 40.h,
                                  avatars: [
                                    for (var n = 0; n < 10; n++)
                                      const AssetImage(
                                        "assets/images/Ellipse 121.png",
                                      )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ]),
            ),
          );
        },
      ),
    );
  }
}
