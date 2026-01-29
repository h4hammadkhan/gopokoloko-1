// ignore_for_file: deprecated_member_use

import 'package:flutter/services.dart';
import 'package:gopokoloko/controllers/userController/purchase_ticket_controller.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';
import 'package:gopokoloko/screens/User%20Flow/confirm_booking.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';

class Tickets extends StatefulWidget {
  final GetVendorEventUserCategoryModel data;
  const Tickets({super.key, required this.data});

  @override
  State<Tickets> createState() => _TicketsState();
}

class _TicketsState extends State<Tickets> {
  final tc = Get.put(PurchaseTicketController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return true;
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: SingleChildScrollView(
          child: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                          "assets/images/bg.png",
                        ),
                        fit: BoxFit.cover)),
                height: Get.height,
                width: Get.width,
                child: Padding(
                  padding: EdgeInsets.only(left: 68.w, right: 68.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 200.h,
                      ),
                      RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text: 'Tickets',
                          style: GoogleFonts.poppins(
                              fontSize: 35.sp,
                              color: themeColor,
                              fontWeight: FontWeight.bold),
                          children: const <TextSpan>[],
                        ),
                      ),
                      16.h.verticalSpace,
                      RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text:
                              "Please fill the form to complete your purchase",
                          style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              color: Colors.black,
                              fontWeight: FontWeight.normal),
                        ),
                      ),
                      48.h.verticalSpace,
                      Text(
                        'Number Of Tickets',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                      5.h.verticalSpace,
                      Form(
                        key: formKey,
                        child: NormalTextField(
                          text: "20",
                          inputController: tc.noTickets,
                          keyboardtype: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return '* Reqiured';
                            }
                            return null;
                          },
                        ),
                      ),
                      16.h.verticalSpace,
                      InkWell(
                        onTap: () {
                          if (formKey.currentState!.validate()) {
                            tc
                                .holdTicketApi(
                              context: context,
                              eventid: widget.data.id.toString(),
                            )
                                .then((value) {
                              if (value != null) {
                                Get.to(
                                  () => ConfirmBooking(
                                    data: widget.data,
                                    bookingId: value["bookingid"],
                                    paymentIntent: value["paymentIntent"],
                                    numberOfTickets:
                                        int.parse(tc.noTickets.text),
                                  ),
                                );
                              }
                            });
                          }
                        },
                        child: SizedBox(
                          height: 50.h,
                          width: 0.72.sw,
                          child: const Button1(title: "Proceed"),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 50.h,
                child: Container(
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final List<String> genderItems = ['1st Row', '2nd Row', '3rd Row '];

final List<String> bankNames = ['Bank A', 'Bank B', 'Bank C'];

final List<String> reasons = ['Reason A', 'Reason B', 'Reason C'];
final List<String> currency = ['Pkr', 'Dollar', 'INR'];

String? selectedValue;
