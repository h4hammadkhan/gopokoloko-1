import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_vendor_ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/screens/vendor_flow/invoice_screen.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

class SingleUserTicketScreen extends StatefulWidget {
  final String ticketId;
  const SingleUserTicketScreen({super.key, required this.ticketId});

  @override
  State<SingleUserTicketScreen> createState() => _SingleUserTicketScreenState();
}

class _SingleUserTicketScreenState extends State<SingleUserTicketScreen> {
  final ticketController = Get.put(GetVendorTicketController());
  final userController = Get.put(UserDetailController());

  @override
  void initState() {
    Future.delayed(Duration.zero, () {
      if (context.mounted) {
        ticketController.getPurchaseTicketByID(widget.ticketId);
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Ticket",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 21.sp),
        ),
        centerTitle: true,
        leading: InkWell(
          onTap: () {
            Get.close(1);
            roleRoute(userController.userDetail.value.role.toString());
            GlobalVaribles.isHandlingNotification = false;
          },
          child: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Obx(() {
          return ticketController.singleBoughtTicketLoader.value
              ? Container(
                  width: 1.sw,
                  height: 0.7.sh,
                  alignment: Alignment.center,
                  child: CircularProgressIndicator(
                    color: themeColor,
                  ),
                )
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(
                    children: [
                      LoaderImage(
                        url: ticketController
                            .singleBoughtTicket.user!.profileImage
                            .toString(),
                        height: 70,
                        width: 70,
                      ),
                      16.w.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ticketController.singleBoughtTicket.user!.userName
                                  .toString(),
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: semiBold,
                                color: themeColor,
                              ),
                            ),
                            Text(
                              ticketController.singleBoughtTicket.user!.email
                                  .toString(),
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: regular,
                                color: grayColor,
                              ),
                            ),
                            Text(
                              ticketController
                                  .singleBoughtTicket.user!.phoneNumber
                                  .toString(),
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: regular,
                                color: grayColor,
                              ),
                            ),
                            Text(
                              ticketController.singleBoughtTicket.event!.about
                                  .toString(),
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: regular,
                                color: grayColor,
                              ),
                            ),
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
                  Container(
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
                          formatDateFromString(ticketController
                              .singleBoughtTicket.event!.date
                              .toString()),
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
                                  Text(
                                    ticketController.singleBoughtTicket.count
                                        .toString(),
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
                                ticketController.singleBoughtTicket.event!.name
                                    .toString(),
                                style: TextStyle(
                                  fontSize: 13.sp,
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
                                    "AT ${ticketController.singleBoughtTicket.event!.time}",
                                    style: TextStyle(
                                      fontSize: 14.sp,
                                      color: themeColor,
                                      fontWeight: semiBold,
                                      height: 1,
                                    ),
                                  ),
                                  Text(
                                    getTimeOfDayFromTimeString(ticketController
                                        .singleBoughtTicket.event!.time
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
                                      ticketController
                                          .singleBoughtTicket.event!.location
                                          .toString(),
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
                  20.h.verticalSpace,
                  Divider(
                    height: 32.h,
                    color: darktextColor.withAlpha((0.2 * 255).round()),
                  ),
                  20.h.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                          color: darktextColor,
                        ),
                      ),
                      Text(
                        "\$${ticketController.singleBoughtTicket.price}",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: medium,
                          color: themeColor,
                        ),
                      ),
                    ],
                  ),
                  25.h.verticalSpace,
                  Center(
                    child: SizedBox(
                      height: 50.h,
                      width: 295.w,
                      child: GestureDetector(
                        onTap: () => Get.to(() => InvoiceScreen(
                              data: ticketController.singleBoughtTicket,
                            )),
                        child: const Button1(title: "View Invoice"),
                      ),
                    ),
                  )
                ]);
        }),
      ),
    );
  }
}
