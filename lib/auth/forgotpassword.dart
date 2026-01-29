import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/authControllers/forgot_password_controller.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/validators.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final forgotPasswordController = Get.put(ForgotPasswordController());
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
            key: forgotPasswordController.formKey,
            child: Column(
              children: [
                215.h.horizontalSpace,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 68.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      200.h.verticalSpace,
                      SizedBox(
                        width: 195.w,
                        height: 92.h,
                        child: RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Forgot Password?        ',
                                style: TextStyle(
                                    fontSize: 35.sp,
                                    color: const Color(0xffA30100),
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                      ),
                      16.h.horizontalSpace,
                      SizedBox(
                        width: 252.w,
                        height: 46.h,
                        child: RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    'Please enter your email to reset password.',
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  color: const Color(0xff03071D),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      72.h.verticalSpace,
                      const Text(
                        'Email',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff667080)),
                      ),
                      4.h.verticalSpace,
                      // AuthTextField(
                      //   widthh: 295.w,
                      //   isPassword: false,
                      //   hint: 'email@domain.com',
                      // ),
                      NormalTextField(
                        text: 'email@domain.com',
                        validator: (email) {
                          return emailValidator(email!);
                        },
                        inputController: forgotPasswordController.email,
                      ),
                      24.h.verticalSpace,
                      Obx(() {
                        return GestureDetector(
                          onTap: () {
                            forgotPasswordController.forgotPassword(
                                context: context);
                          },
                          child: Container(
                            height: 50.h,
                            width: 295.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: const Color(0xffA30100),
                            ),
                            child: Center(
                              child: forgotPasswordController.isLoading.value
                                  ? CircularProgressIndicator(
                                      color: whiteColor,
                                    )
                                  : Text(
                                      'Continue',
                                      style: TextStyle(color: Colors.white),
                                    ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                100.h.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
