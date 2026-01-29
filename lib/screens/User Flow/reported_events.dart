// ignore_for_file: deprecated_member_use

import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/report_controller/report_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/models/reported_event_model.dart';
import 'package:gopokoloko/screens/User%20Flow/reported_events_reason.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ReportedEvents extends StatefulWidget {
  const ReportedEvents({
    super.key,
  });
  @override
  State<ReportedEvents> createState() => _ReportedEventsState();
}

class _ReportedEventsState extends State<ReportedEvents> {
  final reportController = Get.put(ReportController());
  @override
  void initState() {
    reportController.reportPagingController = PagingController(firstPageKey: 1);
    reportController.reportPagingController.addPageRequestListener((pageKey) {
      reportController.fetchRepotedEvent(pageKey);
    });

    super.initState();
  }

  RxBool selectFirst = true.obs;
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
            "Reported Events",
            style: TextStyle(
              fontSize: 21.sp,
              fontWeight: bold,
              color: darktextColor,
            ),
          ),
        ),
        body: PagedListView<int, ReportedEventModel>(
            shrinkWrap: true,
            pagingController: reportController.reportPagingController,
            builderDelegate: PagedChildBuilderDelegate(
              firstPageProgressIndicatorBuilder: (context) {
                return SizedBox(
                  height: 0.8.sh,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: themeColor,
                    ),
                  ),
                );
              },
              newPageProgressIndicatorBuilder: (context) {
                return CircularProgressIndicator(
                  color: themeColor,
                );
              },
              firstPageErrorIndicatorBuilder: (context) {
                return Center(
                  child: Text(
                    reportController.reportPagingController.error.toString(),
                  ),
                );
              },
              itemBuilder: (context, item, index) {
                return ReportedEventCard(
                  item: item,
                );
              },
            )));
  }
}

class ReportedEventCard extends StatelessWidget {
  final ReportedEventModel item;

  const ReportedEventCard({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
        // onTap: onTap,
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
                  Positioned(
                    bottom: -60.h,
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
                          item.event?.eventCategory?.eventCategory.toString() ??
                              "",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: regular,
                            color: const Color(0xff667080),
                          ),
                        ),
                      ],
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
                      '${formatDateFromString(item.event!.date!)} ${item.event?.time}',
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: regular,
                        color: const Color(0xff667080),
                      ),
                    ),
                    4.h.verticalSpace,
                    Text(
                      item.event?.name.toString() ?? "",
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
                            item.event?.location.toString() ?? "",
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
                          "${item.totalCount} joined",
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: regular,
                            color: grayColor,
                          ),
                        ),
                      ],
                    ),
                    10.h.verticalSpace,
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 100.w),
                child: Button1(
                  onTap: () {
                    Get.to(() => ReportedEventsReasonScreen(
                          description: item.description.toString(),
                          reason: item.reason.toString(),
                        ));
                  },
                  buttonHeight: 35.h,
                  title: "View Reason",
                ),
              ),
              15.verticalSpace,
            ]),
          ),
        ),
      ),
    );
  }
}
