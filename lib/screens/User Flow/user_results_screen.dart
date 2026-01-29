// ignore_for_file: deprecated_member_use

import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/searchcontrollers/user_search_controller.dart';
import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/screens/User%20Flow/attending_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:share_plus/share_plus.dart';

class UserResults extends StatefulWidget {
  const UserResults({super.key});

  @override
  State<UserResults> createState() => _UserResultsState();
}

class _UserResultsState extends State<UserResults> {
  final se = Get.put(UserSearchController());
  final ue = Get.put(GetEventUserOfVendor());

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
            "Results",
            style: TextStyle(
                fontSize: 21.sp, fontWeight: bold, color: darktextColor),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: SizedBox(
            height: 1.sh,
            width: Get.width,
            child: se.userSearchLoading.value
                ? Center(
                    child: Utils.spinkitFadingCircle,
                  )
                : se.getSearchList.isEmpty
                    ? const Center(child: Text("No Events Available"))
                    : ListView.builder(
                        clipBehavior: Clip.none,
                        itemCount: se.getSearchList.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          final data = se.getSearchList[index];
                          return GestureDetector(
                            onTap: () {
                              Get.to(() => AttendingScreen(
                                    isFromAttending: false,
                                    data: data,
                                  ));
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 24.h),
                              width: 288.w,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r),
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
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                data.favourite == 1
                                                    ? ue.removefavouriteForSearchListApi(
                                                        context: context,
                                                        eventid:
                                                            data.id.toString(),
                                                        index: index)
                                                    : ue.createfavouriteForSearchListApi(
                                                        context: context,
                                                        eventid:
                                                            data.id.toString(),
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
                                                child: Obx(() => ue
                                                            .likeforSearch
                                                            .value &&
                                                        ue.currentindex.value ==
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
                                                        child: SvgPicture.asset(
                                                          "assets/images/Path 2635.svg",
                                                          height: 18.h,
                                                          width: 18.w,
                                                          fit: BoxFit.scaleDown,
                                                          color:
                                                              data.favourite ==
                                                                      1
                                                                  ? const Color(
                                                                      0xffA30100)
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
                                          child:GestureDetector(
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
                                                      color: whiteColor)),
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
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.w),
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
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                data.name!,
                                                style: TextStyle(
                                                  fontSize: 22.sp,
                                                  fontWeight: bold,
                                                  color: themeColor,
                                                ),
                                              ),
                                              Text(
                                                '\$${data.ticketPrice.toString()}',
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
                                                  data.location!,
                                                  overflow:
                                                      TextOverflow.ellipsis,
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
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "${se.getSearchList[index].eventParticipants!.length} joined",
                                                style: TextStyle(
                                                  fontSize: 14.sp,
                                                  fontWeight: regular,
                                                  color: grayColor,
                                                ),
                                              ),
                                              // .horizontalSpace,
                                              SizedBox(
                                                width: (se
                                                                .getSearchList[
                                                                    index]
                                                                .eventParticipants!
                                                                .length ==
                                                            1 ||
                                                        se
                                                                .getSearchList[
                                                                    index]
                                                                .eventParticipants!
                                                                .length ==
                                                            2)
                                                    ? 40
                                                    : 60,
                                                child: Row(
                                                  children: [
                                                    se.getSearchList[index]
                                                                    .eventParticipants !=
                                                                null &&
                                                            se
                                                                .getSearchList[
                                                                    index]
                                                                .eventParticipants!
                                                                .isNotEmpty
                                                        ? Expanded(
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
                                                                for (var participant in se
                                                                    .getSearchList[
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
                                                      title: "Buy Tickets"))),
                                          16.h.verticalSpace,
                                        ],
                                      ),
                                    )
                                  ]),
                            ),
                          );
                        },
                      ),
          ),
        ));
  }
}
