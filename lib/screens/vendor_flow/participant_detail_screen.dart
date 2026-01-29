import 'package:gopokoloko/controllers/vendorcontroller/get_vendor_ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

class ParticipantDetailScreen extends StatefulWidget {
  const ParticipantDetailScreen(
      {super.key,
      required this.participantid,
      required this.eventid,
      this.data});
  final String participantid;
  final String eventid;
  final dynamic data;

  @override
  State<ParticipantDetailScreen> createState() =>
      _ParticipantDetailScreenState();
}

class _ParticipantDetailScreenState extends State<ParticipantDetailScreen> {
  final gc = Get.put(GetVendorTicketController());
  @override
  void initState() {
    gc.getParticipantUserById(
        context: context,
        eventid: widget.eventid,
        participantid: widget.participantid);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return Scaffold(
        appBar: AppBar(
          leading: const GetBack(child: Icon(Icons.arrow_back_rounded)),
          centerTitle: true,
          title: Text(
            'Participants',
            style: GoogleFonts.poppins(
                fontSize: 22.sp,
                color: blackColor,
                fontWeight: FontWeight.w600),
          ),
        ),
        backgroundColor: whiteColor,
        body: Obx(() {
          return gc.participantloader.value
              ? Center(
                  child: SizedBox(
                    height: 0.7.sh,
                    width: 1.sw,
                    child: Utils.spinkitFadingCircle,
                  ),
                )
              : SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 28.w),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              LoaderImage(
                                width: 80.w,
                                url: data.profileImage,
                                height: 80.h,
                                borderRadius: 100,
                              ),
                              16.w.horizontalSpace,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      data.userName,
                                      style: TextStyle(
                                        fontSize: 18.sp,
                                        fontWeight: semiBold,
                                        color: themeColor,
                                      ),
                                    ),
                                    Text(
                                      data.email,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: regular,
                                        color: grayColor,
                                      ),
                                    ),
                                    Text(
                                      data.phoneNumber,
                                      style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: regular,
                                        color: grayColor,
                                      ),
                                    ),
                                    // Text(
                                    //   "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                                    //   style: TextStyle(
                                    //     fontSize: 14.sp,
                                    //     fontWeight: regular,
                                    //     color: grayColor,
                                    //   ),
                                    // ),
                                  ],
                                ),
                              )
                            ],
                          ),
                          10.h.verticalSpace,
                          Divider(
                            height: 32.h,
                            color: darktextColor.withAlpha((0.2 * 255).round()),
                          ),
                          10.h.verticalSpace,
                          ListView.builder(
                            itemCount: gc.participantdetailedtickets.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final data = gc.participantdetailedtickets[index];
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: GestureDetector(
                                  onTap: () {
                                    // Get.to(() => TicketsWithDetailScreen(
                                    //       ticketid: data.id.toString(),
                                    //     ));
                                  },
                                  child: Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    height: 142,
                                    width: 380,
                                    decoration: const BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                            "assets/images/ticketimage.png"),
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        13.verticalSpace,
                                        Text(
                                          formatDateFromString(
                                              data.event!.date.toString()),
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              color: themeColor,
                                              fontWeight: medium),
                                        ),
                                        4.verticalSpace,
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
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
                                                    data.count.toString(),
                                                    style: TextStyle(
                                                      fontSize: 14.sp,
                                                      color: themeColor,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  Text(
                                                    "Sold",
                                                    style: TextStyle(
                                                      fontSize: 20.sp,
                                                      color: themeColor,
                                                      fontWeight:
                                                          FontWeight.bold,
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
                                                data.event!.name.toString(),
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
                                                    data.event!.time.toString(),
                                                    style: TextStyle(
                                                      fontSize: 14.sp,
                                                      color: themeColor,
                                                      fontWeight: semiBold,
                                                      height: 1,
                                                    ),
                                                  ),
                                                  Text(
                                                    getTimeOfDayFromTimeString(
                                                        data.event!.time
                                                            .toString()),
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
                                                      data.event!.location
                                                          .toString(),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize: 10.sp,
                                                        color: themeColor,
                                                        fontWeight: semiBold,
                                                      ),
                                                      textAlign:
                                                          TextAlign.center,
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

                          // Container(
                          //   margin: const EdgeInsets.symmetric(vertical: 5),
                          //   height: 142,
                          //   width: 380,
                          //   decoration: const BoxDecoration(
                          //     image: DecorationImage(
                          //       image: AssetImage("assets/images/ticketimage.png"),
                          //     ),
                          //   ),
                          //   child: Column(
                          //     children: [
                          //       13.verticalSpace,
                          //       Text(
                          //         "5th june,2023",
                          //         style: TextStyle(fontSize: 14.sp, color: themeColor, fontWeight: medium),
                          //       ),
                          //       4.verticalSpace,
                          //       Row(
                          //         mainAxisAlignment: MainAxisAlignment.center,
                          //         children: [
                          //           Container(
                          //             alignment: Alignment.center,
                          //             width: 85,
                          //             height: 85,
                          //             child: Column(
                          //               mainAxisAlignment: MainAxisAlignment.center,
                          //               children: [
                          //                 // Text(
                          //                 //   "2k",
                          //                 //   style: TextStyle(
                          //                 //     fontSize: 12.sp,
                          //                 //     color: themeColor,
                          //                 //     fontWeight: semiBold,
                          //                 //     height: 0.1,
                          //                 //   ),
                          //                 // ),
                          //                 // Text(
                          //                 //   "Sold",
                          //                 //   style: TextStyle(
                          //                 //     fontSize: 20.sp,
                          //                 //     color: themeColor,
                          //                 //     fontWeight: FontWeight.bold,
                          //                 //   ),
                          //                 // ),
                          //                 Text(
                          //                   "2k",
                          //                   style: TextStyle(
                          //                     fontSize: 20.sp,
                          //                     color: themeColor,
                          //                     fontWeight: FontWeight.bold,
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   "Tickets",
                          //                   style: TextStyle(
                          //                     fontSize: 10.sp,
                          //                     color: themeColor,
                          //                     fontWeight: semiBold,
                          //                     height: 0.2,
                          //                   ),
                          //                 )
                          //               ],
                          //             ),
                          //           ),
                          //           20.horizontalSpace,
                          //           Container(
                          //             alignment: Alignment.center,
                          //             width: 85,
                          //             height: 85,
                          //             child: Text(
                          //               "Dancing Competition",
                          //               style: TextStyle(
                          //                 fontSize: 13.sp,
                          //                 color: themeColor,
                          //                 fontWeight: FontWeight.bold,
                          //               ),
                          //               textAlign: TextAlign.center,
                          //             ),
                          //           ),
                          //           20.horizontalSpace,
                          //           SizedBox(
                          //             width: 85,
                          //             height: 85,
                          //             child: Column(
                          //               mainAxisAlignment: MainAxisAlignment.center,
                          //               children: [
                          //                 Text(
                          //                   "AT 09:30",
                          //                   style: TextStyle(
                          //                     fontSize: 14.sp,
                          //                     color: themeColor,
                          //                     fontWeight: semiBold,
                          //                     height: 1,
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   "IN THE AFTERNOON",
                          //                   style: TextStyle(
                          //                     fontSize: 6.sp,
                          //                     color: themeColor,
                          //                     fontWeight: semiBold,
                          //                   ),
                          //                 ),
                          //                 Text(
                          //                   "ABC ENGLAND",
                          //                   style: TextStyle(
                          //                     fontSize: 10.sp,
                          //                     color: themeColor,
                          //                     fontWeight: semiBold,
                          //                   ),
                          //                   textAlign: TextAlign.center,
                          //                 ),
                          //                 Text(
                          //                   "234 Street",
                          //                   style: TextStyle(
                          //                     fontSize: 10.sp,
                          //                     color: themeColor,
                          //                     fontWeight: semiBold,
                          //                   ),
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //         ],
                          //       )
                          //     ],
                          //   ),
                          // ),

                          20.h.verticalSpace,
                        ]),
                  ),
                );
        }));
  }
}
