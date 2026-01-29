import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/vendorcontroller/subscription_controller.dart';
import 'package:gopokoloko/screens/User%20Flow/subscription_screen.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/screens/vendor_flow/create_event_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/participants_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/tuickets_with_details.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:gopokoloko/widgets/vendor_date_and_time_format.dart';
import 'package:share_plus/share_plus.dart';

class EventDetailedScreen extends StatefulWidget {
  final GetVendorOwnEventModel data;
  const EventDetailedScreen({super.key, required this.data});

  @override
  State<EventDetailedScreen> createState() => _EventDetailedScreenState();
}

class _EventDetailedScreenState extends State<EventDetailedScreen> {
  final eventController = Get.put(CreateEventController());
  final uc = Get.put(UserDetailController());
  final subscriptionController = Get.put(SubscriptionController());

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  var selectedImage = 0;

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final dateTime =
        dateTimeOfEvent(date: data.date.toString(), time: data.time.toString());
    return Scaffold(
        extendBodyBehindAppBar: true,
        extendBody: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          leading: Container(
            margin: EdgeInsets.only(left: 16.w),
            width: 32.w,
            height: 32.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withAlpha((0.8 * 255).round()),
            ),
            child: const GetBack(
              child: Icon(Icons.keyboard_backspace),
            ),
          ),
          actions: [
            Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (data.userId == uc.userDetail.value.id.toString())
                      InkWell(
                        onTap: () {
                          // subscriptionController
                          //     .checkSubscriptionStatus()
                          //     .then((value) {
                          //   if (value) {
                          eventController.addEditEventData(data: data);
                          Get.to(
                            () => CreatEventScreen(
                              isEdit: true,
                              eventid: data.id,
                            ),
                          );
                          //   } else {
                          //     Get.defaultDialog(
                          //       contentPadding:
                          //           EdgeInsets.symmetric(horizontal: 20.w),
                          //       title: "Subscription Required",
                          //       titlePadding: EdgeInsets.only(top: 20.h),
                          //       titleStyle: GoogleFonts.poppins(
                          //         fontSize: 18.sp,
                          //         fontWeight: FontWeight.w600,
                          //         color: const Color(0xff03071D),
                          //       ),
                          //       content: Column(
                          //         children: [
                          //           20.w.verticalSpace,
                          //           Text(
                          //             'You need an active subscription to create and manage events. Please subscribe to continue.',
                          //             style: GoogleFonts.poppins(
                          //               fontSize: 16,
                          //               fontWeight: FontWeight.w400,
                          //               color: const Color(0xff03071D),
                          //             ),
                          //             textAlign: TextAlign.center,
                          //           ),
                          //           30.h.verticalSpace,
                          //           Row(
                          //             mainAxisAlignment:
                          //                 MainAxisAlignment.spaceAround,
                          //             children: [
                          //               GestureDetector(
                          //                 onTap: () {
                          //                   Get.close(1);
                          //                 },
                          //                 child: Container(
                          //                   height: 50.h,
                          //                   width: 133.w,
                          //                   decoration: BoxDecoration(
                          //                     border: Border.all(
                          //                         color:
                          //                             const Color(0x18246A33)),
                          //                     borderRadius:
                          //                         BorderRadius.circular(30.r),
                          //                   ),
                          //                   child: const Center(
                          //                     child: Text(
                          //                       'Cancel',
                          //                       style: TextStyle(
                          //                           fontSize: 14,
                          //                           fontWeight: FontWeight.bold,
                          //                           color: Color(0xff03071D)),
                          //                     ),
                          //                   ),
                          //                 ),
                          //               ),
                          //               12.h.horizontalSpace,
                          //               GestureDetector(
                          //                 onTap: () {
                          //                   Get.off(() => SubscriptionScreen());
                          //                 },
                          //                 child: Container(
                          //                   height: 50.h,
                          //                   width: 133.w,
                          //                   decoration: BoxDecoration(
                          //                     color: const Color(0xffA30100),
                          //                     border: Border.all(
                          //                         color: Colors.white),
                          //                     borderRadius:
                          //                         BorderRadius.circular(30.r),
                          //                   ),
                          //                   child: const Center(
                          //                     child: Text(
                          //                       'Continue',
                          //                       style: TextStyle(
                          //                           fontSize: 14,
                          //                           fontWeight: FontWeight.bold,
                          //                           color: Colors.white),
                          //                     ),
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //     );
                          //   }
                          // });
                        },
                        child: Container(
                          margin: EdgeInsets.only(right: 15.w),
                          width: 40.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withAlpha((0.8 * 255).round()),
                          ),
                          child: SvgPicture.asset(
                            "assets/icons/Group 11494.svg",
                            fit: BoxFit.scaleDown,
                          ),
                        ),
                      ),
                    Container(
                      margin: EdgeInsets.only(right: 16.w),
                      width: 40.w,
                      height: 40.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withAlpha((0.8 * 255).round()),
                      ),
                      child: InkWell(
                        onTap: () {
                          Share.share('This is some text to share.');
                        },
                        child: SvgPicture.asset(
                          "assets/icons/Path 2636.svg",
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                  ],
                )),
          ],
        ),
        backgroundColor: whiteColor,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  LoaderImage(
                    url: data.media![selectedImage].path!,
                    width: Get.width,
                    height: Get.height * 0.35,
                    borderRadius: 0,
                  ),
                  Positioned(
                    bottom: 35.h,
                    right: 10,
                    left: 10,
                    child: SizedBox(
                      height: 80.h,
                      width: 0.9.sw,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        shrinkWrap: true,
                        itemCount: data.media!.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedImage = index;
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(left: 10.w),
                              decoration: BoxDecoration(
                                border: Border.all(width: 2, color: whiteColor),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: LoaderImage(
                                url: data.media![index].path!,
                                height: 62.h,
                                width: 90.w,
                                borderRadius: 8,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Positioned(
                    top: 310.h,
                    child: Container(
                      width: 1.sw,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.r),
                          topRight: Radius.circular(20.r),
                        ),
                        color: whiteColor,
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                width: 1.sw,
                child: Container(
                  // height: Get.height * 0.60,
                  width: Get.width,
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  decoration: BoxDecoration(
                    color: whiteColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Ticket Sold",
                                style: TextStyle(
                                    fontSize: 22.sp,
                                    color: themeColor,
                                    fontWeight: semiBold),
                              ),
                              // 4.h.verticalSpace,
                              data.soldticket == null
                                  ? Text("${0} out of ${data.totalTickets!}")
                                  : Text(
                                      "${data.soldticket} out of ${data.totalTickets! == "0" ? data.soldticket : data.totalTickets}",
                                      style: TextStyle(
                                          fontSize: 16.sp,
                                          color: darktextColor,
                                          fontWeight: regular),
                                    ),
                            ],
                          ),
                          Column(
                            children: [
                              Text(
                                '\$${data.ticketPrice.toString()}',
                                style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: bold,
                                  color: themeColor,
                                ),
                              ),
                              GestureDetector(
                                onTap: () =>
                                    Get.to(() => TicketsWithDetailScreen(
                                          ticketid: data.id.toString(),
                                        )),
                                child: Text(
                                  "View All",
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      color: darktextColor,
                                      fontWeight: semiBold,
                                      decoration: TextDecoration.underline),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      // 15.h.verticalSpace,
                      SizedBox(
                        width: 1.sw,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    data.name!,
                                    style: TextStyle(
                                        fontSize: 22.sp,
                                        color: themeColor,
                                        fontWeight: semiBold),
                                  ),
                                  8.h.verticalSpace,
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SvgPicture.asset(
                                          "assets/images/Icon material-location-on.svg"),
                                      7.w.horizontalSpace,
                                      SizedBox(
                                        width: 200.w,
                                        child: Text(
                                          data.location!,
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              fontWeight: regular,
                                              color: const Color(0xff03071D),
                                              overflow: TextOverflow.visible),
                                        ),
                                      ),
                                    ],
                                  ),
                                  20.verticalSpace,
                                  VendorCustomDateTimeAndCategoryDisplay(
                                    dateTime: dateTime,
                                    category: widget.data.eventCategory ??
                                        VendorEventCategory(),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 130.w,
                              height: 140.h,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image:
                                      AssetImage('assets/images/discount.png'),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    data.discounttype == "fixed"
                                        ? '${data.discount}\$ OFF'
                                        : '${data.discount} OFF',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 17),
                                  ),
                                  const Text(
                                    "DISCOUNT",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w200,
                                        fontSize: 12),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      14.h.verticalSpace,
                      Text(
                        "About Event",
                        style: TextStyle(
                            fontSize: 22.sp,
                            color: darktextColor,
                            fontWeight: semiBold),
                      ),
                      8.h.verticalSpace,
                      Text(
                        data.about!,
                        style: TextStyle(
                            fontSize: 16.sp,
                            color: grayColor,
                            fontWeight: regular),
                      ),
                      20.h.verticalSpace,
                      Text(
                        "Speakers",
                        style: TextStyle(
                            fontSize: 22.sp,
                            color: darktextColor,
                            fontWeight: semiBold),
                      ),
                      SizedBox(
                        height: 140.h,
                        width: 1.sw,
                        child: ListView.builder(
                          clipBehavior: Clip.none,
                          scrollDirection: Axis.horizontal,
                          itemCount: data.eventSpeakers!.length,
                          itemBuilder: (context, index) {
                            return SpeakerWidget(
                              text: data.eventSpeakers![index].name!,
                              checkif: true,
                              check: 'Speaker',
                            );
                          },
                        ),
                      ),
                      20.h.verticalSpace,
                      Text(
                        "Performance",
                        style: TextStyle(
                            fontSize: 22.sp,
                            color: darktextColor,
                            fontWeight: semiBold),
                      ),
                      SizedBox(
                        height: 140.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.eventPerformers!.length,
                          itemBuilder: (context, index) {
                            return SpeakerWidget(
                              text: data.eventPerformers![index].name!,
                              checkif: true,
                              check: 'Performer',
                            );
                          },
                        ),
                      ),

                      20.h.verticalSpace,
                      Text(
                        "Activities",
                        style: TextStyle(
                            fontSize: 22.sp,
                            color: darktextColor,
                            fontWeight: semiBold),
                      ),
                      10.h.verticalSpace,
                      SizedBox(
                        height: 140.h,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: data.eventActivities!.length,
                          itemBuilder: (context, index) {
                            return SpeakerWidget(
                              text: data.eventActivities![index].name!,
                              checkif: false,
                              check: '',
                            );
                          },
                        ),
                      ),

                      20.h.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Participants",
                            style: TextStyle(
                                fontSize: 22.sp,
                                color: darktextColor,
                                fontWeight: semiBold),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => ParticipantScreen(
                                    data: data,
                                  ));
                            },
                            child: data.eventParticipants!.isEmpty
                                ? const SizedBox.shrink()
                                : Text(
                                    "View All",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        color: darktextColor,
                                        fontWeight: semiBold,
                                        decoration: TextDecoration.underline),
                                  ),
                          ),
                        ],
                      ),
                      20.h.verticalSpace,
                      data.eventParticipants != null &&
                              data.eventParticipants!.isNotEmpty
                          ? AvatarStack(
                              settings: RestrictedAmountPositions(
                                maxAmountItems: 4,
                                minCoverage: 0.5,
                              ),
                              height: 50.h,
                              avatars: [
                                for (var participant in data.eventParticipants!)
                                  if (participant.user?.profileImage != null)
                                    NetworkImage(
                                        "${AppUrl.imageUrl}${participant.user!.profileImage}")
                              ],
                            )
                          : const Text("No Participants"),
                      20.verticalSpace,
                    ],
                  ),
                ),
              )
            ],
          ),
        )

        // SingleChildScrollView(
        //   child: SizedBox(
        //     height: 1250,
        //     child: Column(
        //       children: [
        //         Stack(
        //           clipBehavior: Clip.none,
        //           children: [
        //             LoaderImage(
        //               url: data.media![selectedImage].path!,
        //               width: Get.width,
        //               height: Get.height * 0.35,
        //               borderRadius: 0,
        //             ),
        //             Positioned(
        //               bottom: 35.h,
        //               right: 10,
        //               left: 10,
        //               child: SizedBox(
        //                 height: 80.h,
        //                 width: 0.9.sw,
        //                 child: ListView.builder(
        //                   scrollDirection: Axis.horizontal,
        //                   shrinkWrap: true,
        //                   itemCount: data.media!.length,
        //                   itemBuilder: (context, index) {
        //                     return GestureDetector(
        //                       onTap: () {
        //                         setState(() {
        //                           selectedImage = index;
        //                         });
        //                       },
        //                       child: Container(
        //                         margin: EdgeInsets.only(left: 10.w),
        //                         decoration: BoxDecoration(
        //                           border: Border.all(width: 2, color: whiteColor),
        //                           borderRadius: BorderRadius.circular(8.r),
        //                         ),
        //                         child: LoaderImage(
        //                           url: data.media![index].path!,
        //                           height: 62.h,
        //                           width: 90.w,
        //                           borderRadius: 8,
        //                         ),
        //                       ),
        //                     );
        //                   },
        //                 ),
        //               ),
        //             ),
        //             Positioned(
        //               top: 290,
        //               child: Container(
        //                 // height: Get.height * 0.60,
        //                 width: Get.width,
        //                 padding: EdgeInsets.symmetric(horizontal: 24.w),
        //                 decoration: BoxDecoration(
        //                   color: whiteColor,
        //                   borderRadius: BorderRadius.only(
        //                       topLeft: Radius.circular(20.r),
        //                       topRight: Radius.circular(20.r)),
        //                 ),
        //                 child: Column(
        //                   crossAxisAlignment: CrossAxisAlignment.start,
        //                   children: [
        //                     24.h.verticalSpace,

        //                     Row(
        //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                       children: [
        //                         Column(
        //                           crossAxisAlignment: CrossAxisAlignment.start,
        //                           children: [
        //                             Text(
        //                               "Ticket Sold",
        //                               style: TextStyle(
        //                                   fontSize: 22.sp,
        //                                   color: themeColor,
        //                                   fontWeight: semiBold),
        //                             ),
        //                             // 4.h.verticalSpace,
        //                             data.soldticket == null
        //                                 ? Text(
        //                                     "${0} out of ${data.totalTickets!}")
        //                                 : Text(
        //                                     "${data.soldticket} out of ${data.totalTickets!}",
        //                                     style: TextStyle(
        //                                         fontSize: 16.sp,
        //                                         color: darktextColor,
        //                                         fontWeight: regular),
        //                                   ),
        //                           ],
        //                         ),
        //                         Column(
        //                           children: [
        //                             Text(
        //                               '\$${data.ticketPrice.toString()}',
        //                               style: TextStyle(
        //                                 fontSize: 22.sp,
        //                                 fontWeight: bold,
        //                                 color: themeColor,
        //                               ),
        //                             ),
        //                             GestureDetector(
        //                               onTap: () =>
        //                                   Get.to(() => TicketsWithDetailScreen(
        //                                         ticketid: data.id.toString(),
        //                                       )),
        //                               child: Text(
        //                                 "View All",
        //                                 style: TextStyle(
        //                                     fontSize: 14.sp,
        //                                     color: darktextColor,
        //                                     fontWeight: semiBold,
        //                                     decoration: TextDecoration.underline),
        //                               ),
        //                             ),
        //                           ],
        //                         ),
        //                       ],
        //                     ),
        //                     // 15.h.verticalSpace,
        //                     SizedBox(
        //                       width: 1.sw,
        //                       child: Row(
        //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                         children: [
        //                           Column(
        //                             crossAxisAlignment: CrossAxisAlignment.start,
        //                             children: [
        //                               Text(
        //                                 data.name!,
        //                                 style: TextStyle(
        //                                     fontSize: 22.sp,
        //                                     color: themeColor,
        //                                     fontWeight: semiBold),
        //                               ),
        //                               8.h.verticalSpace,
        //                               Row(
        //                                 children: [
        //                                   SvgPicture.asset(
        //                                       "assets/images/Icon material-location-on.svg"),
        //                                   7.w.horizontalSpace,
        //                                   SizedBox(
        //                                     width: 200.w,
        //                                     child: Text(
        //                                       data.location!,
        //                                       style: TextStyle(
        //                                           fontSize: 14.sp,
        //                                           fontWeight: regular,
        //                                           color: const Color(0xff03071D),
        //                                           overflow:
        //                                               TextOverflow.ellipsis),
        //                                     ),
        //                                   ),
        //                                 ],
        //                               ),
        //                               20.verticalSpace,
        //                               VendorCustomDateTimeAndCategoryDisplay(
        //                                 dateTime: dateTime,
        //                                 category: widget.data.eventCategory ??
        //                                     VendorEventCategory(),
        //                               ),
        //                             ],
        //                           ),
        //                           Container(
        //                             width: 160.w,
        //                             height: 150.h,
        //                             decoration: const BoxDecoration(
        //                               image: DecorationImage(
        //                                 image: AssetImage(
        //                                     'assets/images/discount.png'),
        //                               ),
        //                             ),
        //                             child: Column(
        //                               mainAxisAlignment: MainAxisAlignment.center,
        //                               children: [
        //                                 Text(
        //                                   data.discounttype == "fixed"
        //                                       ? '${data.discount}\$ OFF'
        //                                       : '${data.discount} OFF',
        //                                   style: const TextStyle(
        //                                       color: Colors.white,
        //                                       fontWeight: FontWeight.bold,
        //                                       fontSize: 17),
        //                                 ),
        //                                 const Text(
        //                                   "DISCOUNT",
        //                                   style: TextStyle(
        //                                       color: Colors.white,
        //                                       fontWeight: FontWeight.w200,
        //                                       fontSize: 12),
        //                                 )
        //                               ],
        //                             ),
        //                           ),
        //                         ],
        //                       ),
        //                     ),

        //                     14.h.verticalSpace,
        //                     Text(
        //                       "About Event",
        //                       style: TextStyle(
        //                           fontSize: 22.sp,
        //                           color: darktextColor,
        //                           fontWeight: semiBold),
        //                     ),
        //                     8.h.verticalSpace,
        //                     Text(
        //                       data.about!,
        //                       style: TextStyle(
        //                           fontSize: 16.sp,
        //                           color: grayColor,
        //                           fontWeight: regular),
        //                     ),
        //                     20.h.verticalSpace,
        //                     Text(
        //                       "Speakers",
        //                       style: TextStyle(
        //                           fontSize: 22.sp,
        //                           color: darktextColor,
        //                           fontWeight: semiBold),
        //                     ),
        //                     Container(
        //                       color: Colors.red,
        //                       height: 140.h,
        //                       width: 1.sw,
        //                       child: ListView.builder(
        //                         clipBehavior: Clip.none,
        //                         scrollDirection: Axis.horizontal,
        //                         itemCount: data.eventSpeakers!.length,
        //                         itemBuilder: (context, index) {
        //                           return SpeakerWidget(
        //                             text: data.eventSpeakers![index].name!,
        //                             checkif: true,
        //                             check: 'Speaker',
        //                           );
        //                         },
        //                       ),
        //                     ),
        //                     20.h.verticalSpace,
        //                     Text(
        //                       "Performance",
        //                       style: TextStyle(
        //                           fontSize: 22.sp,
        //                           color: darktextColor,
        //                           fontWeight: semiBold),
        //                     ),
        //                     SizedBox(
        //                       height: 140.h,
        //                       child: ListView.builder(
        //                         scrollDirection: Axis.horizontal,
        //                         itemCount: data.eventPerformers!.length,
        //                         itemBuilder: (context, index) {
        //                           return SpeakerWidget(
        //                             text: data.eventPerformers![index].name!,
        //                             checkif: true,
        //                             check: 'Performer',
        //                           );
        //                         },
        //                       ),
        //                     ),

        //                     20.h.verticalSpace,
        //                     Text(
        //                       "Activities",
        //                       style: TextStyle(
        //                           fontSize: 22.sp,
        //                           color: darktextColor,
        //                           fontWeight: semiBold),
        //                     ),
        //                     10.h.verticalSpace,
        //                     SizedBox(
        //                       height: 140.h,
        //                       child: ListView.builder(
        //                         scrollDirection: Axis.horizontal,
        //                         itemCount: data.eventActivities!.length,
        //                         itemBuilder: (context, index) {
        //                           return SpeakerWidget(
        //                             text: data.eventActivities![index].name!,
        //                             checkif: false,
        //                             check: '',
        //                           );
        //                         },
        //                       ),
        //                     ),

        //                     20.h.verticalSpace,
        //                     Row(
        //                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
        //                       children: [
        //                         Text(
        //                           "Participants",
        //                           style: TextStyle(
        //                               fontSize: 22.sp,
        //                               color: darktextColor,
        //                               fontWeight: semiBold),
        //                         ),
        //                         GestureDetector(
        //                           onTap: () {
        //                             Get.to(() => ParticipantScreen(
        //                                   data: data,
        //                                 ));
        //                           },
        //                           child: data.eventParticipants!.isEmpty
        //                               ? const SizedBox.shrink()
        //                               : Text(
        //                                   "View All",
        //                                   style: TextStyle(
        //                                       fontSize: 14.sp,
        //                                       color: darktextColor,
        //                                       fontWeight: semiBold,
        //                                       decoration:
        //                                           TextDecoration.underline),
        //                                 ),
        //                         ),
        //                       ],
        //                     ),
        //                     20.h.verticalSpace,
        //                     data.eventParticipants != null &&
        //                             data.eventParticipants!.isNotEmpty
        //                         ? AvatarStack(
        //                             settings: RestrictedAmountPositions(
        //                               maxAmountItems: 4,
        //                               minCoverage: 0.5,
        //                             ),
        //                             height: 50.h,
        //                             avatars: [
        //                               for (var participant
        //                                   in data.eventParticipants!)
        //                                 if (participant.user?.profileImage !=
        //                                     null)
        //                                   NetworkImage(
        //                                       "${AppUrl.imageUrl}${participant.user!.profileImage}")
        //                             ],
        //                           )
        //                         : const Text("No Participants"),
        //                     20.verticalSpace,
        //                   ],
        //                 ),
        //               ),
        //             ),
        //           ],
        //         ),
        //       ],
        //     ),
        //   ),
        // ),

        );
  }
}

class SpeakerWidget extends StatelessWidget {
  final String text;
  final String? check;
  final bool checkif;
  const SpeakerWidget({
    this.text = "add",
    super.key,
    this.check,
    required this.checkif,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: Container(
        width: 118.w,
        margin: EdgeInsets.symmetric(vertical: 24.h),
        padding: EdgeInsets.symmetric(vertical: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          color: whiteColor,
          boxShadow: [
            BoxShadow(
              color: grayColor.withAlpha((0.4 * 255).round()),
              blurRadius: 8,
              offset: const Offset(2, 4), // changes position of shadow
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // CircleAvatar(
            //   backgroundColor: Colors.transparent,
            //   radius: 35.r,
            //   child: Image.asset(
            //     "assets/images/Ellipse 121.png",
            //     fit: BoxFit.cover,
            //   ),
            // ),
            // 15.h.verticalSpace,
            Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: semiBold,
                color: themeColor,
              ),
            ),
            if (checkif)
              Text(
                check!,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: regular,
                  color: grayColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
