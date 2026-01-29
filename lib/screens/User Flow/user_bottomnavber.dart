// ignore_for_file: unrelated_type_equality_checks

import 'dart:developer';

import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/screens/User%20Flow/blocked_vendors.dart';
import 'package:gopokoloko/screens/User%20Flow/favorite2_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/reported_events.dart';
import 'package:gopokoloko/screens/User%20Flow/reported_vendors.dart';
import 'package:gopokoloko/screens/User%20Flow/upcoming_events.dart';
import 'package:gopokoloko/screens/User%20Flow/user_home_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/user_profile.dart';
import 'package:gopokoloko/screens/User%20Flow/user_ticket_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/memories.dart';
import 'package:gopokoloko/screens/setting.dart';
import 'package:gopokoloko/screens/vendor_flow/chat_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/notification_screen.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

import 'package:badges/badges.dart' as badges;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/onpress_widget.dart';
import '../../utils/common_methods.dart';

class UserBottomNavBar extends StatefulWidget {
  const UserBottomNavBar({super.key});

  @override
  State<UserBottomNavBar> createState() => _UserBottomNavBarState();
}

class _UserBottomNavBarState extends State<UserBottomNavBar> {
  final bottomController = Get.put(SocialBottomBar());
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {},
      child: GetBuilder(
          init: bottomController,
          builder: (controller) {
            return Scaffold(
              key: _key,
              drawer: const UserDrawerWidget(),
              backgroundColor: Colors.white,
              bottomNavigationBar: buildMyNavBar(context),
              appBar: bottomController.count == 2
                  ? null
                  : bottomController.count == 0
                      ? AppBar(
                          backgroundColor: Colors.white,
                          surfaceTintColor: Colors.transparent,
                          leading: InkWell(
                            onTap: () {
                              _key.currentState!.openDrawer();
                            },
                            child: SvgPicture.asset(
                              "assets/icons/Component 4 – 2.svg",
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                          centerTitle: true,
                          title: Text(
                            textAlign: TextAlign.center,
                            'Home',
                            style: GoogleFonts.poppins(
                                fontSize: 22.sp,
                                color: blackColor,
                                fontWeight: bold),
                          ),
                          actions: [
                            OnPress(
                              onTap: () {
                                Get.to(() => NotificationScreen());
                              },
                              child: Obx(() {
                                return badges.Badge(
                                  position: badges.BadgePosition.topEnd(
                                      top: -10, end: -10),
                                  badgeContent: Text(
                                    GlobalVaribles.count.value.toString(),
                                    style: TextStyle(color: Colors.white),
                                  ),
                                  showBadge: GlobalVaribles.count.value > 0,
                                  badgeStyle:
                                      badges.BadgeStyle(badgeColor: themeColor),
                                  child: Container(
                                    width: 32.w,
                                    decoration: BoxDecoration(
                                      color: whiteColor,
                                      borderRadius: BorderRadius.circular(10.r),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey
                                              .withAlpha((0.3 * 255).round()),
                                          spreadRadius: 5,
                                          blurRadius: 5,
                                          offset: const Offset(0,
                                              3), // changes position of shadow
                                        ),
                                      ],
                                    ),
                                    child: Padding(
                                        padding: EdgeInsets.only(top: 5.h),
                                        child: SvgPicture.asset(
                                            "assets/icons/Group 11604.svg")),
                                  ),
                                );
                              }),
                            ),
                            20.w.horizontalSpace
                          ],
                        )
                      : bottomController.count == 1
                          ? AppBar(
                              backgroundColor: Colors.white,
                              surfaceTintColor: Colors.transparent,
                              leading: InkWell(
                                onTap: () {
                                  _key.currentState!.openDrawer();
                                },
                                child: SvgPicture.asset(
                                  "assets/icons/Component 4 – 2.svg",
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                              centerTitle: true,
                              title: Text(
                                textAlign: TextAlign.center,
                                'Tickets',
                                style: GoogleFonts.poppins(
                                    fontSize: 22.sp,
                                    color: blackColor,
                                    fontWeight: bold),
                              ),
                              actions: [
                                OnPress(
                                  onTap: () {
                                    Get.to(() => NotificationScreen());
                                  },
                                  child: Obx(() {
                                    return badges.Badge(
                                      position: badges.BadgePosition.topEnd(
                                          top: -10, end: -10),
                                      badgeContent: Text(
                                        GlobalVaribles.count.value.toString(),
                                        style: TextStyle(color: Colors.white),
                                      ),
                                      showBadge: GlobalVaribles.count.value > 0,
                                      badgeStyle: badges.BadgeStyle(
                                          badgeColor: themeColor),
                                      child: Container(
                                        width: 32.w,
                                        decoration: BoxDecoration(
                                          color: whiteColor,
                                          borderRadius:
                                              BorderRadius.circular(10.r),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withAlpha(
                                                  (0.3 * 255).round()),
                                              spreadRadius: 5,
                                              blurRadius: 5,
                                              offset: const Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                        ),
                                        child: Padding(
                                            padding: EdgeInsets.only(top: 5.h),
                                            child: SvgPicture.asset(
                                                "assets/icons/Group 11604.svg")),
                                      ),
                                    );
                                  }),
                                ),
                                20.w.horizontalSpace
                              ],
                            )
                          : bottomController.count == 2
                              ? AppBar(
                                  backgroundColor: Colors.white,
                                  surfaceTintColor: Colors.transparent,
                                  leading: InkWell(
                                    onTap: () {
                                      _key.currentState!.openDrawer();
                                    },
                                    child: SvgPicture.asset(
                                      "assets/icons/Component 4 – 2.svg",
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                  centerTitle: true,
                                  title: Text(
                                    textAlign: TextAlign.center,
                                    'Live',
                                    style: GoogleFonts.poppins(
                                        fontSize: 22.sp,
                                        color: blackColor,
                                        fontWeight: bold),
                                  ),
                                  actions: [
                                    OnPress(
                                      onTap: () {
                                        Get.to(() => NotificationScreen());
                                      },
                                      child: Obx(() {
                                        return badges.Badge(
                                          position: badges.BadgePosition.topEnd(
                                              top: -10, end: -10),
                                          badgeContent: Text(
                                            GlobalVaribles.count.value
                                                .toString(),
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                          showBadge:
                                              GlobalVaribles.count.value > 0,
                                          badgeStyle: badges.BadgeStyle(
                                              badgeColor: themeColor),
                                          child: Container(
                                            width: 32.w,
                                            decoration: BoxDecoration(
                                              color: whiteColor,
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey.withAlpha(
                                                      (0.3 * 255).round()),
                                                  spreadRadius: 5,
                                                  blurRadius: 5,
                                                  offset: const Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                            ),
                                            child: Padding(
                                                padding:
                                                    EdgeInsets.only(top: 5.h),
                                                child: SvgPicture.asset(
                                                    "assets/icons/Group 11604.svg")),
                                          ),
                                        );
                                      }),
                                    ),
                                    20.w.horizontalSpace
                                  ],
                                )
                              : AppBar(
                                  backgroundColor: Colors.white,
                                  surfaceTintColor: Colors.transparent,
                                  leading: InkWell(
                                    onTap: () {
                                      _key.currentState!.openDrawer();
                                    },
                                    child: SvgPicture.asset(
                                      "assets/icons/Component 4 – 2.svg",
                                      fit: BoxFit.scaleDown,
                                    ),
                                  ),
                                  centerTitle: true,
                                  title: Text(
                                    textAlign: TextAlign.center,
                                    'Chats',
                                    style: GoogleFonts.poppins(
                                        fontSize: 22.sp,
                                        color: blackColor,
                                        fontWeight: bold),
                                  ),
                                  actions: [
                                    OnPress(
                                      onTap: () {
                                        Get.to(() => NotificationScreen());
                                      },
                                      child: Obx(() {
                                        return badges.Badge(
                                          position: badges.BadgePosition.topEnd(
                                              top: -10, end: -10),
                                          badgeContent: Text(
                                            GlobalVaribles.count.value
                                                .toString(),
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                          showBadge:
                                              GlobalVaribles.count.value > 0,
                                          badgeStyle: badges.BadgeStyle(
                                              badgeColor: themeColor),
                                          child: Container(
                                            width: 32.w,
                                            decoration: BoxDecoration(
                                              color: whiteColor,
                                              borderRadius:
                                                  BorderRadius.circular(10.r),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey.withAlpha(
                                                      (0.3 * 255).round()),
                                                  spreadRadius: 5,
                                                  blurRadius: 5,
                                                  offset: const Offset(0,
                                                      3), // changes position of shadow
                                                ),
                                              ],
                                            ),
                                            child: Padding(
                                                padding:
                                                    EdgeInsets.only(top: 5.h),
                                                child: SvgPicture.asset(
                                                    "assets/icons/Group 11604.svg")),
                                          ),
                                        );
                                      }),
                                    ),
                                    20.w.horizontalSpace
                                  ],
                                ),
              body: controller.bottomList[bottomController.count.value]['page']
                  as Widget,
            );
          }),
    );
  }

  buildMyNavBar(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              height: 89.h,
              // width: 382.w,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30.r),
                    topRight: Radius.circular(30.r),
                  ),
                  color: darkblue),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(4, (index) => bottomBarItem(index)),
            )

            // 40.h.verticalSpace
          ],
        ),
      ],
    );
  }

  InkWell bottomBarItem(index) {
    return InkWell(
        splashColor: Colors.transparent,
        onTap: () {
          bottomController.itemSelect(index);
        },
        child: Column(
          children: [
            Column(
              children: [
                bottomController.count == index
                    ? SizedBox(
                        height: 30.h,
                        child: SvgPicture.asset(
                          bottomController.bottomList[index]['selectedIcon']
                              .toString(),
                          // colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                        ),
                      )
                    : SizedBox(
                        height: 30.h,
                        child: SvgPicture.asset(
                          bottomController.bottomList[index]['icon'].toString(),
                        ),
                      ),
                10.verticalSpace,
                bottomController.count == index
                    ? Text(
                        '${bottomController.bottomList[index]['title']}',
                        style: TextStyle(color: Colors.white, fontSize: 10.sp),
                      )
                    : Text(
                        '${bottomController.bottomList[index]['title']}',
                        style: TextStyle(color: mgrey, fontSize: 10.sp),
                      )
              ],
            ),
            10.verticalSpace,
          ],
        ));
  }
}

class SocialBottomBar extends GetxController {
  var count = 0.obs;
  var bottomList = [
    {
      'title': 'Feed',
      'page': const UserFeed(),
      'isSelect': true,
      'icon': "assets/images/Iconly-Bold-Home.svg",
      'selectedIcon': "assets/images/Path 2606.svg"
    },
    {
      'title': 'Ticket',
      'page': const UserTicket(),
      'isSelect': false,
      'icon': "assets/images/ticketsunselected.svg",
      'selectedIcon': "assets/images/ticketselecetd.svg"
    },
    {
      'title': 'Memories',
      'page': const Memories(),
      'isSelect': false,
      'icon': "assets/images/unselectedmemories.svg",
      'selectedIcon': "assets/images/selectedmemories.svg"
    },
    {
      'title': 'Chat',
      'page': const ChatScreen(
        isvendorflow: false,
      ),
      'isSelect': false,
      'icon': "assets/images/chatunselected.svg",
      'selectedIcon': "assets/images/chatselected.svg"
    },
    // {
    //   'title': 'Interested',
    //   'page': const InteretedScreen(),
    //   'isSelect': false,
    //   'icon': "assets/images/interestedunselected.svg",
    //   'selectedIcon': "assets/images/Group 11179.svg"
    // },
  ];
  itemSelect(index) {
    count.value = index;
    update();
  }
}

class UserDrawerWidget extends StatelessWidget {
  const UserDrawerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bottomController = Get.put(SocialBottomBar());
    final uc = Get.put(UserDetailController());

    return SizedBox(
      height: 0.89.sh,
      child: Drawer(
          width: 350.w,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          child: ListView(
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(() => const UserProfile());
                  // if (flow == 1) {
                  //   Get.to(() => const ServiceProfile());
                  // } else if (flow == 2) {
                  //   Get.to(() => const VendorProfileScreen());
                  // } else {
                  //   Get.to(() => const service_provider_profile.Profile());
                  // }
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 35, right: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          LoaderImage(
                            otherUrl: false,
                            width: 60.w,
                            url: (uc.userDetail.value.profileImage == null)
                                ? 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/No_image_available.svg/1200px-No_image_available.svg.png'
                                : uc.userDetail.value.profileImage!,
                            height: 60.h,
                            borderRadius: 100,
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  margin: EdgeInsets.only(bottom: 40.h),
                                  child: const Icon(
                                    Icons.close,
                                    color: grayColor,
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 11.h, left: 40.w),
                          child: Text(
                            uc.userDetail.value.userName!,
                            style: TextStyle(
                                fontSize: 16.sp,
                                color: themeColor,
                                fontWeight: semiBold),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 40.w),
                          child: Text(
                            uc.userDetail.value.email!,
                            style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: regular,
                                color: grayColor),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              InkWell(
                enableFeedback: false,
                onTap: () {
                  Get.close(1);
                  bottomController.itemSelect(0);
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Home",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),

              InkWell(
                enableFeedback: false,
                onTap: () {
                  final ue = Get.put(GetEventUserOfVendor());
                  Get.to(() => UpcomingEvents(
                        eventUserOfVendor: ue,
                      ));
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Events",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),

              InkWell(
                enableFeedback: false,
                onTap: () {
                  Get.close(1);
                  Get.to(() => const Favorite2());
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Favorite",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),
              InkWell(
                enableFeedback: false,
                onTap: () {
                  Get.close(1);
                  bottomController.itemSelect(3);
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Chat",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),
              InkWell(
                enableFeedback: false,
                onTap: () {
                  // Get.close(1);
                  // bottomController.itemSelect(2);
                  Get.to(() => ReportedEvents());
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Reported Events",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),
              InkWell(
                enableFeedback: false,
                onTap: () {
                  Get.to(() => ReportedVendorsScreen());
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Reported Vendors",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),
              InkWell(
                enableFeedback: false,
                onTap: () {
                  Get.to(() => BlockedVendorsScreen());
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Blocked Vendors",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),
              // InkWell(
              //   enableFeedback: false,
              //   onTap: () {
              //     Get.close(1);
              //     Get.to(() => const SubscriptionScreen());
              //   },
              //   child: Container(
              //     margin: EdgeInsets.only(left: 40.w, top: 27.h),
              //     child: Text(
              //       "Subscription",
              //       style: TextStyle(fontSize: 16.sp, fontWeight: semiBold, color: Colors.black.withAlpha((0.4 * 255).round())),
              //     ),
              //   ),
              // ),
              // InkWell(
              //   enableFeedback: false,
              //   onTap: () {
              //     Get.close(1);
              //     Get.to(() => const UserProfile());
              //   },
              //   child: Container(
              //     margin: EdgeInsets.only(left: 40.w, top: 27.h),
              //     child: Text(
              //       "Profile",
              //       style: TextStyle(fontSize: 16.sp, fontWeight: semiBold, color: Colors.black.withAlpha((0.4 * 255).round())),
              //     ),
              //   ),
              // ),
              InkWell(
                enableFeedback: false,
                onTap: () {
                  Get.close(1);
                  Get.to(() => const Setting());
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Settings",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: semiBold,
                        color: Colors.black.withAlpha((0.4 * 255).round())),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                    left: 40.w, top: 50.h, right: 200.w, bottom: 50.h),
                width: 132.w,
                height: 50.h,
                child: GestureDetector(
                  onTap: () {
                    // Get.close(1);
                    signOutDialog(context);
                  },
                  child: const Button1(title: "Logout"),
                ),
              ),
            ],
          )),
    );
  }
}
