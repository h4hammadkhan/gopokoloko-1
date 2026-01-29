import 'package:gopokoloko/controllers/payment_controller/payment_controller.dart';
import 'package:gopokoloko/controllers/userController/purchase_ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';

class ConfirmBooking extends StatefulWidget {
  final int numberOfTickets;
  final String bookingId;
  final String paymentIntent;
  final GetVendorEventUserCategoryModel data;
  const ConfirmBooking(
      {required this.numberOfTickets,
      required this.data,
      required this.bookingId,
      required this.paymentIntent,
      super.key});

  @override
  State<ConfirmBooking> createState() => _ConfirmBookingState();
}

class _ConfirmBookingState extends State<ConfirmBooking> {
  final PaymentController paymentController = Get.put(PaymentController());
  final PurchaseTicketController purchaseTicketController =
      Get.put(PurchaseTicketController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: const GetBack(
            child: Icon(
              Icons.arrow_back_rounded,
              color: mgrey,
            ),
          ),
          centerTitle: true,
          title: Text(
            textAlign: TextAlign.center,
            'Confirm Booking',
            style: GoogleFonts.poppins(
                fontSize: 22.sp, color: blackColor, fontWeight: bold),
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                60.h.verticalSpace,
                SizedBox(
                    width: 286.w,
                    child: Text(widget.data.name.toString(),
                        style: GoogleFonts.poppins(
                            fontSize: 30.sp,
                            color: themeColor,
                            fontWeight: FontWeight.bold))),
                30.h.verticalSpace,
                Container(
                  width: 0.9.sw,
                  // height: 200.h,
                  padding: EdgeInsets.all(16.r),
                  decoration: BoxDecoration(
                      border: Border.all(width: 1, color: mborderColor),
                      color: mwhite,
                      borderRadius: BorderRadius.circular(20.r)),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total',
                            style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: blackColor,
                                fontWeight: medium),
                          ),
                          Text(
                            paymentController.getTotalPrice(
                                numberOfPersons: widget.numberOfTickets,
                                price: double.parse(
                                    widget.data.ticketPrice.toString())),
                            style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: themeColor,
                                fontWeight: medium),
                          )
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: const Divider(),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Discount',
                            style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: blackColor,
                                fontWeight: medium),
                          ),
                          Text(
                            paymentController.getDiscountText(
                                widget.data.discount.toString()),
                            style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: themeColor,
                                fontWeight: medium),
                          )
                        ],
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: const Divider(),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Subtotal (incl.VAT)',
                            style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: blackColor,
                                fontWeight: medium),
                          ),
                          Text(
                            paymentController
                                .calculateDiscountedPrice(
                                  discount: widget.data.discount.toString(),
                                  discountType:
                                      widget.data.discounttype.toString(),
                                  numberOfPersons: widget.numberOfTickets,
                                  price: double.parse(
                                      widget.data.ticketPrice.toString()),
                                  eventname: widget.data.name.toString(),
                                  eventId: widget.data.id.toString(),
                                )
                                .toString(),
                            style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: themeColor,
                                fontWeight: medium),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                35.h.verticalSpace,
                GestureDetector(
                  onTap: () {
                    // INTENT
                    paymentController.makePayment(purchaseTicketController,
                        context, widget.bookingId, widget.paymentIntent);
                  },
                  child: Center(
                    child: SizedBox(
                      height: 50.h,
                      width: 0.72.sw,
                      child: const Button1(title: "Proceed to Pay"),
                    ),
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
