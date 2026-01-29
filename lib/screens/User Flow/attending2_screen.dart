import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/User%20Flow/user_bottomnavber.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/screens/vendor_flow/chatting_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/view_location_screen.dart';
import 'package:share_plus/share_plus.dart';

class AttendingScreen2 extends StatefulWidget {
  const AttendingScreen2({super.key});

  @override
  State<AttendingScreen2> createState() => _AttendingScreen2State();
}

class _AttendingScreen2State extends State<AttendingScreen2> {
  final bottomController = Get.put(SocialBottomBar());

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  var selectedImage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Container(
          margin: EdgeInsets.only(left: 16.w),
          width: 32.w,
          height: 32.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withAlpha((0.8 * 255).round()),
          ),
          child: const GetBack(
            child: Icon(Icons.keyboard_backspace),
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                margin: EdgeInsets.only(right: 16.w),
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withAlpha((0.8 * 255).round()),
                ),
                child: InkWell(
                  onTap: () {
                    Get.to(() => const ViewLocationScreen());
                  },
                  child: SvgPicture.asset(
                    "assets/icons/Path 2647.svg",
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ),
              InkWell(
                onTap: () => Get.to(() => const ChattingScreen(
                      recieverid: "",
                    )),
                child: Container(
                  margin: EdgeInsets.only(right: 15.w),
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha((0.8 * 255).round()),
                  ),
                  child: SvgPicture.asset(
                    "assets/icons/Path 2637.svg",
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(right: 16.w),
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withAlpha((0.8 * 255).round()),
                ),
                child: InkWell(
                  onTap: () {
                    Share.share('This is some text to share.');
                  },
                  child: SvgPicture.asset(
                    "assets/icons/Path 2636.svg",
                    fit: BoxFit.scaleDown,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      backgroundColor: whiteColor,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Stack(
              children: [
                Container(
                  width: Get.width,
                  height: Get.height * 0.42,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(images[selectedImage].image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 30.h,
                  right: -10,
                  child: SizedBox(
                    height: 80.h,
                    width: Get.width,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      itemCount: images.length,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedImage = index;
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(left: 10.w),
                            height: 62.h,
                            width: 90.w,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(images[index].image),
                                fit: BoxFit.cover,
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                              border: Border.all(width: 2, color: whiteColor),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: Get.height * 0.60,
              width: Get.width,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20.r),
                    topRight: Radius.circular(20.r)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    24.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Music Event",
                              style: TextStyle(
                                  fontSize: 22.sp,
                                  color: themeColor,
                                  fontWeight: semiBold),
                            ),
                            4.h.verticalSpace,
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
                                ),
                              ],
                            ),
                          ],
                        ),
                        SvgPicture.asset(
                          "assets/images/Group 11430.svg",
                          height: 78.h,
                          width: 177.w,
                          fit: BoxFit.scaleDown,
                        ),
                      ],
                    ),
                    16.h.verticalSpace,
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "20th",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: darktextColor,
                                  fontWeight: medium),
                            ),
                            4.h.verticalSpace,
                            Text(
                              "June",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: grayColor,
                                  fontWeight: regular),
                            ),
                          ],
                        ),
                        30.w.horizontalSpace,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Wednesday",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: darktextColor,
                                  fontWeight: medium),
                            ),
                            4.h.verticalSpace,
                            Text(
                              "09:30 PM",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: grayColor,
                                  fontWeight: regular),
                            ),
                          ],
                        ),
                      ],
                    ),
                    14.h.verticalSpace,
                    Text(
                      "About Event",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: darktextColor,
                          fontWeight: semiBold),
                    ),
                    8.h.verticalSpace,
                    Text(
                      "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo dolores et ea rebum. Stet clita kasd gubergren, no sea takimata.",
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: grayColor,
                          fontWeight: regular),
                    ),
                    20.h.verticalSpace,
                    Text(
                      "Speakers",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: darktextColor,
                          fontWeight: semiBold),
                    ),
                    const SpeakerWidget(),
                    20.h.verticalSpace,
                    Text(
                      "Performers",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: darktextColor,
                          fontWeight: semiBold),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SpeakerWidget(),
                        SpeakerWidget(),
                        SpeakerWidget(),
                      ],
                    ),
                    20.h.verticalSpace,
                    Text(
                      "Activities",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: darktextColor,
                          fontWeight: semiBold),
                    ),
                    10.h.verticalSpace,
                    Row(
                      children: [
                        Container(
                          clipBehavior: Clip.hardEdge,
                          height: 180.h,
                          width: 180.w,
                          decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      grayColor.withAlpha((0.4 * 255).round()),
                                  blurRadius: 8,
                                  offset: const Offset(2, 4),

                                  // changes position of shadow
                                ),
                              ],
                              color: whiteColor,
                              borderRadius: BorderRadius.circular(10.r)),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/Rectangle 1457-2.png",
                                  fit: BoxFit.fill,
                                  height: 120.h,
                                  width: 200.w,
                                ),
                                10.h.verticalSpace,
                                Padding(
                                  padding: EdgeInsets.all(4.0.r),
                                  child: Text(
                                    "Lorem ipsum dolor sit amet, consetetur",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        color: darktextColor,
                                        fontWeight: regular),
                                  ),
                                ),
                              ]),
                        ),
                        20.w.horizontalSpace,
                        Container(
                          clipBehavior: Clip.hardEdge,
                          height: 180.h,
                          width: 180.w,
                          decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      grayColor.withAlpha((0.4 * 255).round()),
                                  blurRadius: 8,
                                  offset: const Offset(2, 4),

                                  // changes position of shadow
                                ),
                              ],
                              color: whiteColor,
                              borderRadius: BorderRadius.circular(10.r)),
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/images/Rectangle 1457-2.png",
                                  fit: BoxFit.fill,
                                  height: 120.h,
                                  width: 200.w,
                                ),
                                10.h.verticalSpace,
                                Padding(
                                  padding: EdgeInsets.all(4.0.r),
                                  child: Text(
                                    "Lorem ipsum dolor sit amet, consetetur",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        color: darktextColor,
                                        fontWeight: regular),
                                  ),
                                ),
                              ]),
                        ),
                      ],
                    ),
                    20.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Participants",
                          style: TextStyle(
                              fontSize: 22.sp,
                              color: darktextColor,
                              fontWeight: semiBold),
                        ),
                      ],
                    ),
                    20.h.verticalSpace,
                    AvatarStack(
                      settings: settings,
                      height: 50.h,
                      avatars: [
                        for (var n = 0; n < 10; n++)
                          const AssetImage(
                            "assets/images/Ellipse 121.png",
                          )
                      ],
                    ),
                    20.h.verticalSpace,
                    Row(
                      children: [
                        10.w.horizontalSpace,
                        Container(
                          height: 50.h,
                          width: 50.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                color:
                                    Colors.grey.withAlpha((0.5 * 255).round()),
                                spreadRadius: 5,
                                blurRadius: 7,
                                offset: const Offset(
                                    0, 3), // changes position of shadow
                              ),
                            ],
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
                        20.w.horizontalSpace,
                        SizedBox(
                          height: 50.h,
                          width: 0.7.sw,
                          child: InkWell(
                              onTap: () {
                                // Get.to(() => const Tickets(
                                //   data: ,
                                // ));
                              },
                              child: const Button1(title: "Buy Tickets")),
                        )
                      ],
                    ),
                    20.h.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SpeakerWidget extends StatelessWidget {
  const SpeakerWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 118.w,
      height: 180.h,
      margin: EdgeInsets.only(top: 24.h),
      padding: EdgeInsets.only(top: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: whiteColor,
        boxShadow: [
          BoxShadow(
            color: grayColor.withAlpha((0.4 * 255).round()),
            blurRadius: 8,
            offset: const Offset(2, 4), // changes position of shadow
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: Colors.transparent,
            radius: 35.r,
            child: Image.asset(
              "assets/images/Ellipse 121.png",
              fit: BoxFit.cover,
            ),
          ),
          15.h.verticalSpace,
          Text(
            "John Doe",
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: semiBold,
              color: themeColor,
            ),
          ),
          Text(
            "Sr.Speaker",
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: regular,
              color: grayColor,
            ),
          ),
        ],
      ),
    );
  }
}

class ImageClass {
  final String image;

  ImageClass(this.image);
}

List<ImageClass> images = [
  ImageClass("assets/images/Rectangle 1457-1.png"),
  ImageClass("assets/images/Rectangle 1457-2.png"),
  ImageClass("assets/images/Rectangle 1457.png"),
  ImageClass("assets/images/Rectangle 1457.png"),
];
