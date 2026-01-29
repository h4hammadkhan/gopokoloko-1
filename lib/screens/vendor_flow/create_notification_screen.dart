import 'package:gopokoloko/screens/vendor_flow/push_notification_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:intl/intl.dart';

class CreateNotificationScreen extends StatefulWidget {
  const CreateNotificationScreen({super.key});

  @override
  State<CreateNotificationScreen> createState() =>
      _CreateNotificationScreenState();
}

class _CreateNotificationScreenState extends State<CreateNotificationScreen> {
  TextEditingController dateController = TextEditingController();
  TextEditingController timeController = TextEditingController();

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
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          'Create Notification',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Padding(
          padding: EdgeInsets.only(left: 50.w, right: 50.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 50.h,
                ),
                Text(
                  'Event Name',
                  style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: mgrey,
                      fontWeight: FontWeight.w600),
                ),
                5.h.verticalSpace,
                const NormalTextField(text: "Music"),
                24.h.verticalSpace,
                Text(
                  'Event Date',
                  style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: mgrey,
                      fontWeight: FontWeight.w600),
                ),
                5.h.verticalSpace,
                SizedBox(
                  child: TextFormField(
                    controller: dateController,
                    onTap: () async {
                      await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1970),
                              lastDate: DateTime(2050))
                          .then((value) {
                        if (value != null) {
                          String formattedDate =
                              DateFormat.yMMMd().format(value);
                          dateController.text = formattedDate.toString();
                          setState(() {});
                        }
                      });
                    },
                    readOnly: true,
                    cursorColor: mgrey,
                    keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.lato(
                        fontSize: 18.sp,
                        color: const Color(0xff747474),
                        fontWeight: FontWeight.w400),
                    decoration: InputDecoration(
                      // prefixIcon: Icon(Icons.email),S
                      fillColor: Colors.white,
                      hintText: "MM/DD/YYYY",
                      suffixIcon: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: mgrey,
                      ),
                      hintStyle: TextStyle(
                          color: Colors.grey.withAlpha((0.75 * 255).round()),
                          fontFamily: 'Poppins',
                          fontSize: 14.sp),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 20.0.w, vertical: 15.h),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: themeColor, width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: mgrey, width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: themeColor, width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: mgrey.withAlpha((0.3 * 255).round()), width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                    ),
                  ),
                ),
                24.h.verticalSpace,
                Text(
                  'Event Time',
                  style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: mgrey,
                      fontWeight: FontWeight.w600),
                ),
                5.h.verticalSpace,
                SizedBox(
                  child: TextFormField(
                    controller: timeController,
                    onTap: () async {
                      await showTimePicker(
                              context: context,
                              initialTime:
                                  const TimeOfDay(hour: 00, minute: 00))
                          .then((value) {
                        if (value != null) {
                          String formattedDate =
                              DateFormat.Hm().format(DateTime.now());
                          timeController.text = formattedDate.toString();
                          setState(() {});
                        }
                      });
                    },
                    readOnly: true,
                    cursorColor: mgrey,
                    keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.lato(
                        fontSize: 18.sp,
                        color: const Color(0xff747474),
                        fontWeight: FontWeight.w400),
                    decoration: InputDecoration(
                      // prefixIcon: Icon(Icons.email),S
                      fillColor: Colors.white,
                      hintText: "00:00",
                      suffixIcon: const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: mgrey,
                      ),
                      hintStyle: TextStyle(
                          color: Colors.grey.withAlpha((0.75 * 255).round()),
                          fontFamily: 'Poppins',
                          fontSize: 14.sp),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 20.0.w, vertical: 15.h),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: themeColor, width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: mgrey, width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: themeColor, width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: mgrey.withAlpha((0.3 * 255).round()), width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                    ),
                  ),
                ),
                24.h.verticalSpace,
                Text(
                  'Subject',
                  style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: mgrey,
                      fontWeight: FontWeight.w600),
                ),
                5.h.verticalSpace,
                SizedBox(
                  child: TextFormField(
                    maxLines: 3,
                    cursorColor: mgrey,
                    keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.lato(
                        fontSize: 18.sp,
                        color: const Color(0xff747474),
                        fontWeight: FontWeight.w400),
                    decoration: InputDecoration(
                      // prefixIcon: Icon(Icons.email),
                      filled: true,
                      fillColor: Colors.white,

                      hintText:
                          "ipsum dolor sit amet, consectetur adipiscing elit.",
                      hintStyle: TextStyle(
                          color: Colors.grey.withAlpha((0.75 * 255).round()),
                          fontFamily: 'Poppins',
                          fontSize: 14.sp),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 15.h),
                      border: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: themeColor, width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: mgrey, width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide:
                            const BorderSide(color: themeColor, width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                            color: mgrey.withAlpha((0.3 * 255).round()), width: 1.5),
                        borderRadius: BorderRadius.all(Radius.circular(30.0.r)),
                      ),
                    ),
                  ),
                ),
                16.h.verticalSpace,
                Center(
                  child: SizedBox(
                    height: 50.h,
                    width: 0.72.sw,
                    child: InkWell(
                        onTap: () =>
                            Get.to(() => const PushNotificationScreen()),
                        child: const Button1(title: "Send")),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final List<String> genderItems = ['1st Row', '2nd Row', '3rd Row '];

String? selectedValue;
