// ignore_for_file: unnecessary_import, deprecated_member_use

// import 'dart:ui';

import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/controllers/searchcontrollers/user_search_controller.dart';
import 'package:gopokoloko/controllers/socketcontroller/socket_controller.dart';
import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';
import 'package:gopokoloko/screens/User%20Flow/attending_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/filter_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/others_events.dart';
import 'package:gopokoloko/screens/User%20Flow/suggested_events_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:gopokoloko/widgets/shimmer_widgets.dart';
import 'package:share_plus/share_plus.dart';
import 'package:skeletonizer/skeletonizer.dart';
// import 'package:shimmer_animation/shimmer_animation.dart';

class UserFeed extends StatefulWidget {
  const UserFeed({super.key});

  @override
  State<UserFeed> createState() => _UserFeedState();
}

class _UserFeedState extends State<UserFeed> {
  final ue = Get.put(GetEventUserOfVendor());
  final se = Get.put(UserSearchController());
  final ce = Get.put(CreateEventController());
  final vendorcontroller = Get.put(GetVendorEventContrller());

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      if (context.mounted) {
        Get.put(SocketController());
        loadUserEventsBuCategoryApi();

        ce.getCreateCategoryApi();
      }
    });
    super.initState();
  }

  loadUserEventsBuCategoryApi() async {
    await ue.getUserCategoryWiseData(context: context, categorydata: 'All');
  }

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    minCoverage: 0.4,
  );
  int selecteIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          // clipBehavior: Clip.none,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                child: Container(
                  height: 50.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                          offset: const Offset(0, 5),
                          color: const Color(0xff000029).withOpacity(0.13),
                          blurRadius: 15) //blur radius of shadow
                    ],
                  ),
                  child: Obx(() {
                    return TextFormField(
                      controller: se.searchUser.value,
                      onFieldSubmitted: (value) async {
                        if (value.isNotEmpty) {
                          await se.searchUserApi(
                              context: context, type: 'events');
                        }
                      },
                      readOnly: false,
                      cursorColor: Colors.grey,
                      onChanged: (value) {},
                      keyboardType: TextInputType.emailAddress,
                      style: GoogleFonts.lato(
                          fontSize: 18.sp,
                          color: const Color(0xff747474),
                          fontWeight: FontWeight.w400),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        hintText: "Search...",
                        suffixIcon: Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // Action for the first icon
                                },
                                child: Icon(
                                  Icons.my_location_sharp,
                                  color: mgrey.withAlpha((0.5 * 255).round()),
                                  size: 20,
                                ),
                              ),
                              10.horizontalSpace,
                              GestureDetector(
                                onTap: () {
                                  ce.getCreateCategoryApi();
                                  Get.to(() => const FilterScreen(
                                        isfrompage: false,
                                      ));
                                },
                                child: Icon(
                                  Icons.tune,
                                  color: mgrey.withAlpha((0.5 * 255).round()),
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                        prefixIcon: Icon(
                          Icons.search_sharp,
                          color: mgrey.withAlpha((0.5 * 255).round()),
                          size: 20,
                        ),
                        hintStyle: const TextStyle(
                            color: Color(0xff97A7C3), fontWeight: light),
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.h, horizontal: 20.0.w),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius:
                              BorderRadius.all(Radius.circular(100.0.r)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius:
                              BorderRadius.all(Radius.circular(100.0.r)),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius:
                              BorderRadius.all(Radius.circular(100.0.r)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius:
                              BorderRadius.all(Radius.circular(100.0.r)),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              24.h.verticalSpace,
              Obx(() => ce.categoryLoader.value
                  ? Skeletonizer(
                      enabled: ce.categoryLoader.value,
                      effect: ShimmerEffect(
                        baseColor: const Color.fromARGB(255, 214, 214, 214),
                      ),
                      child: CategoryShimmer(),
                    )
                  : SizedBox(
                      height: 120.h,
                      width: Get.width,
                      child: ListView.separated(
                        separatorBuilder: (context, index) {
                          return Container(
                            width: 10.w,
                          );
                        },
                        itemCount: ce.priorityCategory.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (context, index) {
                          final data = ce.priorityCategory[index];
                          return GestureDetector(
                            onTap: () async {
                              ue.selectedIndex(index);
                              if (index == 0) {
                                await ue.getUserCategoryWiseData(
                                    context: context, categorydata: 'All');
                              } else if (index == 4) {
                                Get.to(
                                  () => OthersEvents(
                                    eventUserOfVendor: ue,
                                  ),
                                );
                              } else {
                                await ue.getUserCategoryWiseData(
                                  context: context,
                                  categorydata: data.id!,
                                );
                              }
                            },
                            child: Obx(() => Container(
                                  width: 70.w,
                                  decoration: BoxDecoration(
                                      boxShadow: ue.selectedIndex.value == index
                                          ? [
                                              BoxShadow(
                                                color: themeColor.withAlpha(
                                                    (0.2 * 255).round()),

                                                blurRadius: 12,
                                                offset: const Offset(4,
                                                    6), // changes position of shadow
                                              )
                                            ]
                                          : [],
                                      borderRadius:
                                          BorderRadius.circular(100.r),
                                      color: ue.selectedIndex.value == index
                                          ? themeColor
                                          : const Color(0xff19246A)
                                              .withAlpha((0.05 * 255).round())),
                                  child: Column(children: [
                                    8.h.verticalSpace,
                                    if (data.eventCategory == 'All' ||
                                        data.eventCategory == 'Other')
                                      Container(
                                        height: 42.h,
                                        width: 42.w,
                                        decoration: const BoxDecoration(
                                            color: whiteColor,
                                            shape: BoxShape.circle),
                                        child: Image.asset(
                                          data.eventCategoryImage!,
                                          scale: 4,
                                        ),
                                      )
                                    else
                                      LoaderImage(
                                        height: 42.h,
                                        width: 42.w,
                                        url: data.eventCategoryImage!,
                                        boxfit: BoxFit.fitWidth,
                                      ),
                                    20.h.verticalSpace,
                                    Text(
                                      data.eventCategory!,
                                      style: TextStyle(
                                          fontSize: 12.sp,
                                          fontWeight: regular,
                                          color: ue.selectedIndex.value == index
                                              ? whiteColor
                                              : const Color(0xff19246A)
                                                  .withAlpha(
                                                      (0.4 * 255).round())),
                                    )
                                  ]),
                                )),
                          );
                        },
                      ),
                    )),
              25.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Upcoming Events",
                    style: TextStyle(
                        fontSize: 22.sp, fontWeight: bold, color: themeColor),
                  ),
                  Obx(() {
                    return ue.getEventOfUser.length > 2
                        ? InkWell(
                            onTap: () {
                              Get.to(() => SuggestedEvents(
                                    eventUserOfVendor: ue,
                                  ));
                              ue.getUserCategoryWiseData(
                                  context: context, categorydata: "All");
                            },
                            child: Text(
                              "View All",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: semiBold,
                                  color: blackColor,
                                  decoration: TextDecoration.underline),
                            ),
                          )
                        : SizedBox.shrink();
                  })
                ],
              ),
              16.h.verticalSpace,
              Obx(() => ue.usersEventLoader.value
                  ? Skeletonizer(
                      enabled: ue.usersEventLoader.value,
                      effect: ShimmerEffect(
                        baseColor: const Color.fromARGB(255, 214, 214, 214),
                      ),
                      child: UpCommingEventShimmer(),
                    )
                  : ue.getEventOfUser.isEmpty
                      ? Container(
                          alignment: Alignment.center,
                          width: 1.sw,
                          child: const Text("No Events Available"))
                      : ListView.separated(
                          physics: NeverScrollableScrollPhysics(),
                          separatorBuilder: (context, index) {
                            return SizedBox(
                              height: 10,
                            );
                          },
                          clipBehavior: Clip.none,
                          itemCount: ue.getEventOfUser.length,
                          shrinkWrap: true,
                          // scrollDirection: Axis.horizontal,
                          itemBuilder: (context, index) {
                            final GetVendorEventUserCategoryModel data =
                                ue.getEventOfUser[index];
                            return GestureDetector(
                              onTap: () {
                                Get.to(() => AttendingScreen(
                                      isFromAttending: false,
                                      data: data,
                                    ));
                              },
                              child: Container(
                                // height: 349.h,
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Stack(
                                        clipBehavior: Clip.none,
                                        children: [
                                          LoaderImage(
                                            width: 1.sw,
                                            url: data.media!.isEmpty
                                                ? ""
                                                : data.media![0].path!,
                                            height: 163.h,
                                            borderRadius: 20,
                                          ),
                                          Positioned(
                                            bottom: -55.h,
                                            right: 20.w,
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Text(
                                                  "Category",
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                                Text(
                                                  data.evenytCategory
                                                          ?.eventCategory
                                                          .toString() ??
                                                      "",
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: regular,
                                                    color:
                                                        const Color(0xff667080),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              GestureDetector(
                                                onTap: () {
                                                  data.favourite == 1
                                                      ? ue.removeFavouriteSuggestedEvent(
                                                          context: context,
                                                          eventid: data.id
                                                              .toString(),
                                                          index: index)
                                                      : ue.createFavouriteSuggestedEvent(
                                                          context: context,
                                                          eventid: data.id
                                                              .toString(),
                                                          index: index);
                                                },
                                                child: Container(
                                                  margin: EdgeInsets.all(15.r),
                                                  height: 32.h,
                                                  width: 32.w,
                                                  decoration:
                                                      const BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: whiteColor,
                                                  ),
                                                  child: Obx(() =>
                                                      ue.likeforSugesstedEvent
                                                                  .value &&
                                                              ue.currentindex
                                                                      .value ==
                                                                  index
                                                          ? Center(
                                                              child: SvgPicture.asset(
                                                                  "assets/images/Path 2635.svg",
                                                                  height: 18.h,
                                                                  width: 18.w,
                                                                  fit: BoxFit
                                                                      .scaleDown,
                                                                  color: const Color(
                                                                      0xffA30100)),
                                                            )
                                                          : Center(
                                                              child: SvgPicture
                                                                  .asset(
                                                                "assets/images/Path 2635.svg",
                                                                height: 18.h,
                                                                width: 18.w,
                                                                fit: BoxFit
                                                                    .scaleDown,
                                                                color: data.favourite ==
                                                                        1
                                                                    ? const Color(
                                                                        0xffA30100)
                                                                    : Colors
                                                                        .grey,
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
                                          ),
                                        ],
                                      ),
                                      16.h.verticalSpace,
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.w),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '${formatDateFromString(data.date!)} - ${data.time}',
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                fontWeight: regular,
                                                color: const Color(0xff667080),
                                              ),
                                            ),
                                            4.h.verticalSpace,
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  data.name!,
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
                                                    data.location!,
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
                                            12.h.verticalSpace,
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "${ue.getEventOfUser[index].eventParticipants!.length} joined",
                                                  style: TextStyle(
                                                    fontSize: 14.sp,
                                                    fontWeight: regular,
                                                    color: grayColor,
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: (ue
                                                                  .getEventOfUser[
                                                                      index]
                                                                  .eventParticipants!
                                                                  .length ==
                                                              1 ||
                                                          ue
                                                                  .getEventOfUser[
                                                                      index]
                                                                  .eventParticipants!
                                                                  .length ==
                                                              2)
                                                      ? 40
                                                      : 60,
                                                  child: Row(
                                                    children: [
                                                      ue.getEventOfUser[index]
                                                                      .eventParticipants !=
                                                                  null &&
                                                              ue
                                                                  .getEventOfUser[
                                                                      index]
                                                                  .eventParticipants!
                                                                  .isNotEmpty
                                                          ? Expanded(
                                                              child:
                                                                  AvatarStack(
                                                                settings:
                                                                    RestrictedAmountPositions(
                                                                  maxAmountItems:
                                                                      4,
                                                                  minCoverage:
                                                                      0.5,
                                                                ),
                                                                height: 28.h,
                                                                avatars: [
                                                                  for (var participant in ue
                                                                      .getEventOfUser[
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
                                                          : const SizedBox
                                                              .shrink(),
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
                                                          data: data,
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
                            );
                          },
                        )),
              25.h.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
