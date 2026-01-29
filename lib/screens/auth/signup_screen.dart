// ignore_for_file: body_might_complete_normally_nullable
import 'package:gopokoloko/controllers/authControllers/signup_controller.dart';
import 'package:gopokoloko/screens/auth/login_screen.dart';
import 'package:gopokoloko/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:gopokoloko/widgets/password_textfield.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final signupController = Get.put(SignUpController());
  final passwordFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.transparent,
        leading: const GetBack(
          child: Icon(
            Icons.arrow_back_rounded,
            color: mgrey,
          ),
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: Form(
          key: signupController.formKey,
          child: Column(
            children: [
              Container(
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                          "assets/images/bg.png",
                        ),
                        fit: BoxFit.cover)),
                height: Get.height,
                width: Get.width,
                child: Padding(
                  padding: EdgeInsets.only(left: 68.w, right: 68.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 200.h,
                      ),
                      RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          text: 'Hey,',
                          style: GoogleFonts.poppins(
                              fontSize: 35.sp,
                              color: themeColor,
                              fontWeight: FontWeight.bold),
                          children: <TextSpan>[
                            TextSpan(
                                text: '\nSign Up Now',
                                style: TextStyle(
                                    fontSize: 35.sp,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    height: 0.99)),
                          ],
                        ),
                      ),
                      16.h.verticalSpace,
                      InkWell(
                        onTap: () {
                          Get.to(() => const LoginScreen());
                        },
                        child: RichText(
                          textAlign: TextAlign.start,
                          text: TextSpan(
                            text: 'Already have an account?',
                            style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: Colors.black,
                                fontWeight: FontWeight.normal),
                            children: <TextSpan>[
                              TextSpan(
                                text: ' Log In',
                                style: GoogleFonts.poppins(
                                    fontSize: 16.sp,
                                    color: themeColor,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                      48.h.verticalSpace,
                      Text(
                        'Email',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                      4.h.verticalSpace,
                      NormalTextField(
                        text: "email@domain.com",
                        inputController: signupController.emailController,
                        validator: (email) => emailValidator(email!),
                      ),
                      24.h.verticalSpace,
                      Text(
                        'Password',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                      4.h.verticalSpace,
                      PasswordTextField(
                        inputController: signupController.passwordController,
                        validator: (password) => passwordValidator(password!),
                        text: "Password",
                      ),
                      24.h.verticalSpace,
                      Text(
                        'Confirm Password',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                      4.h.verticalSpace,
                      PasswordTextField(
                        text: "Confirm Password",
                        inputController:
                            signupController.confirmPasswordController,
                        validator: (cp) => passwordValidator(cp!,
                            password2:
                                signupController.passwordController.text),
                      ),
                      24.h.verticalSpace,
                      Obx(() {
                        return SizedBox(
                          height: 50.h,
                          child: Button1(
                            isLoading: signupController.loading.value,
                            title: "Sign Up",
                            onTap: () {
                              signupController.checkkUserValidateApi(
                                  context: context);
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
