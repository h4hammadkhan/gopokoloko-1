import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:video_player/video_player.dart';

class MusicEventScreen extends StatefulWidget {
  const MusicEventScreen({super.key});

  @override
  State<MusicEventScreen> createState() => _MusicEventScreenState();
}

class _MusicEventScreenState extends State<MusicEventScreen> {
  late VideoPlayerController _controller;
  bool isSelected = true;
  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(
      Uri.parse(
          'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),
    )..initialize().then((_) {
        // _controller.play();
        _controller.setLooping(true);
        // Ensure the first frame is shown after the video is initialized
        setState(() {});
      });
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

  void delay() {
    _controller.value.isPlaying
        ? Future.delayed(
            const Duration(milliseconds: 500),
            () {
              setState(() {
                isSelected = true;
              });
            },
          )
        : Future.delayed(
            const Duration(seconds: 2),
            () {
              setState(() {
                isSelected = false;
              });
            },
          );
  }

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  var selectedImage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Stack(
              children: [
                _controller.value.isInitialized
                    ? GestureDetector(
                        onTap: () {
                          setState(() {
                            delay();
                            _controller.value.isPlaying
                                ? _controller.pause()
                                : _controller.play();
                          });
                        },
                        child: SizedBox(
                            height: MediaQuery.of(context).size.height * 0.60,
                            child: VideoPlayer(_controller)))
                    : const CircularProgressIndicator(),
                Positioned(
                  right: 190.w,
                  top: 190.h,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _controller.value.isPlaying
                            ? _controller.pause()
                            : _controller.play();
                      });
                    },
                    child: Visibility(
                      visible: isSelected,
                      child: Icon(
                        _controller.value.isPlaying
                            ? Icons.pause_circle_filled_rounded
                            : Icons.play_circle_fill_outlined,
                        size: 50,
                        color: whiteColor,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: Get.height * 0.45,
              width: Get.width,
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              decoration: BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50.r),
                    topRight: Radius.circular(50.r)),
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
                            Text(
                              "3k Viewers",
                              style: TextStyle(
                                  fontSize: 14.sp,
                                  color: grayColor,
                                  fontWeight: regular),
                            ),
                            10.h.verticalSpace,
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
                      ],
                    ),
                    16.h.verticalSpace,
                    AvatarStack(
                      settings: settings,
                      height: 40.h,
                      avatars: [
                        for (var n = 0; n < 10; n++)
                          const AssetImage(
                            "assets/images/Ellipse 121.png",
                          )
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
