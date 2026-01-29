import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/models/vendormodels/vendor_ticket_detailed_model.dart';
import 'package:gopokoloko/utils/helper.dart';

class InvoiceScreen extends StatefulWidget {
  const InvoiceScreen({super.key, required this.data});
  final VendorTicketDetailedModel data;

  @override
  State<InvoiceScreen> createState() => _InvoiceScreenState();
}

class _InvoiceScreenState extends State<InvoiceScreen> {
  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: AppBar(
        leading: const GetBack(child: Icon(Icons.arrow_back_rounded)),
        centerTitle: true,
        title: Text(
          'Invoice',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(children: [
          Container(
            // height: 397.h,
            width: Get.width,
            padding: EdgeInsets.all(25.r),
            margin: EdgeInsets.only(top: 20.h),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.r),
                color: whiteColor,
                boxShadow: [
                  BoxShadow(
                    color: grayColor.withAlpha((0.4 * 255).round()),

                    blurRadius: 24,
                    offset: const Offset(0, 0), // changes position of shadow
                  )
                ]),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                'Invoice Details',
                style: TextStyle(
                    fontSize: 18.sp, color: darktextColor, fontWeight: bold),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Participants Name',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: darktextColor,
                              fontWeight: medium),
                        ),
                        Text(
                          data.user!.userName.toString(),
                          style: TextStyle(
                              fontSize: 11.sp,
                              color: themeColor,
                              fontWeight: regular),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                      height: 50.h,
                      width: 50.w,
                      child: VerticalDivider(
                        color: grayColor.withAlpha((0.2 * 255).round()),
                      )),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Invoice Date',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: darktextColor,
                              fontWeight: medium),
                        ),
                        Text(
                          formateMMMDDYYYYHHMM(data.createdAt.toString()),
                          style: TextStyle(
                              fontSize: 11.sp,
                              color: themeColor,
                              fontWeight: regular),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              20.h.verticalSpace,
              Divider(
                color: grayColor.withAlpha((0.2 * 255).round()),
              ),
              20.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Participants Num',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: darktextColor,
                              fontWeight: medium),
                        ),
                        Text(
                          data.user!.phoneNumber.toString(),
                          style: TextStyle(
                              fontSize: 11.sp,
                              color: themeColor,
                              fontWeight: regular),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                      height: 50.h,
                      width: 50.w,
                      child: VerticalDivider(
                        color: grayColor.withAlpha((0.2 * 255).round()),
                      )),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Event Name',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: darktextColor,
                              fontWeight: medium),
                        ),
                        Text(
                          data.event!.name.toString(),
                          style: TextStyle(
                              fontSize: 11.sp,
                              color: themeColor,
                              fontWeight: regular),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              20.h.verticalSpace,
              Divider(
                color: grayColor.withAlpha((0.2 * 255).round()),
              ),
              20.h.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tickets',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: darktextColor,
                              fontWeight: medium),
                        ),
                        Text(
                          data.count.toString(),
                          style: TextStyle(
                              fontSize: 11.sp,
                              color: themeColor,
                              fontWeight: regular),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                      height: 50.h,
                      width: 50.w,
                      child: VerticalDivider(
                        color: grayColor.withAlpha((0.2 * 255).round()),
                      )),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Amount',
                          style: TextStyle(
                              fontSize: 13.sp,
                              color: darktextColor,
                              fontWeight: medium),
                        ),
                        Text(
                          '\$${data.price}',
                          style: TextStyle(
                              fontSize: 11.sp,
                              color: themeColor,
                              fontWeight: regular),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
