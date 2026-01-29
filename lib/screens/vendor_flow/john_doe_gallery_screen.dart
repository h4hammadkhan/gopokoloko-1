import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';

class JohnDoeGallery extends StatefulWidget {
  const JohnDoeGallery({super.key});

  @override
  State<JohnDoeGallery> createState() => _JohnDoeGalleryState();
}

class _JohnDoeGalleryState extends State<JohnDoeGallery> {
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: whiteColor,
          leading: const GetBack(child: Icon(Icons.arrow_back_rounded)),
          centerTitle: true,
          title: Text(
            'John Doe',
            style: GoogleFonts.poppins(
                fontSize: 22.sp,
                color: blackColor,
                fontWeight: FontWeight.w600),
          ),
          surfaceTintColor: Colors.transparent,
        ),
        backgroundColor: whiteColor,
        body: SingleChildScrollView(
          child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 28.w),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    56.h.verticalSpace,
                    Text(
                      "Service 01",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: themeColor,
                          fontWeight: semiBold),
                    ),
                    10.h.verticalSpace,
                    Text(
                      "Anna Baker",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: themeColor,
                          fontWeight: semiBold),
                    ),
                    Text(
                      "abc123@gmail.Com",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: grayColor,
                          fontWeight: regular),
                    ),
                    5.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.phone,
                          color: blackColor,
                          size: 20.r,
                        ),
                        7.w.horizontalSpace,
                        Text(
                          "123 - 123 - 1233",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: regular,
                            color: const Color(0xff03071D),
                          ),
                        )
                      ],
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
                    15.h.verticalSpace,
                    Text(
                      "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo dolores et ea rebum. Stet clita kasd.",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: regular,
                        color: darktextColor,
                      ),
                    ),
                    20.h.verticalSpace,
                    Text(
                      "Gallery",
                      style: TextStyle(
                          fontSize: 22.sp,
                          color: themeColor,
                          fontWeight: semiBold),
                    ),
                    20.h.verticalSpace,
                    GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 0.55,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15),
                      clipBehavior: Clip.none,
                      itemCount: image.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            selectedIndex = index;
                            setState(() {});
                          },
                          child: Container(
                              clipBehavior: Clip.hardEdge,
                              width: 118.w,
                              margin: selectedIndex == index
                                  ? EdgeInsets.all(5.r)
                                  : null,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                      color: Colors.grey.withAlpha((0.5 * 255).round()),
                                      blurRadius: 8,
                                      spreadRadius: 0,
                                      offset: const Offset(2, 4))
                                ],
                                // color: Colors.red,
                                image: DecorationImage(
                                    image: AssetImage(image[index]),
                                    fit: BoxFit.cover),
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: selectedIndex == index
                                  ? const Center(
                                      child: Icon(
                                        Icons.play_circle_filled_rounded,
                                        color: whiteColor,
                                        size: 50,
                                      ),
                                    )
                                  : null),
                        );
                      },
                    ),
                  ])),
        ));
  }

  List<String> image = [
    "assets/images/Rectangle 1468.png",
    "assets/images/Rectangle 1469.png",
    "assets/images/Rectangle 1470.png",
    "assets/images/Rectangle 1471.png"
  ];
}
