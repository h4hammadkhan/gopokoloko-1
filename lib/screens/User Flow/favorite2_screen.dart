// ignore_for_file: deprecated_member_use

import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/screens/User%20Flow/attending_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:share_plus/share_plus.dart';

class Favorite2 extends StatefulWidget {
  const Favorite2({super.key});

  @override
  State<Favorite2> createState() => _Favorite2State();
}

class _Favorite2State extends State<Favorite2> {
  final ue = Get.put(GetEventUserOfVendor());

  @override
  void initState() {
    super.initState();
    ue.getUserFavouriteEvent(context: context);
  }

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back)),
        centerTitle: true,
        title: Text(
          "Favourite",
          style: TextStyle(
              fontSize: 21.sp, fontWeight: bold, color: darktextColor),
        ),
      ),
      body: Obx(() => ue.favouriteEventLoader.value
          ? Center(child: Utils.spinkitFadingCircle)
          : ue.getFavouriteUserEvent.isEmpty
              ? Container(
                  alignment: Alignment.center,
                  height: 0.9.sh,
                  child: const Text("No favourite Events"))
              : ListView.builder(
                  clipBehavior: Clip.none,
                  itemCount: ue.getFavouriteUserEvent.length,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemBuilder: (context, index) {
                    final data = ue.getFavouriteUserEvent[index];
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: GestureDetector(
                        onTap: () {
                          Get.to(() => AttendingScreen(
                                isFromAttending: false,
                                data: data,
                              ));
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          child: Container(
                            width: 1.sw,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                color: whiteColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: grayColor
                                        .withAlpha((0.4 * 255).round()),
                                    blurRadius: 12,
                                    offset: const Offset(4, 0),
                                  )
                                ]),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Stack(
                                    clipBehavior: Clip.none,
                                    children: [
                                      LoaderImage(
                                        width: 1.sw,
                                        url: data.media![0].path!,
                                        height: 163.h,
                                        borderRadius: 20,
                                      ),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          GestureDetector(
                                            onTap: () {},
                                            child: Container(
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
                                                    color:
                                                        const Color(0xffA30100),
                                                  ),
                                                )),
                                          ),
                                        ],
                                      ),
                                      Positioned(
                                        bottom: -20,
                                        right: 0,
                                        child: GestureDetector(
                                          onTap: () {
                                            Share.share(
                                                'This is some text to share.');
                                          },
                                          child: Container(
                                            margin: EdgeInsets.all(15.r),
                                            height: 32.h,
                                            width: 32.w,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: themeColor,
                                              border: Border.all(
                                                width: 2,
                                                color: whiteColor,
                                              ),
                                            ),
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
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 20.w),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${formatDateFromString(data.date!)} - ${data.time}',
                                          style: TextStyle(
                                            fontSize: 14.sp,
                                            fontWeight: regular,
                                            color: const Color(0xff667080),
                                          ),
                                        ),
                                        4.h.verticalSpace,
                                        Text(
                                          data.name!,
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
                                            SizedBox(
                                              width: 220.w,
                                              child: Text(
                                                data.location!,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: regular,
                                                  color:
                                                      const Color(0xff03071D),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                        12.h.verticalSpace,
                                        // Row(
                                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        //   children: [
                                        //     Text(
                                        //       "56 joined",
                                        //       style: TextStyle(
                                        //         fontSize: 14.sp,
                                        //         fontWeight: regular,
                                        //         color: grayColor,
                                        //       ),
                                        //     ),
                                        //     const Spacer(),
                                        //     Expanded(
                                        //       child: AvatarStack(
                                        //         settings: settings,
                                        //         height: 28.h,
                                        //         avatars: [
                                        //           for (var n = 0; n < 10; n++)
                                        //             const AssetImage(
                                        //               "assets/images/Ellipse 121.png",
                                        //             )
                                        //         ],
                                        //       ),
                                        //     ),
                                        //   ],
                                        // ),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "${ue.getFavouriteUserEvent[index].eventParticipants!.length} joined",
                                              style: TextStyle(
                                                fontSize: 14.sp,
                                                fontWeight: regular,
                                                color: grayColor,
                                              ),
                                            ),
                                            20.horizontalSpace,
                                            SizedBox(
                                              width: (ue
                                                              .getFavouriteUserEvent[
                                                                  index]
                                                              .eventParticipants!
                                                              .length ==
                                                          1 ||
                                                      ue
                                                              .getFavouriteUserEvent[
                                                                  index]
                                                              .eventParticipants!
                                                              .length ==
                                                          2)
                                                  ? 60
                                                  : 100,
                                              child: Row(
                                                children: [
                                                  ue
                                                                  .getFavouriteUserEvent[
                                                                      index]
                                                                  .eventParticipants !=
                                                              null &&
                                                          ue
                                                              .getFavouriteUserEvent[
                                                                  index]
                                                              .eventParticipants!
                                                              .isNotEmpty
                                                      ? Flexible(
                                                          child: AvatarStack(
                                                            settings:
                                                                RestrictedAmountPositions(
                                                              maxAmountItems:
                                                                  3, // Limit to 3 avatars
                                                              minCoverage:
                                                                  0.5, // Adjust to control overlap
                                                            ),
                                                            height: 28.h,
                                                            avatars: [
                                                              for (var participant in ue
                                                                  .getFavouriteUserEvent[
                                                                      index]
                                                                  .eventParticipants!)
                                                                if (participant
                                                                        .user
                                                                        ?.profileImage !=
                                                                    null)
                                                                  NetworkImage(
                                                                      "${AppUrl.imageUrl}${participant.user!.profileImage}")
                                                            ],
                                                          ),
                                                        )
                                                      : const SizedBox.shrink(),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                        10.h.verticalSpace,
                                        Center(
                                            child: SizedBox(
                                                height: 36.h,
                                                width: 172.w,
                                                child: const Button1(
                                                    title: "Buy Tickets"))),
                                        10.h.verticalSpace,
                                      ],
                                    ),
                                  )
                                ]),
                          ),
                        ),
                      ),
                    );
                  },
                )),
    );
  }
}
