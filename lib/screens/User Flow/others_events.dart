// ignore_for_file: deprecated_member_use

import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';
import 'package:gopokoloko/screens/User%20Flow/attending_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:share_plus/share_plus.dart';

class OthersEvents extends StatefulWidget {
  final GetEventUserOfVendor eventUserOfVendor;

  const OthersEvents({super.key, required this.eventUserOfVendor});

  @override
  State<OthersEvents> createState() => _OthersEventsState();
}

class _OthersEventsState extends State<OthersEvents> {
  @override
  void initState() {
    widget.eventUserOfVendor.otherEventsPagingController =
        PagingController(firstPageKey: 1);
    widget.eventUserOfVendor.otherEventsPagingController
        .addPageRequestListener((pageKey) {
      widget.eventUserOfVendor
          .getUserEvetsByOtherCategory(pageKey: pageKey, context: context);
    });

    super.initState();
  }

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
            "Others",
            style: TextStyle(
              fontSize: 21.sp,
              fontWeight: bold,
              color: darktextColor,
            ),
          ),
        ),
        body: PagedListView<int, GetVendorEventUserCategoryModel>.separated(
          shrinkWrap: true,
          pagingController:
              widget.eventUserOfVendor.otherEventsPagingController,
          builderDelegate: PagedChildBuilderDelegate(
            firstPageProgressIndicatorBuilder: (context) {
              return SizedBox(
                height: 0.8.sh,
                child: Center(
                  child: Utils.spinkitFadingCircle,
                ),
              );
            },
            newPageProgressIndicatorBuilder: (context) {
              return Center(child: Utils.spinkitFadingCircle);
            },
            firstPageErrorIndicatorBuilder: (context) {
              return Container(
                height: 0.8.sh,
                alignment: Alignment.center,
                child: Text(widget
                    .eventUserOfVendor.otherEventsPagingController.error
                    .toString()),
              );
            },
            itemBuilder: (context, item, index) {
              return GestureDetector(
                onTap: () {
                  Get.to(() => AttendingScreen(
                        isFromAttending: false,
                        data: item,
                      ));
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Container(
                    // height: 349.h,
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
                                url: item.media!.isEmpty
                                    ? ""
                                    : item.media![0].path!,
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
                                      item.evenytCategory?.eventCategory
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
                                  GestureDetector(
                                    onTap: () {
                                      item.favourite == 1
                                          ? widget.eventUserOfVendor
                                              .removeFavouriteSuggestedEvent(
                                                  context: context,
                                                  eventid: item.id.toString(),
                                                  index: index)
                                          : widget.eventUserOfVendor
                                              .createFavouriteSuggestedEvent(
                                                  context: context,
                                                  eventid: item.id.toString(),
                                                  index: index);
                                    },
                                    child: Container(
                                      margin: EdgeInsets.all(15.r),
                                      height: 32.h,
                                      width: 32.w,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: whiteColor,
                                      ),
                                      child: Obx(() => widget
                                                  .eventUserOfVendor
                                                  .likeforSugesstedEvent
                                                  .value &&
                                              widget.eventUserOfVendor
                                                      .currentindex.value ==
                                                  index
                                          ? Center(
                                              child: SvgPicture.asset(
                                                  "assets/images/Path 2635.svg",
                                                  height: 18.h,
                                                  width: 18.w,
                                                  fit: BoxFit.scaleDown,
                                                  color:
                                                      const Color(0xffA30100)),
                                            )
                                          : Center(
                                              child: SvgPicture.asset(
                                                "assets/images/Path 2635.svg",
                                                height: 18.h,
                                                width: 18.w,
                                                fit: BoxFit.scaleDown,
                                                color: item.favourite == 1
                                                    ? const Color(0xffA30100)
                                                    : Colors.grey,
                                              ),
                                            )),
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
                                  '${formatDateFromString(item.date!)} - ${item.time}',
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
                                      item.name!,
                                      style: TextStyle(
                                        fontSize: 22.sp,
                                        fontWeight: bold,
                                        color: themeColor,
                                      ),
                                    ),
                                    // Text(
                                    //   '\$${data.ticketPrice.toString()}',
                                    //   style: TextStyle(
                                    //     fontSize: 22.sp,
                                    //     fontWeight: bold,
                                    //     color: themeColor,
                                    //   ),
                                    // ),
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
                                        item.location!,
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
                                      "${item.eventParticipants!.length} joined",
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: regular,
                                        color: grayColor,
                                      ),
                                    ),
                                    SizedBox(
                                      width: (item.eventParticipants!.length ==
                                                  1 ||
                                              item.eventParticipants!.length ==
                                                  2)
                                          ? 40
                                          : 60,
                                      child: Row(
                                        children: [
                                          item.eventParticipants != null &&
                                                  item.eventParticipants!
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
                                                      for (var participant in item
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
                                              data: item,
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
            },
          ),
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(
              height: 10,
            );
          },
        ));
  }
}

class EventCard extends StatelessWidget {
  final dynamic item;
  final int index;
  final dynamic eventUserOfVendor;
  final void Function()? onTap;

  const EventCard({
    super.key,
    required this.item,
    required this.index,
    required this.eventUserOfVendor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Container(
            width: 1.sw,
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
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  LoaderImage(
                    width: 1.sw,
                    url: item.media![0].path!,
                    height: 163.h,
                    borderRadius: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                          onTap: () {
                            item.favourite == 1
                                ? eventUserOfVendor
                                    .removeFavouriteUpcomingEvent(
                                        context: context,
                                        eventid: item.id.toString(),
                                        index: index)
                                : eventUserOfVendor
                                    .createFavouriteUpcomingEvent(
                                        context: context,
                                        eventid: item.id.toString(),
                                        index: index);
                          },
                          child: Container(
                            margin: EdgeInsets.all(15.r),
                            height: 32.h,
                            width: 32.w,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: whiteColor,
                            ),
                            child: Obx(
                              () => eventUserOfVendor
                                          .likeforUpcomingEvent.value &&
                                      eventUserOfVendor.currentindex.value ==
                                          index
                                  ? Center(
                                      child: SvgPicture.asset(
                                        "assets/images/Path 2635.svg",
                                        height: 18.h,
                                        width: 18.w,
                                        fit: BoxFit.scaleDown,
                                        color: const Color(
                                          0xffA30100,
                                        ),
                                      ),
                                    )
                                  : Center(
                                      child: SvgPicture.asset(
                                        "assets/images/Path 2635.svg",
                                        height: 18.h,
                                        width: 18.w,
                                        fit: BoxFit.scaleDown,
                                        color: item.favourite == 1
                                            ? const Color(0xffA30100)
                                            : Colors.grey,
                                      ),
                                    ),
                            ),
                          )),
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
                  )
                ],
              ),
              16.h.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${item.date} ${item.time}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: regular,
                        color: const Color(0xff667080),
                      ),
                    ),
                    4.h.verticalSpace,
                    Text(
                      item.name!,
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
                            item.location!,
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${item.eventParticipants!.length} joined",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: regular,
                            color: grayColor,
                          ),
                        ),
                        // .horizontalSpace,
                        SizedBox(
                          width: (item.eventParticipants!.length == 1 ||
                                  item.eventParticipants!.length == 2)
                              ? 60
                              : 100,
                          child: Row(
                            children: [
                              item.eventParticipants != null &&
                                      item.eventParticipants!.isNotEmpty
                                  ? Expanded(
                                      child: AvatarStack(
                                        settings: RestrictedAmountPositions(
                                          maxAmountItems:
                                              3, // Limit to 3 avatars
                                          minCoverage:
                                              0.5, // Adjust to control overlap
                                        ),
                                        height: 28.h,
                                        avatars: [
                                          for (var participant
                                              in item.eventParticipants!)
                                            if (participant
                                                    .user?.profileImage !=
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
                  ],
                ),
              )
            ]),
          ),
        ),
      ),
    );
  }
}
