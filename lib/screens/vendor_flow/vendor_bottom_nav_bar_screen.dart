// ignore_for_file: unrelated_type_equality_checks
import 'package:badges/badges.dart' as badges;
import 'package:gopokoloko/controllers/dialogcontroller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_vendor_ticket_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/subscription_controller.dart';
import 'package:gopokoloko/screens/User%20Flow/reported_users.dart';
import 'package:gopokoloko/screens/User%20Flow/subscription_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/user_profile.dart';
import 'package:gopokoloko/screens/vendor_flow/chat_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/event_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/ticket_filter_dialog.dart';
import 'package:gopokoloko/screens/vendor_flow/vendor_home_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/vendor_ticket_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/vendorprofile_screen.dart';
import 'package:gopokoloko/utils/common_methods.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/onpress_widget.dart';
import '../setting.dart';
import 'create_event_screen.dart';
import 'notification_screen.dart';

class VendorBottomNavBar extends StatefulWidget {
  const VendorBottomNavBar({super.key});

  @override
  State<VendorBottomNavBar> createState() => _VendorBottomNavBarState();
}

class _VendorBottomNavBarState extends State<VendorBottomNavBar> {
  final bottomController = Get.put(VendorBottomBar());
  final GlobalKey<ScaffoldState> _key = GlobalKey();
  final DialogController dialogController = Get.put(DialogController());
  final vendorTicketController = Get.put(GetVendorTicketController());
  final createEventController = Get.put(CreateEventController());
  final subscriptionController = Get.put(SubscriptionController());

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
              drawer: const VendorDrawerWidget(),
              backgroundColor: Colors.white,
              bottomNavigationBar: buildMyNavBar(context),
              appBar: bottomController.count == 4
                  ? AppBar(
                      surfaceTintColor: Colors.white,
                      backgroundColor: Colors.white,
                      leading: GestureDetector(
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
                        Padding(
                            padding: EdgeInsets.only(top: 5.h),
                            child: OnPress(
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
                            )),
                        20.w.horizontalSpace
                      ],
                    )
                  : bottomController.count == 0
                      ? AppBar(
                          surfaceTintColor: Colors.transparent,
                          backgroundColor: Colors.white,
                          leading: GestureDetector(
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
                            Padding(
                                padding: EdgeInsets.only(top: 5.h),
                                child: OnPress(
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
                                )),
                            20.w.horizontalSpace
                          ],
                        )
                      : bottomController.count == 1
                          ? AppBar(
                              surfaceTintColor: Colors.transparent,
                              backgroundColor: Colors.white,
                              leading: GestureDetector(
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
                                Padding(
                                    padding: EdgeInsets.only(top: 5.h),
                                    child: Obx(() {
                                      return GestureDetector(
                                          onTap: () {
                                            if (vendorTicketController
                                                .filterOnOff.value) {
                                              vendorTicketController
                                                  .filterOnOff.value = false;
                                            } else {
                                              showDialog(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return const TicketFilterDialog();
                                                  });
                                            }
                                          },
                                          child: vendorTicketController
                                                  .filterOnOff.value
                                              ? Container(
                                                  width: 30.w,
                                                  height: 30.h,
                                                  decoration: BoxDecoration(
                                                      color: themeColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              100.r)),
                                                  child: Icon(
                                                    Icons.close_rounded,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                )
                                              : SvgPicture.asset(
                                                  "assets/images/filtericon.svg"));
                                    })),
                                20.w.horizontalSpace
                              ],
                            )
                          : bottomController.count == 2
                              ? AppBar(
                                  surfaceTintColor: Colors.transparent,
                                  backgroundColor: Colors.white,
                                  leading: GestureDetector(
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
                                    'Events',
                                    style: GoogleFonts.poppins(
                                        fontSize: 22.sp,
                                        color: blackColor,
                                        fontWeight: bold),
                                  ),
                                  actions: [
                                    Padding(
                                        padding: EdgeInsets.only(top: 5.h),
                                        child: OnPress(
                                          onTap: () {
                                            Get.to(() => NotificationScreen());
                                          },
                                          child: Obx(() {
                                            return badges.Badge(
                                              position:
                                                  badges.BadgePosition.topEnd(
                                                      top: -10, end: -10),
                                              badgeContent: Text(
                                                GlobalVaribles.count.value
                                                    .toString(),
                                                style: TextStyle(
                                                    color: Colors.white),
                                              ),
                                              showBadge:
                                                  GlobalVaribles.count.value >
                                                      0,
                                              badgeStyle: badges.BadgeStyle(
                                                  badgeColor: themeColor),
                                              child: Container(
                                                width: 32.w,
                                                decoration: BoxDecoration(
                                                  color: whiteColor,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: Colors.grey
                                                          .withAlpha((0.3 * 255)
                                                              .round()),
                                                      spreadRadius: 5,
                                                      blurRadius: 5,
                                                      offset: const Offset(0,
                                                          3), // changes position of shadow
                                                    ),
                                                  ],
                                                ),
                                                child: Padding(
                                                    padding: EdgeInsets.only(
                                                        top: 5.h),
                                                    child: SvgPicture.asset(
                                                        "assets/icons/Group 11604.svg")),
                                              ),
                                            );
                                          }),
                                        )),
                                    20.w.horizontalSpace
                                  ],
                                )
                              : bottomController.count == 3
                                  ? AppBar(
                                      backgroundColor: whiteColor,
                                      leading: GestureDetector(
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
                                        'Create Event',
                                        style: GoogleFonts.poppins(
                                            fontSize: 22.sp,
                                            color: blackColor,
                                            fontWeight: bold),
                                      ),
                                      actions: [
                                        Padding(
                                            padding: EdgeInsets.only(top: 5.h),
                                            child: OnPress(
                                              onTap: () {
                                                Get.to(
                                                    () => NotificationScreen());
                                              },
                                              child: Obx(() {
                                                return badges.Badge(
                                                  position: badges.BadgePosition
                                                      .topEnd(
                                                          top: -10, end: -10),
                                                  badgeContent: Text(
                                                    GlobalVaribles.count.value
                                                        .toString(),
                                                    style: TextStyle(
                                                        color: Colors.white),
                                                  ),
                                                  showBadge: GlobalVaribles
                                                          .count.value >
                                                      0,
                                                  badgeStyle: badges.BadgeStyle(
                                                      badgeColor: themeColor),
                                                  child: Container(
                                                    width: 32.w,
                                                    decoration: BoxDecoration(
                                                      color: whiteColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10.r),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.grey
                                                              .withAlpha(
                                                                  (0.3 * 255)
                                                                      .round()),
                                                          spreadRadius: 5,
                                                          blurRadius: 5,
                                                          offset: const Offset(
                                                              0,
                                                              3), // changes position of shadow
                                                        ),
                                                      ],
                                                    ),
                                                    child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                top: 5.h),
                                                        child: SvgPicture.asset(
                                                            "assets/icons/Group 11604.svg")),
                                                  ),
                                                );
                                              }),
                                            )),
                                        20.w.horizontalSpace
                                      ],
                                    )
                                  : null,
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
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30.r),
                      topRight: Radius.circular(30.r)),
                  color: darkblue),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: List.generate(5, (index) => bottomBarItem(index)),
            )
          ],
        ),
      ],
    );
  }

  InkWell bottomBarItem(index) {
    return InkWell(
        splashColor: Colors.transparent,
        onTap: () {
          // if (bottomController.bottomList[index]['title'] == "Create" ||
          //     bottomController.bottomList[index]['title'] == "Chat") {
          //   debugPrint("yes");
          //   subscriptionController.checkSubscriptionStatus().then((value) {
          //     if (value) {
          //       createEventController.resetFields();
          //       bottomController.itemSelect(index);
          //     } else {
          //       Get.defaultDialog(
          //         contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
          //         title: "Subscription Required",
          //         titlePadding: EdgeInsets.only(top: 20.h),
          //         titleStyle: GoogleFonts.poppins(
          //           fontSize: 18.sp,
          //           fontWeight: FontWeight.w600,
          //           color: const Color(0xff03071D),
          //         ),
          //         content: SubscriptionPopUpContent(),
          //       );
          //     }
          //   });
          // } else {
          createEventController.resetFields();
          bottomController.itemSelect(index);
          // }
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

class VendorDrawerWidget extends StatelessWidget {
  const VendorDrawerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final bottomController = Get.put(VendorBottomBar());
    final uc = Get.put(UserDetailController());
    final subscriptionController = Get.put(SubscriptionController());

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
                  Get.close(1);
                  if (uc.userDetail.value.role == 'user') {
                    Get.to(() => const UserProfile());
                  } else if (uc.userDetail.value.role == 'vendor') {
                    Get.to(() => const VendorProfileScreen());
                  }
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
                            url: uc.userDetail.value.profileImage == null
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
                            uc.userDetail.value.userName ?? "",
                            style: TextStyle(
                                fontSize: 16.sp,
                                color: themeColor,
                                fontWeight: semiBold),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 40.w),
                          child: Text(
                            uc.userDetail.value.email ?? "",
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
                  // subscriptionController.checkSubscriptionStatus().then((value) {
                  //   if (value) {
                  Get.close(1);
                  bottomController.itemSelect(4);
                  //   } else {
                  //     Get.defaultDialog(
                  //       contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
                  //       title: "Subscription Required",
                  //       titlePadding: EdgeInsets.only(top: 20.h),
                  //       titleStyle: GoogleFonts.poppins(
                  //         fontSize: 18.sp,
                  //         fontWeight: FontWeight.w600,
                  //         color: const Color(0xff03071D),
                  //       ),
                  //       content: SubscriptionPopUpContent(),
                  //     );
                  //   }
                  // });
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
              InkWell(
                enableFeedback: false,
                onTap: () {
                  Get.close(1);
                  Get.to(() => const ReportedUsersScreen());
                },
                child: Container(
                  margin: EdgeInsets.only(left: 40.w, top: 27.h),
                  child: Text(
                    "Reported Users",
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
                margin: EdgeInsets.only(left: 40.w, top: 50.h, right: 200.w),
                width: 132.w,
                height: 50.h,
                child: GestureDetector(
                  onTap: () {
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

class SubscriptionPopUpContent extends StatelessWidget {
  const SubscriptionPopUpContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        20.w.verticalSpace,
        Text(
          'You need an active subscription to create and manage events. Please subscribe to continue.',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: const Color(0xff03071D),
          ),
          textAlign: TextAlign.center,
        ),
        30.h.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            GestureDetector(
              onTap: () {
                Get.close(1);
              },
              child: Container(
                height: 50.h,
                width: 133.w,
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0x18246A33)),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: const Center(
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff03071D)),
                  ),
                ),
              ),
            ),
            12.h.horizontalSpace,
            GestureDetector(
              onTap: () {
                Get.off(() => SubscriptionScreen());
              },
              child: Container(
                height: 50.h,
                width: 133.w,
                decoration: BoxDecoration(
                  color: const Color(0xffA30100),
                  border: Border.all(color: Colors.white),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: const Center(
                  child: Text(
                    'Continue',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class VendorBottomBar extends GetxController {
  var count = 0.obs;
  var bottomList = [
    {
      'title': 'Feed',
      'page': const VendorHomeScreen(),
      'isSelect': true,
      'icon': "assets/images/Iconly-Bold-Home.svg",
      'selectedIcon': "assets/images/Path 2606.svg"
    },
    {
      'title': 'Tickets',
      'page': const VendorTicketScreen(),
      'isSelect': false,
      'icon': "assets/images/ticketsunselected.svg",
      'selectedIcon': "assets/images/ticketselecetd.svg"
    },
    {
      'title': 'Events',
      'page': const EventScreen(),
      'isSelect': false,
      'icon': "assets/images/interestedunselected.svg",
      'selectedIcon': "assets/images/Group 11179.svg"
    },
    {
      'title': 'Create',
      'page': const CreatEventScreen(isEdit: false),
      'isSelect': false,
      'icon': "assets/icons/add_unselected.svg",
      'selectedIcon': "assets/images/Icon ionic-ios-add.svg"
    },
    {
      'title': 'Chat',
      'page': const ChatScreen(
        isvendorflow: true,
      ),
      'isSelect': false,
      'icon': "assets/images/chatunselected.svg",
      'selectedIcon': "assets/images/chatselected.svg"
    },
  ];
  itemSelect(index) {
    count.value = index;
    update();
  }
}
