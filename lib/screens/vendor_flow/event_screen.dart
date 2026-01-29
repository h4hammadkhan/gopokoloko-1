import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/widgets/event_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({super.key});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  final getVendorEventController = Get.put(GetVendorEventContrller());

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );

  @override
  void initState() {
    getVendorEventController.allEventsPagingController =
        PagingController(firstPageKey: 1);
    getVendorEventController.allEventsPagingController
        .addPageRequestListener((pageKey) {
      getVendorEventController.fetchAllOwnEventList(pageKey: pageKey);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: PagedListView<int, GetVendorOwnEventModel>(
        pagingController: getVendorEventController.allEventsPagingController,
        shrinkWrap: true,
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
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              height: 0.8.sh,
              child: Center(
                child: Text(
                  getVendorEventController.allEventsPagingController.value.error
                      .toString(),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          },
          itemBuilder: (context, item, index) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: EventCard(
                cardData: item,
                index: index,
                participantwidth: 0.4.sw,
              ),
            );
          },
        ),
      ),
    );
  }
}
