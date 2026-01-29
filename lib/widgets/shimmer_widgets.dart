import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';

class UpCommingEventShimmer extends StatelessWidget {
  const UpCommingEventShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      clipBehavior: Clip.none,
      itemCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(top: 20.h),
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
            children: [
              Container(
                width: 1.sw,
                height: 163.h,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(20.r)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Image.asset(
                    "assets/images/img1.png",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              12.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'formated date and time',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: regular,
                            color: const Color(0xff667080),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Category heading",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "category",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: regular,
                                color: const Color(0xff667080),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    // 4.h.verticalSpace,
                    Text(
                      "event name",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: bold,
                        color: themeColor,
                      ),
                    ),
                    10.h.verticalSpace,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 0.75.sw,
                          child: Text(
                            "location icon and event location here",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: regular,
                              color: const Color(0xff03071D),
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ),
                      ],
                    ),
                    12.h.verticalSpace,
                    SizedBox(
                      width: 1.sw,
                      child: Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                            child: Text(
                              "0 joined",
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: regular,
                                color: grayColor,
                              ),
                            ),
                          ),
                          // const Spacer(),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              10.verticalSpace,
            ],
          ),
        );
      },
    );
  }
}

class CategoryShimmer extends StatelessWidget {
  const CategoryShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120.h,
      width: Get.width,
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return Container(
            width: 10.w,
          );
        },
        itemCount: 5,
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Container(
            width: 70.w,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
                color: const Color(0xff19246A).withAlpha((0.05 * 255).round())),
            child: Column(children: [
              8.h.verticalSpace,
              Container(
                height: 50.h,
                width: 50.w,
                decoration: BoxDecoration(
                  color: whiteColor,
                  shape: BoxShape.circle,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(100.r),
                  child: Image.asset(
                    "assets/images/img1.png",
                    scale: 1,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              20.h.verticalSpace,
              Text(
                "Text",
                style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: regular,
                    color:
                        const Color(0xff19246A).withAlpha((0.4 * 255).round())),
              )
            ]),
          );
        },
      ),
    );
  }
}
