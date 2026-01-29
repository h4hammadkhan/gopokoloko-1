import 'package:gopokoloko/controllers/notification%20controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/notification_model.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';


class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationController notificationController =
      Get.put(NotificationController());

  @override
  void initState() {
    notificationController.pagingController = PagingController(firstPageKey: 1);
    notificationController.pagingController.addPageRequestListener((pageKey) {
      notificationController.fetchNotification(pageKey: pageKey);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back)),
        centerTitle: true,
        title: Text(
          "Notifications",
          style: TextStyle(
              fontSize: 21.sp, fontWeight: bold, color: darktextColor),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w),
        child: PagedListView<int, NotificatioModel>(
          shrinkWrap: true,
          pagingController: notificationController.pagingController,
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
              return Center(
                child: CircularProgressIndicator(
                  color: themeColor,
                ),
              );
            },
            firstPageErrorIndicatorBuilder: (context) {
              return SizedBox(
                height: 0.8.sh,
                child: Center(
                  child: Text(
                    notificationController.pagingController.value.error
                        .toString(),
                  ),
                ),
              );
            },
            itemBuilder: (context, item, index) {
              return Container(
                margin: EdgeInsets.only(top: 20.h),
                padding: EdgeInsets.all(20.r),
                // height: 137.h,
                width: Get.width,
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: mblue.withAlpha((0.5 * 255).round()),
                  ),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.type.toString(),
                      style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: medium,
                          color: themeColor),
                    ),
                    Text(
                      item.text.toString(),
                      style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: regular,
                          color: darktextColor),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
