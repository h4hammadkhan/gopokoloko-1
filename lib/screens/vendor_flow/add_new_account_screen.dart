import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/User%20Flow/tickets_screen.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:gopokoloko/screens/vendor_flow/payment_history.dart';
import 'package:gopokoloko/widgets/back_widget.dart';

class AddNewAccount extends StatefulWidget {
  const AddNewAccount({super.key});

  @override
  State<AddNewAccount> createState() => _AddNewAccountState();
}

class _AddNewAccountState extends State<AddNewAccount> {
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
          "Add New Account",
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(
              0xff03071D,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 55, right: 55, top: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Name',
              style: GoogleFonts.poppins(
                  fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
            ),
            4.h.verticalSpace,
            const NormalTextField(
              text: "jamesrebort",
            ),
            20.verticalSpace,
            Text(
              'Email Address',
              style: GoogleFonts.poppins(
                  fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
            ),
            4.h.verticalSpace,
            const NormalTextField(
              text: "jamesrebort@gmail.com",
            ),
            20.verticalSpace,
            Text(
              'Account Number',
              style: GoogleFonts.poppins(
                  fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
            ),
            4.h.verticalSpace,
            const NormalTextField(
              text: "*** *** ***4564",
            ),
            20.verticalSpace,
            Text(
              'Currency',
              style: GoogleFonts.poppins(
                  fontSize: 14.sp, color: mgrey, fontWeight: FontWeight.w600),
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
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
                border: OutlineInputBorder(
                  borderSide: const BorderSide(color: themeColor, width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: mgrey, width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: themeColor, width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide:
                      BorderSide(color: mgrey.withAlpha((0.3 * 255).round()), width: 1.5),
                  borderRadius: BorderRadius.all(Radius.circular(100.0.r)),
                ),
              ),
              hint: Text(
                'Currency',
                style: TextStyle(
                    color: Colors.grey.withAlpha((0.75 * 255).round()),
                    fontFamily: 'Poppins',
                    fontSize: 14.sp),
              ),
              items: currency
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
              validator: (value) {
                if (value == null) {
                  return 'Please select gender.';
                }
                return null;
              },
              onChanged: (value) {
                //Do something when selected item is changed.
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
            30.verticalSpace,
            GestureDetector(
              onTap: () {
                showDialog(
                  barrierColor: const Color(0xff667080).withAlpha((0.8 * 255).round()),
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      insetPadding: EdgeInsets.zero,
                      surfaceTintColor: Colors.white,
                      actions: [
                        SizedBox(
                          width: 0.65.sw,
                          child: Column(
                            children: [
                              26.verticalSpace,
                              Text(
                                'Stripe has been connected successfully.',
                                style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  color: const Color(0xff03071D),
                                  fontWeight: FontWeight.w400,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              26.verticalSpace,
                              GestureDetector(
                                onTap: () {
                                  Get.to(() => const AfterTransfer());
                                },
                                child: Container(
                                  height: 50,
                                  width: 295.w,
                                  decoration: BoxDecoration(
                                    color: const Color(0xffA30100),
                                    borderRadius: BorderRadius.circular(100.r),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Transfer",
                                      style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Container(
                height: 50.h,
                width: 295.w,
                decoration: BoxDecoration(
                  color: const Color(0xffA30100),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Center(
                  child: Text(
                    "Create Now",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
