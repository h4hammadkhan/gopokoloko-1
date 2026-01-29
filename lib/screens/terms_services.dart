// ignore_for_file: use_full_hex_values_for_flutter_colors
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/screens/auth/signup_screen.dart';
import 'package:gopokoloko/utils/colors.dart';

class TermsAndServicesAnsar extends StatefulWidget {
  const TermsAndServicesAnsar({super.key});

  @override
  State<TermsAndServicesAnsar> createState() => _TermsAndServicesAnsarState();
}

class _TermsAndServicesAnsarState extends State<TermsAndServicesAnsar> {
  bool isCheck = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: Colors.grey,
          ),
        ),
        title: Text(
          'Terms of Service',
          style:
              GoogleFonts.poppins(fontSize: 22.sp, fontWeight: FontWeight.bold),
        ),
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            42.w.verticalSpace,
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: const Color(0xff19246A))),
                      child: ExpansionTile(
                        collapsedBackgroundColor: Colors.transparent,
                        clipBehavior: Clip.none,
                        shape: ShapeBorder.lerp(
                            InputBorder.none, InputBorder.none, 0.0),
                        backgroundColor: Colors.transparent,
                        onExpansionChanged: (value) {
                          setState(() {
                            isCheck = !isCheck;
                          });
                        },
                        trailing: Icon(
                          isCheck == true
                              ? Icons.keyboard_arrow_up_outlined
                              : Icons.keyboard_arrow_down_outlined,
                          size: 40,
                          color: const Color(0xffA30100),
                        ),
                        title: Text(
                          'Nullam Porta Diam Id Dolor',
                          style: TextStyle(
                              fontSize: 18.sp, fontWeight: FontWeight.bold),
                        ),
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(left: 20.w, right: 20.w),
                            child: const Divider(
                                height: 1, color: Color(0xffDDDEE6)),
                          ),
                          ListTile(
                            title: Text(
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam vitae vulputate velit. Nulla facilisi. Fusce interdum ornare arcu, quis accumsan sapien tincidunt vel. Donec tempus nibh a lectus eleifend, at aliquam quam pharetra. Aliquam blandit risus nunc, viverra porttitor ex mattis et. Maecenas accumsan felis et sem pellentesque faucibus.',
                              style: TextStyle(fontSize: 16.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            20.w.verticalSpace,
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                ),
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20.r),
                        border: Border.all(
                          color: const Color(0xff19246A),
                        ),
                      ),
                      child: ExpansionTile(
                        collapsedBackgroundColor: Colors.transparent,
                        clipBehavior: Clip.none,
                        backgroundColor: Colors.transparent,
                        shape: ShapeBorder.lerp(
                            InputBorder.none, InputBorder.none, 0.0),
                        onExpansionChanged: (value) {
                          setState(() {
                            isCheck = !isCheck;
                          });
                        },
                        trailing: Icon(
                          isCheck == true
                              ? Icons.keyboard_arrow_up_outlined
                              : Icons.keyboard_arrow_down_outlined,
                          size: 40,
                          color: const Color(0xffA30100),
                        ),
                        title: Text(
                          'Nullam Porta Diam Id Dolor',
                          style: TextStyle(
                              fontSize: 18.sp, fontWeight: FontWeight.bold),
                        ),
                        children: <Widget>[
                          Padding(
                            padding: EdgeInsets.only(left: 20.w, right: 20.w),
                            child: const Divider(
                              height: 1,
                              color: Color(0xffDDDEE6),
                            ),
                          ),
                          ListTile(
                            title: Text(
                              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nullam vitae vulputate velit. Nulla facilisi. Fusce interdum ornare arcu, quis accumsan sapien tincidunt vel. Donec tempus nibh a lectus eleifend, at aliquam quam pharetra. Aliquam blandit risus nunc, viverra porttitor ex mattis et. Maecenas accumsan felis et sem pellentesque faucibus.',
                              style: TextStyle(fontSize: 16.sp),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Container(
            //   // height: 70.h,
            //   width: 390.w,
            //   decoration: BoxDecoration(
            //     border: Border.all(color: kFieldBorderColor),
            //     borderRadius: BorderRadius.circular(20.r),
            //   ),
            //   child: Padding(
            //     padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            //     child: Column(children: [
            //       Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //         children: [
            //           Text(
            //             'Nullam Porta Diam Id Dolor',
            //             style: TextStyle(
            //                 fontSize: 21.sp, fontWeight: FontWeight.bold),
            //           ),
            //           Icon(
            //             Icons.keyboard_arrow_down_outlined,
            //             size: 38,
            //             color: Color(0xffA30100),
            //           )
            //         ],
            //       )
            //     ]),
            //   ),
            // ),
            32.w.verticalSpace,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: () {
                      //  print('object');
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            // backgroundColor: Colors.white,
                            // shadowColor: Colors.white,
                            surfaceTintColor: Colors.white,
                            actions: [
                              SizedBox(
                                height: 203.h,
                                width: 318.w,
                                // color: Colors.white,
                                child: Column(
                                  children: [
                                    40.w.verticalSpace,
                                    SizedBox(
                                      width: 140.w,
                                      height: 48.h,
                                      child: RichText(
                                        textAlign: TextAlign.center,
                                        text: const TextSpan(
                                          children: [
                                            TextSpan(
                                              text: 'Are You Sure You    ',
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            TextSpan(
                                              text: 'Want to reject?',
                                              style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    38.h.verticalSpace,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            Get.back();
                                          },
                                          child: Container(
                                            height: 50.h,
                                            width: 133.w,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                  color: const Color(
                                                      0xff19246a33)),
                                              borderRadius:
                                                  BorderRadius.circular(30.r),
                                            ),
                                            child: const Center(
                                              child: Text(
                                                'No ',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                    color: Color(0xff03071D)),
                                              ),
                                            ),
                                          ),
                                        ),
                                        12.h.horizontalSpace,
                                        GestureDetector(
                                          onTap: () {
                                            Get.to(() => const SignupScreen());
                                          },
                                          child: Container(
                                            height: 50.h,
                                            width: 133.w,
                                            decoration: BoxDecoration(
                                              color: const Color(0xffA30100),
                                              border: Border.all(
                                                  color: Colors.white),
                                              borderRadius:
                                                  BorderRadius.circular(30.r),
                                            ),
                                            child: const Center(
                                              child: Text(
                                                'Yes ',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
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
                      width: 186.w,
                      decoration: BoxDecoration(
                        border: Border.all(color: kFieldBorderColor),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: const Center(
                        child: Text(
                          'Reject',
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                  9.h.horizontalSpace,
                  GestureDetector(
                    child: Container(
                      height: 50.h,
                      width: 186.w,
                      decoration: BoxDecoration(
                        color: const Color(0xffA30100),
                        border: Border.all(color: kFieldBorderColor),
                        borderRadius: BorderRadius.circular(100.r),
                      ),
                      child: const Center(
                        child: Text(
                          'Accept',
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            324.w.verticalSpace,
          ],
        ),
      ),
    );
  }
}
