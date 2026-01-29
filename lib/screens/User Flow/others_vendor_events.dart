// ignore_for_file: deprecated_member_use

import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/event_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class OthersVendorEvents extends StatefulWidget {
  final GetVendorEventContrller vendorEventContrller;

  const OthersVendorEvents({super.key, required this.vendorEventContrller});

  @override
  State<OthersVendorEvents> createState() => _OthersVendorEventsState();
}

class _OthersVendorEventsState extends State<OthersVendorEvents> {
  @override
  void initState() {
    widget.vendorEventContrller.otherEventsPagingController =
        PagingController(firstPageKey: 1);
    widget.vendorEventContrller.otherEventsPagingController
        .addPageRequestListener((pageKey) {
      widget.vendorEventContrller
          .getUserEvetsByOtherCategory(pageKey: pageKey, context: context);
    });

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
            "Others",
            style: TextStyle(
              fontSize: 21.sp,
              fontWeight: bold,
              color: darktextColor,
            ),
          ),
        ),
        body: PagedListView<int, GetVendorOwnEventModel>.separated(
          shrinkWrap: true,
          pagingController:
              widget.vendorEventContrller.otherEventsPagingController,
          builderDelegate: PagedChildBuilderDelegate(
            firstPageProgressIndicatorBuilder: (context) {
              return SizedBox(
                height: 0.8.sh,
                child: Center(
                  child: Utils.spinkitFadingCircle,
                ),
              );
            },
            newPageProgressIndicatorBuilder: (context) {
              return Center(child: Utils.spinkitFadingCircle);
            },
            firstPageErrorIndicatorBuilder: (context) {
              return Container(
                height: 0.8.sh,
                alignment: Alignment.center,
                child: Text(widget
                    .vendorEventContrller.otherEventsPagingController.error
                    .toString()),
              );
            },
            itemBuilder: (context, item, index) {
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: EventCard(
                  participantwidth: 0.6.sw,
                  cardData: item,
                  index: index,
                ),
              );
            },
          ),
          separatorBuilder: (BuildContext context, int index) {
            return SizedBox(
              height: 10,
            );
          },
        ));
  }
}
