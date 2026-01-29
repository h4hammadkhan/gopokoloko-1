import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';

class ReportedEventsReasonScreen extends StatefulWidget {
  final String title;
  final String description;
  final String reason;
  const ReportedEventsReasonScreen(
      {super.key,
      required this.description,
      required this.reason,
      this.title = "Event"});

  @override
  State<ReportedEventsReasonScreen> createState() =>
      _ReportedEventsReasonScreenState();
}

class _ReportedEventsReasonScreenState
    extends State<ReportedEventsReasonScreen> {
  @override
  void initState() {
    super.initState();
  }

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
            "Reported ${widget.title}",
            style: TextStyle(
              fontSize: 21.sp,
              fontWeight: bold,
              color: darktextColor,
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              15.verticalSpace,
              Text(
                "Reason",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: medium,
                  color: themeColor,
                ),
              ),
              4.verticalSpace,
              Text(
                widget.reason,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: regular,
                ),
              ),
              20.verticalSpace,
              Text(
                "Description",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: medium,
                  color: themeColor,
                ),
              ),
              4.verticalSpace,
              Text(
                widget.description,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: regular,
                ),
              ),
            ],
          ),
        ));
  }
}
