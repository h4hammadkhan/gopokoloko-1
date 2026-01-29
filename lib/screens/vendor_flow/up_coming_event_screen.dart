import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/widgets/event_card.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class UpComingEventScreen extends StatefulWidget {
  const UpComingEventScreen({super.key});

  @override
  State<UpComingEventScreen> createState() => _UpComingEventScreenState();
}

class _UpComingEventScreenState extends State<UpComingEventScreen> {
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
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back)),
        centerTitle: true,
        title: const Text(
          'Upcoming events',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        surfaceTintColor: Colors.transparent,
      ),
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
            return SizedBox(
              height: 0.8.sh,
              child: Center(
                child: Text(
                  getVendorEventController.allEventsPagingController.value.error
                      .toString(),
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
                participantwidth: 0.6.sw,
              ),
            );
          },
        ),
      ),
    );
  }
}
