import 'package:avatar_stack/avatar_stack.dart';
import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/payment_controller/payment_controller.dart';
import 'package:gopokoloko/controllers/socketcontroller/socket_controller.dart';
import 'package:gopokoloko/controllers/userController/purchase_ticket_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/screens/User%20Flow/user_bottomnavber.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';
import 'package:gopokoloko/screens/vendor_flow/chatting_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/report_event_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/view_location_screen.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/date_and_time_format.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:share_plus/share_plus.dart';

class AttendingScreen extends StatefulWidget {
  final bool isFromAttending;
  final GetVendorEventUserCategoryModel data;
  final bool payNow;

  const AttendingScreen({
    super.key,
    required this.isFromAttending,
    required this.data,
    this.payNow = false,
  });

  @override
  State<AttendingScreen> createState() => _AttendingScreenState();
}

class _AttendingScreenState extends State<AttendingScreen> {
  final GlobalKey popupMenuKey = GlobalKey();
  final bottomController = Get.put(SocialBottomBar());
  final uc = Get.put(UserDetailController());
  final sc = Get.put(SocketController());

  final settings = RestrictedAmountPositions(
    maxAmountItems: 5,
    maxCoverage: 0.3,
    minCoverage: 0.4,
  );
  var selectedImage = 0;

  void togglePopupMenu() {
    final popupMenuState = popupMenuKey.currentState as PopupMenuButtonState?;
    if (popupMenuState != null) {
      popupMenuState.showButtonMenu();
    }
  }

  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    final dateTime =
        dateTimeOfEvent(date: data.date.toString(), time: data.time.toString());
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: Container(
          // margin: EdgeInsets.only(right: 16.w),
          height: 40.h,
          width: 120.w,
          decoration: BoxDecoration(
              color: Colors.white.withAlpha((0.8 * 255).round()),
              borderRadius: BorderRadius.circular(20.r)),
          child: Padding(
            padding: EdgeInsets.all(10.r),
            child: Center(
              child: Text(
                widget.isFromAttending ? "Attending" : "Upcoming",
                style: TextStyle(
                    fontSize: 14.sp, color: Colors.black, fontWeight: semiBold),
              ),
            ),
          ),
        ),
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
          Stack(
            children: [
              GestureDetector(
                onTap: togglePopupMenu,
                child: Container(
                  margin: EdgeInsets.only(right: 16.w),
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha((0.8 * 255).round()),
                  ),
                  child: Icon(
                    Icons.more_horiz_rounded,
                    size: 30,
                  ),
                ),
              ),
              Positioned(
                top: 50,
                right: 20,
                child: PopupMenuButton<int>(
                  menuPadding: EdgeInsets.all(10),
                  color: Colors.white,

                  key: popupMenuKey,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  icon:
                      null, // Remove default icon since we're triggering it manually
                  onSelected: (value) {
                    switch (value) {
                      case 1:
                        Get.to(
                          () => ViewLocationScreen(
                            isFromDetailPage: true,
                            lat: double.parse(data.latitude.toString()),
                            lng: double.parse(data.longitude.toString()),
                          ),
                        );
                        break;
                      case 2:
                        GlobalVaribles.recieverid = data.user!.id.toString();
                        Get.to(
                          () => ChattingScreen(
                            recieverid: data.user!.id.toString(),
                          ),
                        );
                        break;
                      case 3:
                        Share.share('This is some text to share.');
                        break;
                      case 4:
                        Get.to(() => ReportEventScreen(
                              eventId: data.id!.toString(),
                              vendorId: data.user!.id.toString(),
                            ));
                        break;
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      height: 10,
                      value: 1,
                      child: const Text("Location"),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem(
                      height: 12,
                      value: 2,
                      child: const Text("Chat"),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem(
                      height: 10,
                      value: 3,
                      child: const Text("Share"),
                    ),
                    PopupMenuDivider(),
                    PopupMenuItem(
                      height: 10,
                      value: 4,
                      child: const Text("Report"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      backgroundColor: whiteColor,
      body: SingleChildScrollView(
        child: SizedBox(
          height: 1200,
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Stack(
                    children: [
                      LoaderImage(
                        url: data.media![selectedImage].path!,
                        width: Get.width,
                        height: Get.height * 0.35,
                        borderRadius: 0,
                      ),
                      Positioned(
                        bottom: widget.isFromAttending ? 35.h : 35.h,
                        right: -10,
                        child: SizedBox(
                          height: 80.h,
                          width: Get.width,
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
                                    border:
                                        Border.all(width: 2, color: whiteColor),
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
                    ],
                  ),
                  Positioned(
                    top: 290,
                    child: Container(
                      // height: widget.isFromAttending ? Get.height * 0.60 : 0.95.sh,
                      width: Get.width,
                      padding: EdgeInsets.symmetric(horizontal: 24.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.r),
                            topRight: Radius.circular(20.r)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          24.h.verticalSpace,
                          SizedBox(
                            width: 0.9.sw,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  data.name.toString().capitalize ?? "",
                                  style: TextStyle(
                                      fontSize: 22.sp,
                                      color: themeColor,
                                      fontWeight: semiBold),
                                ),
                                Text(
                                  '\$${data.ticketPrice.toString()}',
                                  style: TextStyle(
                                    fontSize: 22.sp,
                                    fontWeight: bold,
                                    color: themeColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            // alignment: Alignment.center,
                            width: 1.sw,
                            // color: Colors.red,
                            padding: EdgeInsets.zero,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      12.h.verticalSpace,
                                      Row(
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
                                                  color:
                                                      const Color(0xff03071D),
                                                  overflow:
                                                      TextOverflow.ellipsis),
                                            ),
                                          ),
                                        ],
                                      ),
                                      20.verticalSpace,
                                      CustomDateTimeAndCategoryDisplay(
                                        dateTime: dateTime,
                                        category: widget.data.evenytCategory ??
                                            EventCategory(),
                                      ),
                                      20.h.verticalSpace,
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
                                    ],
                                  ),
                                ),
                                Container(
                                  width: 130.w,
                                  height: 140.h,
                                  // alignment: Alignment.centerRight,
                                  margin: EdgeInsets.zero,
                                  padding: EdgeInsets.zero,
                                  decoration: const BoxDecoration(
                                      // color: Colors.amberAccent,
                                      image: DecorationImage(
                                          image: AssetImage(
                                              'assets/images/discount.png'))),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      data.discounttype == "fixed"
                                          ? Text(
                                              '\$${data.discount} OFF',
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18),
                                            )
                                          : Text(
                                              '${data.discount} OFF',
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18),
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

                          Text(
                            "Speakers",
                            style: TextStyle(
                                fontSize: 22.sp,
                                color: darktextColor,
                                fontWeight: semiBold),
                          ),
                          SizedBox(
                            height: 140.h,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: data.eventSpeakers!.length,
                              itemBuilder: (context, index) {
                                return SpeakerWidget(
                                    text: data.eventSpeakers![index].name!);
                              },
                            ),
                          ),
                          // const SpeakerWidget(),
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
                                    text: data.eventPerformers![index].name!);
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
                                    text: data.eventActivities![index].name!);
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
                            ],
                          ),
                          20.h.verticalSpace,
                          AvatarStack(
                            settings: RestrictedAmountPositions(
                              maxAmountItems: 5,
                              minCoverage: 0.5,
                            ),
                            height: 50.h,
                            avatars: [
                              for (var participant in data.eventParticipants!)
                                if (participant.user?.profileImage != null)
                                  NetworkImage(
                                      "${AppUrl.imageUrl}${participant.user!.profileImage}")
                            ],
                          ),
                          10.verticalSpace,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: widget.isFromAttending
          ? Container(
              height: 1,
            )
          : Container(
              height: 70,
              color: Colors.transparent,
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  10.w.horizontalSpace,
                  Container(
                    height: 50.h,
                    width: 50.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withAlpha((0.5 * 255).round()),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset:
                              const Offset(0, 3), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        "assets/images/Path 2635.svg",
                        height: 18.h,
                        width: 18.w,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                  20.w.horizontalSpace,
                  SizedBox(
                    height: 50.h,
                    width: 0.7.sw,
                    child: InkWell(
                        onTap: () {
                          if (widget.payNow) {
                            // INTENT
                            PurchaseTicketController controller =
                                Get.put(PurchaseTicketController());
                            PaymentController paymentController =
                                Get.put(PaymentController());
                            controller.noTickets.text =
                                widget.data.ticketCount.toString();
                            paymentController.subTotal =
                                widget.data.discountedPrice.toString();
                            paymentController.eventName =
                                widget.data.name.toString();
                            paymentController.eventID =
                                widget.data.id.toString();
                            paymentController.makePayment(
                                controller,
                                context,
                                widget.data.bookingId.toString(),
                                widget.data.paymentIntent.toString());
                          } else {
                            Get.to(() => Tickets(
                                  data: widget.data,
                                ));
                          }
                        },
                        child: Button1(
                            title: widget.payNow ? "Pay Now" : "Buy Tickets")),
                  )
                ],
              ),
            ),
    );
  }
}

class SpeakerWidget extends StatelessWidget {
  final String text;
  const SpeakerWidget({
    this.text = "add",
    super.key,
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
            Text(
              "Sr.Speaker",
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

class ImageClass {
  final String image;

  ImageClass(this.image);
}

List<ImageClass> images = [
  ImageClass("assets/images/Rectangle 1457-1.png"),
  ImageClass("assets/images/Rectangle 1457-2.png"),
  ImageClass("assets/images/Rectangle 1457.png"),
  ImageClass("assets/images/Rectangle 1457.png"),
];
