import 'dart:developer';

import 'package:gopokoloko/controllers/userController/purchase_ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/models/userFlowModels/ticket_purchase_model.dart';
import 'package:gopokoloko/screens/User%20Flow/qr_ticket_screen.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class UserTicket extends StatefulWidget {
  const UserTicket({super.key});

  @override
  State<UserTicket> createState() => _UserTicketState();
}

class _UserTicketState extends State<UserTicket> {
  final purchaseTicketController = Get.put(PurchaseTicketController());

  @override
  void initState() {
    purchaseTicketController.pagingController =
        PagingController(firstPageKey: 1);
    purchaseTicketController.pagingController.addPageRequestListener((pageKey) {
      purchaseTicketController.fetchUserTicketApiPagAPI(
          context: Get.context!, pageKey: pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<PurchaseTicketController>();
    Get.delete<PagingController>();
    // tc.pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: PagedListView<int, PurchaseTicketModel>(
          pagingController: purchaseTicketController.pagingController,
          builderDelegate: PagedChildBuilderDelegate(
              firstPageProgressIndicatorBuilder: (context) {
            return SizedBox(
                height: 0.8.sh,
                child: Center(child: Utils.spinkitFadingCircle));
          }, newPageProgressIndicatorBuilder: (context) {
            return Center(child: Utils.spinkitFadingCircle);
          }, itemBuilder: (context, item, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () {
                  // tc.getPurchaseTicketByID(item.id.toString());
                  Get.to(() => QrTicketScreen(
                        eventdata: item,
                      ));
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  height: 142,
                  width: 380,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/ticketimage.png"),
                    ),
                  ),
                  child: Column(
                    children: [
                      13.verticalSpace,
                      Text(
                        formatDateFromString(item.event!.date!),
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
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Text(
                                //   item.ticketCount,
                                //   style: TextStyle(
                                //     fontSize: 12.sp,
                                //     color: themeColor,
                                //     fontWeight: semiBold,
                                //     height: 0.1,
                                //   ),
                                // ),
                                // Text(
                                //   item.ticketType,
                                //   style: TextStyle(
                                //     fontSize: 20.sp,
                                //     color: themeColor,
                                //     fontWeight: FontWeight.bold,
                                //   ),
                                // ),
                                Text(
                                  item.count.toString(),
                                  style: TextStyle(
                                    fontSize: 20.sp,
                                    color: themeColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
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
                              item.event!.name.toString(),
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
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  item.event!.time!,
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: themeColor,
                                    fontWeight: semiBold,
                                    height: 1,
                                  ),
                                ),
                                Text(
                                  getTimeOfDayFromTimeString(item.event!.time!),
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
                                    item.event!.location!,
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
          }),
        )
        // SingleChildScrollView(
        //   child: Obx(() {
        //     return Column(
        //       crossAxisAlignment: CrossAxisAlignment.center,
        //       children: [
        //         24.verticalSpace,
        //         tc.getPurchaseLoaderTicket.value
        //             ? SizedBox(
        //                 height: 0.8.sh,
        //                 child: Center(
        //                   child: Utils.spinkit,
        //                 ),
        //               )
        //             : tc.getBoughtTicket.isEmpty
        //                 ? SizedBox(
        //                     height: 0.8.sh,
        //                     child: const Center(
        //                       child: Text("No Bought ticket available"),
        //                     ),
        //                   )
        //                 : ListView.builder(
        //                     itemCount: tc.getBoughtTicket.length,
        //                     shrinkWrap: true,
        //                     physics: const NeverScrollableScrollPhysics(),
        //                     itemBuilder: (context, index) {
        //                       final item = tc.getBoughtTicket[index];
        //                       return Padding(
        //                         padding: const EdgeInsets.symmetric(horizontal: 20),
        //                         child: GestureDetector(
        //                           onTap: () {
        //                             Get.to(() => QrTicketScreen(
        //                                   eventdata: data,
        //                                 ));
        //                           },
        //                           child: Container(
        //                             margin: const EdgeInsets.symmetric(vertical: 5),
        //                             height: 142,
        //                             width: 380,
        //                             decoration: const BoxDecoration(
        //                               image: DecorationImage(
        //                                 image: AssetImage("assets/images/ticketimage.png"),
        //                               ),
        //                             ),
        //                             child: Column(
        //                               children: [
        //                                 13.verticalSpace,
        //                                 Text(
        //                                   formatDateFromString(data.event!.date!),
        //                                   style: TextStyle(fontSize: 14.sp, color: themeColor, fontWeight: medium),
        //                                 ),
        //                                 4.verticalSpace,
        //                                 Row(
        //                                   mainAxisAlignment: MainAxisAlignment.center,
        //                                   children: [
        //                                     Container(
        //                                       alignment: Alignment.center,
        //                                       width: 85,
        //                                       height: 85,
        //                                       child: Column(
        //                                         mainAxisAlignment: MainAxisAlignment.center,
        //                                         children: [
        //                                           // Text(
        //                                           //   data.ticketCount,
        //                                           //   style: TextStyle(
        //                                           //     fontSize: 12.sp,
        //                                           //     color: themeColor,
        //                                           //     fontWeight: semiBold,
        //                                           //     height: 0.1,
        //                                           //   ),
        //                                           // ),
        //                                           // Text(
        //                                           //   data.ticketType,
        //                                           //   style: TextStyle(
        //                                           //     fontSize: 20.sp,
        //                                           //     color: themeColor,
        //                                           //     fontWeight: FontWeight.bold,
        //                                           //   ),
        //                                           // ),
        //                                           Text(
        //                                             data.count.toString(),
        //                                             style: TextStyle(
        //                                               fontSize: 20.sp,
        //                                               color: themeColor,
        //                                               fontWeight: FontWeight.bold,
        //                                             ),
        //                                           ),
        //                                           Text(
        //                                             "Tickets",
        //                                             style: TextStyle(
        //                                               fontSize: 10.sp,
        //                                               color: themeColor,
        //                                               fontWeight: semiBold,
        //                                               height: 0.2,
        //                                             ),
        //                                           )
        //                                         ],
        //                                       ),
        //                                     ),
        //                                     20.horizontalSpace,
        //                                     Container(
        //                                       alignment: Alignment.center,
        //                                       width: 85,
        //                                       height: 85,
        //                                       child: Text(
        //                                         data.event!.name.toString(),
        //                                         style: TextStyle(
        //                                           fontSize: 16.sp,
        //                                           color: themeColor,
        //                                           fontWeight: FontWeight.bold,
        //                                         ),
        //                                         textAlign: TextAlign.center,
        //                                       ),
        //                                     ),
        //                                     20.horizontalSpace,
        //                                     SizedBox(
        //                                       width: 85,
        //                                       height: 85,
        //                                       child: Column(
        //                                         mainAxisAlignment: MainAxisAlignment.center,
        //                                         children: [
        //                                           Text(
        //                                             data.event!.time!,
        //                                             style: TextStyle(
        //                                               fontSize: 14.sp,
        //                                               color: themeColor,
        //                                               fontWeight: semiBold,
        //                                               height: 1,
        //                                             ),
        //                                           ),
        //                                           Text(
        //                                             getTimeOfDayFromTimeString(data.event!.time!),
        //                                             style: TextStyle(
        //                                               fontSize: 8.sp,
        //                                               color: themeColor,
        //                                               fontWeight: semiBold,
        //                                             ),
        //                                           ),
        //                                           SizedBox(
        //                                             width: 130.w,
        //                                             height: 15.h,
        //                                             child: Text(
        //                                               data.event!.location!,
        //                                               overflow: TextOverflow.ellipsis,
        //                                               style: TextStyle(
        //                                                 fontSize: 10.sp,
        //                                                 color: themeColor,
        //                                                 fontWeight: semiBold,
        //                                               ),
        //                                               textAlign: TextAlign.center,
        //                                             ),
        //                                           ),
        //                                         ],
        //                                       ),
        //                                     ),
        //                                   ],
        //                                 )
        //                               ],
        //                             ),
        //                           ),
        //                         ),
        //                       );

        //                     },
        //                   ),
        //       ],
        //     );
        //   }),
        // ),

        );
  }
}
