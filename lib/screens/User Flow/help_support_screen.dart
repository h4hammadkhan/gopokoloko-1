import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import '../../utils/common_methods.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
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
            'Help Support',
            style: GoogleFonts.poppins(
                fontSize: 22.sp, color: blackColor, fontWeight: bold),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Email Us At:",
                    style: TextStyle(
                        fontSize: 22.sp, color: themeColor, fontWeight: bold)),
                Text("help@gopokoloko.com",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: blackColor,
                      fontWeight: regular,
                    )),
                16.h.verticalSpace,
                Text(
                    "Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore et dolore magna aliquyam erat, sed diam voluptua. At vero eos et accusam et justo duo dolores et ea rebum. Stet clita kasd gubergren, no sea takimata sanctus est Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet, consetetur sadipscing elitr, sed diam nonumy eirmod tempor invidunt ut labore.",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: blackColor,
                      fontWeight: regular,
                    )),
                32.h.verticalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 50.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Name',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                      5.h.verticalSpace,
                      const NormalTextField(text: "Enter your name"),
                      24.h.verticalSpace,
                      Text(
                        'Password',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                      5.h.verticalSpace,
                      const NormalTextField(text: "email@domain.com"),
                      24.h.verticalSpace,
                      Text(
                        'Message',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                      5.h.verticalSpace,
                      SizedBox(
                        height: 150.h,
                        child: TextFormField(
                          cursorColor: mgrey,
                          maxLines: 50,
                          keyboardType: TextInputType.emailAddress,
                          style: GoogleFonts.lato(
                              fontSize: 18.sp,
                              color: const Color(0xff747474),
                              fontWeight: FontWeight.w400),
                          decoration: InputDecoration(
                            // prefixIcon: Icon(Icons.email),
                            filled: true,
                            fillColor: Colors.white,

                            hintStyle: TextStyle(
                                color:
                                    Colors.grey.withAlpha((0.75 * 255).round()),
                                fontFamily: 'Poppins',
                                fontSize: 14.sp),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 15.h),
                            border: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  color: themeColor, width: 1.5),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0.r)),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide:
                                  const BorderSide(color: mgrey, width: 1.5),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0.r)),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                  color: themeColor, width: 1.5),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0.r)),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: mgrey.withAlpha((0.3 * 255).round()),
                                  width: 1.5),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(30.0.r)),
                            ),
                          ),
                        ),
                      ),
                      24.h.verticalSpace,
                      GestureDetector(
                        onTap: () {
                          messageSubmissionDialog(context);
                        },
                        child: SizedBox(
                          height: 50.h,
                          child: const Button1(title: "Submit"),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
