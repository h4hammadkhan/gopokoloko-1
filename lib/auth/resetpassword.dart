// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/authControllers/change_password_controller.dart';
import 'package:gopokoloko/utils/validators.dart';
import 'package:gopokoloko/widgets/password_textfield.dart';

class ResetPaswword extends StatefulWidget {
  const ResetPaswword({super.key});

  @override
  State<ResetPaswword> createState() => _ResetPaswwordState();
}

class _ResetPaswwordState extends State<ResetPaswword> {
  final rp = Get.put(ChangePassword());
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Container(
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
              key: rp.formKey,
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
                          width: 179.w,
                          height: 92.h,
                          child: RichText(
                            textAlign: TextAlign.start,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Enter New Password       ',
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
                                  text: 'Please enter your new password.',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: const Color(0xff03071D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        48.h.verticalSpace,
                        const Text('Password'),
                        4.h.verticalSpace,
                        PasswordTextField(
                          text: 'Password',
                          validator: (password) {
                            return passwordValidator(password!);
                          },
                          inputController: rp.password,
                        ),
                        24.h.verticalSpace,
                        const Text(
                          'Re-type Password',
                        ),
                        4.h.verticalSpace,
                        PasswordTextField(
                          text: 'Re-type Password',
                          validator: (password2) {
                            return passwordValidator(password2!,
                                password2: rp.password.text);
                          },
                          inputController: rp.retypePassword,
                        ),
                        4.h.verticalSpace,
                        24.h.verticalSpace,
                        GestureDetector(
                          onTap: () {
                            rp.changePassword(context: context);
                          },
                          child: Container(
                            height: 50.h,
                            width: 295.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(22),
                              color: const Color(0xffA30100),
                            ),
                            child: const Center(
                              child: Text(
                                'Reset Password',
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  100.h.verticalSpace,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
