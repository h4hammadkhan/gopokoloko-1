// ignore_for_file: must_be_immutable
import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/controllers/authControllers/otp_controller.dart';
import 'package:gopokoloko/utils/enums.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

class OtpScreen extends StatefulWidget {
  IsFrom from;
  OtpScreen({super.key, required this.from});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final oc = Get.put(OtpController());
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          // foregroundColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          // shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back,
              color: Color(0xff667080),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Form(
            key: oc.formKey,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 68.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      170.h.verticalSpace,
                      Center(
                        child: Text(
                          'OTP',
                          style: GoogleFonts.poppins(
                              fontSize: 35.sp,
                              color: const Color(0xffA30100),
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Center(
                          child: Text(
                            ' "We have sent you an email containing 4 digits verification code. Please enter the code to verify your identity"',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: const Color(0xff03071D),
                              // fontWeight: FontWeight.normal),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                30.h.verticalSpace,
                Obx(() => Padding(
                      padding: EdgeInsets.symmetric(horizontal: 45.w),
                      child: SizedBox(
                        width: 0.6.sw,
                        height: 49.h,
                        child: OTPTextField(
                          controller: oc.otpController.value,
                          onChanged: (value) {
                            oc.otpControllerfield.value.text = value;
                          },
                          onCompleted: (value) async {
                            Future.delayed(const Duration(milliseconds: 500),
                                () async {
                              if (context.mounted) {
                                final res = await oc.otpApi(
                                  context: context,
                                  isFrom: widget.from,
                                );
                                if (res['statusCode'] == 400) {
                                  oc.isCountOver.value = false;
                                  oc.countDownController.restart(duration: 0);
                                }
                              }
                            });
                          },
                          fieldWidth: 49.w,
                          length: 4,
                          outlineBorderRadius: 100.r,
                          fieldStyle: FieldStyle.box,
                          spaceBetween: 8.w,
                          otpFieldStyle: OtpFieldStyle(
                            disabledBorderColor: const Color(0xffA30100),
                            focusBorderColor: const Color(0xffA30100),
                            enabledBorderColor: const Color(0xffA30100),
                            errorBorderColor: const Color(0xffA30100),
                          ),
                        ),
                      ),
                    )),
                46.h.verticalSpace,
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        spreadRadius: 2,
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: CircularCountDownTimer(
                    duration: 60,
                    initialDuration: 0,
                    controller: oc.countDownController,
                    width: MediaQuery.of(context).size.width / 3.w,
                    height: MediaQuery.of(context).size.height / 3.h,
                    ringColor: Colors.white,
                    fillColor: const Color(0xffA30100),
                    backgroundColor: Colors.transparent,
                    strokeWidth: 10,
                    strokeCap: StrokeCap.round,
                    textStyle: const TextStyle(
                        fontSize: 18.0,
                        color: Colors.black,
                        fontWeight: FontWeight.bold),
                    textFormat: CountdownTextFormat.MM_SS,
                    isReverse: true,
                    isReverseAnimation: false,
                    isTimerTextShown: true,
                    autoStart: true,
                    onStart: () {
                      oc.isCountOver.value = true;
                    },
                    onComplete: () {
                      oc.isCountOver.value = false;
                    },
                    onChange: (String timeStamp) {
                      debugPrint('Countdown Changed $timeStamp');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.only(bottom: 20.h),
          child: Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  " Code didn't receive? ",
                  style: TextStyle(fontSize: 16.sp),
                ),
                const SizedBox(
                  width: 2,
                ),
                GestureDetector(
                  onTap: () {
                    if (!oc.isCountOver.value) {
                      oc.otpController.value.clear();
                      oc.otpControllerfield.value.clear();
                      oc.countDownController.restart(duration: 60);
                      oc.resendOtp(context: context);
                    }
                  },
                  child: Text(
                    'Resend',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: oc.isCountOver.value
                          ? Colors.transparent
                          : const Color(0xffA30100),
                      decoration: TextDecoration.underline,
                      decorationColor: const Color(0xffA30100),
                    ),
                  ),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
