import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/screens/vendor_flow/vendor_event_detailed_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:share_plus/share_plus.dart';

class EventCard extends StatefulWidget {
  const EventCard({
    super.key,
    required this.cardData,
    required this.index,
    this.width = 288,
    this.height,
    this.participantwidth,
  });

  final GetVendorOwnEventModel cardData;
  final int index;
  final double? width;
  final double? participantwidth;
  final double? height;

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(
        () => EventDetailedScreen(
          data: widget.cardData,
        ),
      ),
      child: Container(
        margin: EdgeInsets.only(top: 20.h),
        height: widget.height?.h,
        width: widget.width!.w,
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
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Column(
              children: [
                LoaderImage(
                  width: 1.sw,
                  url: widget.cardData.media![0].path!,
                  height: 163.h,
                  borderRadius: 20,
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
                            '${formatDateFromString(widget.cardData.date!)} - ${widget.cardData.time}',
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: regular,
                              color: const Color(0xff667080),
                            ),
                          ),
                        ],
                      ),
                      // 4.h.verticalSpace,
                      Text(
                        widget.cardData.name!,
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
                          SvgPicture.asset(
                              "assets/images/Icon material-location-on.svg"),
                          7.w.horizontalSpace,
                          SizedBox(
                            // color: Colors.pink,
                            width: 0.75.sw,
                            child: Text(
                              widget.cardData.location!,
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
                              width: widget.participantwidth,
                              child: Text(
                                "${widget.cardData.eventParticipants!.length} joined",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: regular,
                                  color: grayColor,
                                ),
                              ),
                            ),
                            // const Spacer(),
                            AvatarStack(
                              settings: RestrictedAmountPositions(
                                maxAmountItems: 4,
                                maxCoverage: 0.9,
                                minCoverage: 0.5,
                              ),
                              height: 28.h,
                              width: 28.w,
                              avatars: [
                                for (var item
                                    in widget.cardData.eventParticipants!)
                                  if (item.user!.profileImage != null)
                                    NetworkImage(
                                        "${AppUrl.imageUrl}${item.user!.profileImage}")
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
                10.verticalSpace,
              ],
            ),
            Positioned(
              right: 15,
              top: 150,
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
                    widget.cardData.eventCategory?.eventCategory.toString() ??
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
            Positioned(
              right: 0,
              top: 110,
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
                      border: Border.all(width: 2, color: whiteColor)),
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
      ),
    );
  }
}
