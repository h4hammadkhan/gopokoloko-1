import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/screens/User%20Flow/attending_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:share_plus/share_plus.dart';

class SingleEventScreen extends StatefulWidget {
  final String eventId;
  const SingleEventScreen({super.key, required this.eventId});

  @override
  State<SingleEventScreen> createState() => _SingleEventScreenState();
}

class _SingleEventScreenState extends State<SingleEventScreen> {
  final eventController = Get.put(GetEventUserOfVendor());
  final userController = Get.put(UserDetailController());

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      eventController.getEventById(id: widget.eventId);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Event",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21.sp),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Get.close(1);
            roleRoute(userController.userDetail.value.role.toString());
            GlobalVaribles.isHandlingNotification = false;
          },
          child: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Obx(() {
        return eventController.usersEventLoader.value
            ? Container(
                width: 1.sw,
                height: 0.7.sh,
                alignment: Alignment.center,
                child: CircularProgressIndicator(
                  color: themeColor,
                ),
              )
            : GestureDetector(
                onTap: () {
                  Get.to(() => AttendingScreen(
                        isFromAttending: false,
                        data: eventController.singleEvent,
                      ));
                },
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  child: Container(
                    height: 400.h,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        color: whiteColor,
                        boxShadow: [
                          BoxShadow(
                            color: grayColor.withAlpha((0.4 * 255).round()),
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
                                url: eventController.singleEvent.media == null
                                    ? ""
                                    : eventController.singleEvent.media!.isEmpty
                                        ? ""
                                        : eventController
                                            .singleEvent.media![0].path!,
                                height: 163.h,
                                borderRadius: 20,
                              ),
                              Positioned(
                                bottom: -55.h,
                                right: 20.w,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      "Category",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      eventController.singleEvent.evenytCategory
                                              ?.eventCategory
                                              .toString() ??
                                          "",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: regular,
                                        color: const Color(0xff667080),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Row(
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
                                        colorFilter: ColorFilter.mode(
                                            eventController.singleEvent
                                                        .favourite ==
                                                    1
                                                ? const Color(0xffA30100)
                                                : Colors.grey,
                                            BlendMode.srcIn),
                                      ),
                                    ),
                                  ),
                                ],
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
                              ),
                            ],
                          ),
                          16.h.verticalSpace,
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 15.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${formatDateFromString(eventController.singleEvent.date!)} - ${eventController.singleEvent.time}',
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: regular,
                                    color: const Color(0xff667080),
                                  ),
                                ),
                                4.h.verticalSpace,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      eventController.singleEvent.name!,
                                      style: TextStyle(
                                        fontSize: 22.sp,
                                        fontWeight: bold,
                                        color: themeColor,
                                      ),
                                    ),
                                  ],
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
                                        eventController.singleEvent.location!,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 14.sp,
                                          fontWeight: regular,
                                          color: const Color(0xff03071D),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                12.h.verticalSpace,
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "${eventController.singleEvent.eventParticipants!.length} joined",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: regular,
                                        color: grayColor,
                                      ),
                                    ),
                                    SizedBox(
                                      width: (eventController
                                                      .singleEvent
                                                      .eventParticipants!
                                                      .length ==
                                                  1 ||
                                              eventController
                                                      .singleEvent
                                                      .eventParticipants!
                                                      .length ==
                                                  2)
                                          ? 40
                                          : 60,
                                      child: Row(
                                        children: [
                                          eventController.singleEvent
                                                          .eventParticipants !=
                                                      null &&
                                                  eventController
                                                      .singleEvent
                                                      .eventParticipants!
                                                      .isNotEmpty
                                              ? Expanded(
                                                  child: AvatarStack(
                                                    settings:
                                                        RestrictedAmountPositions(
                                                      maxAmountItems: 4,
                                                      minCoverage: 0.5,
                                                    ),
                                                    height: 28.h,
                                                    avatars: [
                                                      for (var participant
                                                          in eventController
                                                              .singleEvent
                                                              .eventParticipants!)
                                                        if (participant.user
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
                                    )
                                  ],
                                ),
                                10.h.verticalSpace,
                                Center(
                                  child: SizedBox(
                                    height: 36.h,
                                    width: 172.w,
                                    child: Button1(
                                        onTap: () {
                                          Get.to(
                                            () => Tickets(
                                              data: eventController.singleEvent,
                                            ),
                                          );
                                        },
                                        title: "Buy Tickets"),
                                  ),
                                ),
                                10.h.verticalSpace,
                              ],
                            ),
                          )
                        ]),
                  ),
                ),
              );
      }),
    );
  }
}
