import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:gopokoloko/controllers/report_controller/report_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';

class ReportUserScreen extends StatefulWidget {
  final String userId;
  final bool isvendorflow;
  const ReportUserScreen(
      {super.key, required this.userId, required this.isvendorflow});

  @override
  State<ReportUserScreen> createState() => _ReportUserScreenState();
}

class _ReportUserScreenState extends State<ReportUserScreen> {
  final ReportController reportController = Get.put(ReportController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
          ),
        ),
        centerTitle: true,
        title: Text(
          "Report",
          style: GoogleFonts.poppins(
            fontSize: 21.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SizedBox(
        width: 1.sw,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 40, horizontal: 58.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reason',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,
                  DropdownButtonFormField2<String>(
                    isExpanded: true,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintStyle: TextStyle(
                          color: Colors.grey.withAlpha((0.75 * 255).round()),
                          fontFamily: 'Poppins',
                          fontSize: 14.sp),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 15.h),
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
                            color: mgrey.withAlpha((0.3 * 255).round()),
                            width: 1.5),
                        borderRadius:
                            BorderRadius.all(Radius.circular(100.0.r)),
                      ),
                    ),
                    hint: Text(
                      'Reason',
                      style: TextStyle(
                          color: Colors.grey.withAlpha((0.75 * 255).round()),
                          fontFamily: 'Poppins',
                          fontSize: 14.sp),
                    ),
                    items: reportController.reportReasons
                        .map((item) => DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                ),
                              ),
                            ))
                        .toList(),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (value) {
                      if (value == null) {
                        return '* Required';
                      }
                      return null;
                    },
                    onChanged: (value) {
                      //Do something when selected item is changed.
                      reportController.reasonController.text = value ?? "";
                    },
                    onSaved: (value) {
                      selectedValue = value.toString();
                    },
                    buttonStyleData: const ButtonStyleData(
                      padding: EdgeInsets.only(right: 8),
                    ),
                    iconStyleData: const IconStyleData(
                      icon: Icon(
                        Icons.keyboard_arrow_down_rounded,
                        color: mgrey,
                      ),
                      iconSize: 24,
                    ),
                    dropdownStyleData: DropdownStyleData(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    menuItemStyleData: const MenuItemStyleData(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                    ),
                  ),
                  20.verticalSpace,
                  const Text(
                    'Description',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff667080)),
                  ),
                  4.h.verticalSpace,
                  NormalTextField(
                    inputController: reportController.descriptionController,
                    text: 'Description',
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return '* Required';
                      } else {
                        return null;
                      }
                    },
                    maxLines: 5,
                  ),
                  30.verticalSpace,
                  Obx(() {
                    return GestureDetector(
                      onTap: () {
                        if (formKey.currentState!.validate()) {
                          reportController.reportUser(
                              widget.userId, widget.isvendorflow);
                        }
                      },
                      child: Center(
                        child: SizedBox(
                          height: 50,
                          width: 295,
                          child: Button1(
                            isLoading: reportController.reportLoading.value,
                            title: "Submit",
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
