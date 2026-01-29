import 'package:gopokoloko/controllers/vendorcontroller/get_vendor_ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/vendormodels/vendor_get_ticket_models.dart';
import 'package:gopokoloko/screens/vendor_flow/tuickets_with_details.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class VendorTicketScreen extends StatefulWidget {
  const VendorTicketScreen({super.key});

  @override
  State<VendorTicketScreen> createState() => _VendorTicketScreenState();
}

class _VendorTicketScreenState extends State<VendorTicketScreen> {
  final vt = Get.put(GetVendorTicketController());

  @override
  void initState() {
    vt.pagingController = PagingController(firstPageKey: 1);
    vt.pagingController.addPageRequestListener((pageKey) {
      vt.getVendorTicketApiPag(pageKey: pageKey, context: context);
    });

    vt.filterTicketsPagingController = PagingController(firstPageKey: 1);
    vt.filterTicketsPagingController.addPageRequestListener((pageKey) {
      vt.getTicketFilterApi(pageKey: pageKey);
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Obx(
        () {
          return vt.filterOnOff.value
              ? PagedListView<int, ModelForVendorGetTicket>(
                  pagingController: vt.filterTicketsPagingController,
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
                          vt.filterTicketsPagingController.value.error
                              .toString(),
                        ),
                      );
                    },
                    itemBuilder: (context, item, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: GestureDetector(
                          onTap: () {
                            Get.to(() => TicketsWithDetailScreen(
                                  ticketid: item.id.toString(),
                                ));
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            height: 142,
                            width: 380,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image:
                                    AssetImage("assets/images/ticketimage.png"),
                              ),
                            ),
                            child: Column(
                              children: [
                                13.verticalSpace,
                                Text(
                                  formatDateFromString(item.date!),
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: themeColor,
                                      fontWeight: medium),
                                ),
                                4.verticalSpace,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      width: 85,
                                      height: 85,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            item.totalSoldTickets.toString(),
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: themeColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "Sold",
                                            style: TextStyle(
                                              fontSize: 20.sp,
                                              color: themeColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          5.verticalSpace,
                                          Text(
                                            "Tickets",
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              color: themeColor,
                                              fontWeight: semiBold,
                                              height: 0.2,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    20.horizontalSpace,
                                    Container(
                                      alignment: Alignment.center,
                                      width: 85,
                                      height: 85,
                                      child: Text(
                                        item.name.toString(),
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: themeColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    20.horizontalSpace,
                                    SizedBox(
                                      width: 85,
                                      height: 85,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            item.time!,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: themeColor,
                                              fontWeight: semiBold,
                                              height: 1,
                                            ),
                                          ),
                                          Text(
                                            getTimeOfDayFromTimeString(
                                                item.time!),
                                            style: TextStyle(
                                              fontSize: 8.sp,
                                              color: themeColor,
                                              fontWeight: semiBold,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 130.w,
                                            height: 15.h,
                                            child: Text(
                                              item.location!,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 10.sp,
                                                color: themeColor,
                                                fontWeight: semiBold,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                )
              : PagedListView<int, ModelForVendorGetTicket>(
                  pagingController: vt.pagingController,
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
                          vt.pagingController.value.error.toString(),
                        ),
                      );
                    },
                    itemBuilder: (context, item, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: GestureDetector(
                          onTap: () {
                            vt.getPurchaseTicketByID(item.id.toString());

                            Get.to(() => TicketsWithDetailScreen(
                                ticketid: item.id.toString()));
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 5),
                            height: 142,
                            width: 380,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image:
                                    AssetImage("assets/images/ticketimage.png"),
                              ),
                            ),
                            child: Column(
                              children: [
                                13.verticalSpace,
                                Text(
                                  formatDateFromString(item.date!),
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: themeColor,
                                      fontWeight: medium),
                                ),
                                4.verticalSpace,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      alignment: Alignment.center,
                                      width: 85,
                                      height: 85,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            item.totalSoldTickets.toString(),
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: themeColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            "Sold",
                                            style: TextStyle(
                                              fontSize: 20.sp,
                                              color: themeColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          5.verticalSpace,
                                          Text(
                                            "Tickets",
                                            style: TextStyle(
                                              fontSize: 10.sp,
                                              color: themeColor,
                                              fontWeight: semiBold,
                                              height: 0.2,
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    20.horizontalSpace,
                                    Container(
                                      alignment: Alignment.center,
                                      width: 85,
                                      height: 85,
                                      child: Text(
                                        item.name.toString(),
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          color: themeColor,
                                          fontWeight: FontWeight.bold,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    20.horizontalSpace,
                                    SizedBox(
                                      width: 85,
                                      height: 85,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            item.time!,
                                            style: TextStyle(
                                              fontSize: 14.sp,
                                              color: themeColor,
                                              fontWeight: semiBold,
                                              height: 1,
                                            ),
                                          ),
                                          Text(
                                            getTimeOfDayFromTimeString(
                                                item.time!),
                                            style: TextStyle(
                                              fontSize: 8.sp,
                                              color: themeColor,
                                              fontWeight: semiBold,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 130.w,
                                            height: 15.h,
                                            child: Text(
                                              item.location!,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 10.sp,
                                                color: themeColor,
                                                fontWeight: semiBold,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
        },
      ),
    );
  }
}
