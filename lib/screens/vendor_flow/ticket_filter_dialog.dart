import 'package:flutter/cupertino.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_vendor_ticket_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:intl/intl.dart';

class TicketFilterDialog extends StatefulWidget {
  const TicketFilterDialog({super.key});

  @override
  State<TicketFilterDialog> createState() => _TicketFilterDialogState();
}

class _TicketFilterDialogState extends State<TicketFilterDialog> {
  final vc = Get.put(GetVendorTicketController());

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      child: Container(
        height: 290.h,
        width: 382.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                34.verticalSpace,
                Text(
                  'Filter',
                  style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xffA30100)),
                ),
                32.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    5.h.verticalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Start Date",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff667080)),
                        ),
                        SizedBox(
                          width: 150.w,
                          child: TextFormField(
                            controller: vc.starttime,
                            onTap: () async {
                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2050),
                              );
                              if (pickedDate != null) {
                                vc.starttime.text = DateFormat.yMMMMd().format(
                                    pickedDate); // Displayed in MM/DD/YYYY
                                vc.startDateFormatted.value =
                                    DateFormat('yyyy-MM-dd')
                                        .format(pickedDate); // For API
                                setState(() {});
                              }
                            },
                            readOnly: true,
                            cursorColor: mgrey,
                            keyboardType: TextInputType.emailAddress,
                            style: GoogleFonts.lato(
                                fontSize: 10.sp,
                                color: const Color(0xff747474),
                                fontWeight: FontWeight.w400),
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              hintText: "MM/DD/YYYY",
                              suffixIcon: const Icon(
                                Icons.calendar_month,
                                color: mgrey,
                              ),
                              hintStyle: TextStyle(
                                  color: Colors.grey
                                      .withAlpha((0.75 * 255).round()),
                                  fontFamily: 'Poppins',
                                  fontSize: 12.sp),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20.0.w, vertical: 15.h),
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: mgrey, width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mgrey.withAlpha((0.3 * 255).round()),
                                    width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    15.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "End Date",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff667080)),
                        ),
                        SizedBox(
                          width: 150.w,
                          child: TextFormField(
                            controller: vc.endtime,
                            onTap: () async {
                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2050),
                              );
                              if (pickedDate != null) {
                                vc.endtime.text = DateFormat.yMMMd().format(
                                    pickedDate); // Displayed in MM/DD/YYYY
                                vc.endDateFormatted.value =
                                    DateFormat('yyyy-MM-dd')
                                        .format(pickedDate); // For API
                                setState(() {});
                              }
                            },
                            readOnly: true,
                            cursorColor: mgrey,
                            keyboardType: TextInputType.emailAddress,
                            style: GoogleFonts.lato(
                                fontSize: 10.sp,
                                color: const Color(0xff747474),
                                fontWeight: FontWeight.w400),
                            decoration: InputDecoration(
                              fillColor: Colors.white,
                              hintText: "MM/DD/YYYY",
                              suffixIcon: const Icon(
                                Icons.calendar_month,
                                color: mgrey,
                              ),
                              hintStyle: TextStyle(
                                  color: Colors.grey
                                      .withAlpha((0.75 * 255).round()),
                                  fontFamily: 'Poppins',
                                  fontSize: 12.sp),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20.0.w, vertical: 15.h),
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide:
                                    const BorderSide(color: mgrey, width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: mgrey.withAlpha((0.3 * 255).round()),
                                    width: 1.5),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(100.0.r)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                24.verticalSpace,
                GestureDetector(
                  onTap: () {
                    vc.getTicketFilterApi(pageKey: 1);
                    vc.filterTicketsPagingController.refresh();
                    Get.close(1);
                  },
                  child: Container(
                    height: 50.h,
                    width: 0.73.sw,
                    decoration: BoxDecoration(
                      color: const Color(0xffA30100),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Center(
                      child: Text(
                        "Save",
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              right: 15,
              top: 15,
              child: GestureDetector(
                onTap: () {
                  Get.close(1);
                },
                child: const Icon(
                  CupertinoIcons.clear,
                  size: 30,
                  color: Color(0xff667080),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
