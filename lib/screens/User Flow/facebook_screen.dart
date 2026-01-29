import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';

class FacebookScreen extends StatefulWidget {
  const FacebookScreen({super.key});

  @override
  State<FacebookScreen> createState() => _FacebookScreenState();
}

class _FacebookScreenState extends State<FacebookScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: whiteColor,
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          backgroundColor: Colors.white,
          elevation: 0,
          leading: GestureDetector(
              onTap: () {
                Get.back();
              },
              child: const Icon(Icons.arrow_back)),
          centerTitle: true,
          title: Text(
            "Facebook",
            style: TextStyle(
                fontSize: 21.sp, fontWeight: bold, color: darktextColor),
          ),
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 60.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.h.verticalSpace,
                Text(
                  'User Name*',
                  style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: mgrey,
                      fontWeight: FontWeight.w600),
                ),
                10.h.verticalSpace,
                const NormalTextField(text: "enter your name"),
                24.h.verticalSpace,
                SizedBox(
                    height: 50.h,
                    child: const GetBack(child: Button1(title: "Connect")))
              ],
            )));
  }
}
