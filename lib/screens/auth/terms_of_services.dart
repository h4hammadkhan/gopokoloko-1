import 'package:flutter/gestures.dart';
import 'package:gopokoloko/controllers/authControllers/signup_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import '../../utils/common_methods.dart';

class TermsOfService extends StatefulWidget {
  const TermsOfService({super.key});

  @override
  State<TermsOfService> createState() => _TermsOfServiceState();
}

class _TermsOfServiceState extends State<TermsOfService> {
  bool isCollapsed = false;
  bool isCollapsed1 = false;

  final sc = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          leading: const GetBack(
            child: Icon(
              Icons.arrow_back_rounded,
              color: mgrey,
            ),
          ),
          centerTitle: true,
          title: Text(
            'Terms of Service',
            style: GoogleFonts.poppins(
                fontSize: 22.sp,
                color: blackColor,
                fontWeight: FontWeight.w600),
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 5.h),
                margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                width: Get.width,
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withAlpha((0.5 * 255).round()),
                          blurRadius: 6,
                          spreadRadius: 0,
                          offset: const Offset(0, 3))
                    ],
                    color: Colors.white,
                    border: Border.all(width: 0.7, color: mblue),
                    borderRadius: BorderRadius.all(Radius.circular(20.r))),
                child: Theme(
                  data: ThemeData().copyWith(dividerColor: Colors.transparent),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      ExpansionTile(
                        backgroundColor: Colors.transparent,
                        childrenPadding: EdgeInsets.zero,
                        onExpansionChanged: (value) {
                          setState(() {
                            isCollapsed = !isCollapsed;
                          });
                        },
                        tilePadding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                        ),
                        trailing: isCollapsed
                            ? const Icon(
                                Icons.keyboard_arrow_up_rounded,
                                color: themeColor,
                                size: 40,
                              )
                            : const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: themeColor,
                                size: 40,
                              ),
                        title: Text(
                          "Terms of Service",
                          style: TextStyle(
                              color: blackColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.normal),
                        ),
                        children: [
                          Divider(
                            thickness: 1,
                            color: mgrey.withAlpha((0.3 * 255).round()),
                            endIndent: 20.w,
                            indent: 20.w,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 20.r,
                            ),
                            child: Text(
                              "Welcome to GoPokoloko! By using our app, you acknowledge and agree to our terms that govern the relationship between you and our service. As a user, you are expected to engage respectfully and responsibly, adhering to all guidelines set forth. This includes refraining from any disruptive activities, such as harassment, spamming, or posting false information. We retain the right to suspend or terminate accounts that violate these terms. In return, we are dedicated to protecting your data, providing reliable support, and ensuring a seamless experience. \n\nWe are committed to maintaining the integrity of our services while respecting your rights. Our intellectual property rights safeguard all content and features within the app; unauthorized reproduction or distribution is prohibited. If disputes arise, we encourage resolution through direct communication and may utilize a mediation process if necessary. While we aim for the highest quality, we limit our liability as permitted by law. By continuing to use our app, you accept and agree to these terms. Thank you for choosing us!",
                              style: TextStyle(
                                  color: const Color(0xFF667080),
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.normal),
                            ),
                          ),
                          15.verticalSpace,
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              16.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() {
                    return SizedBox(
                      height: 24.0,
                      width: 24.0,
                      child: Checkbox(
                        value: sc.privacyPolicyCheck.value,
                        activeColor: themeColor,
                        onChanged: (va) {
                          sc.privacyPolicyCheck.value = va!;
                        },
                      ),
                    );
                  }),
                  5.horizontalSpace,
                  SizedBox(
                    width: 0.8.sw,
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: "I agree to the",
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: const Color(0xff3D3D3D),
                            ),
                          ),
                          TextSpan(
                            text: ' Privacy Policy',
                            style: GoogleFonts.poppins(
                              decoration: TextDecoration.underline,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xff3D3D3D),
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Utils.urlLaunch(
                                    "https://gopokoloko.com/privacy-policy/");
                              },
                          ),
                          TextSpan(
                            text: ' and',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: FontWeight.w300,
                              color: const Color(0xff3D3D3D),
                            ),
                          ),
                          TextSpan(
                            text: ' Terms & Conditions',
                            style: GoogleFonts.poppins(
                                decoration: TextDecoration.underline,
                                fontSize: 13.sp,
                                color: blackColor,
                                fontWeight: FontWeight.w600),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Utils.urlLaunch(
                                    "https://gopokoloko.com/terms-conditions/");
                              },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ).paddingSymmetric(horizontal: 20.w),
              32.h.verticalSpace,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 21.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        rejectDialog(context);
                      },
                      child: SizedBox(
                        width: 0.2.sh,
                        height: 50.h,
                        child: const Button2(title: "Reject"),
                      ),
                    ),
                    10.w.horizontalSpace,
                    SizedBox(
                      width: 0.2.sh,
                      height: 50.h,
                      child: Button1(
                        title: "Accept",
                        onTap: () async {
                          if (sc.privacyPolicyCheck.value) {
                            await sc.signup(context: context);
                          } else {
                            Utils.snackBar(
                              "Error",
                              "Please agree to the privacy policy and terms & conditions",
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
              40.verticalSpace,
            ],
          ),
        ));
  }
}
