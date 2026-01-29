// ignore_for_file: deprecated_member_use
import 'package:flutter/gestures.dart';
import 'package:gopokoloko/auth/forgotpassword.dart';
import 'package:gopokoloko/controllers/authControllers/login_controller.dart';
import 'package:gopokoloko/screens/auth/signup_screen.dart';
import 'package:gopokoloko/screens/auth/welcome_screen.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/utils/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:gopokoloko/widgets/password_textfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginController = Get.put(LoginController());
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            Get.offAll(() => const WelcomeScreen());
          },
          child: const Icon(
            Icons.arrow_back,
            color: mgrey,
          ),
        ),
      ),
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: WillPopScope(
          onWillPop: () async {
            Get.offAll(() => const WelcomeScreen());
            return true;
          },
          child: Form(
            key: formKey,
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
                    padding: EdgeInsets.only(left: 55.w, right: 55.w),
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
                                  text: '\nLogin Now',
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
                            Get.to(() => const SignupScreen());
                          },
                          child: RichText(
                            textAlign: TextAlign.start,
                            text: TextSpan(
                              text: 'If you are new?',
                              style: GoogleFonts.poppins(
                                  fontSize: 16.sp,
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal),
                              children: <TextSpan>[
                                TextSpan(
                                  text: ' Create an Account',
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
                          inputController: loginController.emailController,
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
                          inputController: loginController.passwordController,
                          validator: (password) => passwordValidator(password!),
                          text: "Password",
                        ),
                        16.h.verticalSpace,
                        InkWell(
                          onTap: () {
                            Get.to(() => const ForgotPassword());
                          },
                          child: Row(
                            children: [
                              Text(
                                'Forgot Password?',
                                style: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    color: mgrey,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                        16.h.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(() {
                              return SizedBox(
                                height: 24.0,
                                width: 24.0,
                                child: Checkbox(
                                  value:
                                      loginController.privacyPolicyCheck.value,
                                  activeColor: themeColor,
                                  onChanged: (va) {
                                    loginController.privacyPolicyCheck.value =
                                        va!;
                                  },
                                ),
                              );
                            }),
                            5.horizontalSpace,
                            SizedBox(
                              width: 0.65.sw,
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
                        ),
                        16.verticalSpace,
                        Obx(() {
                          return GestureDetector(
                            onTap: () async {
                              if (formKey.currentState!.validate()) {
                                if (loginController.privacyPolicyCheck.value) {
                                  loginController.login(context: context);
                                } else {
                                  Utils.snackBar(
                                    "Error",
                                    "Please agree to the privacy policy and terms & conditions",
                                  );
                                }
                              }
                            },
                            child: SizedBox(
                              height: 50.h,
                              child: Button1(
                                  isLoading: loginController.isLoading.value,
                                  title: "Login"),
                            ),
                          );
                        }),
                        40.h.verticalSpace,
                        Center(
                          child: Text(
                            'Or Continue With',
                            style: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                color: blackColor,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                        16.h.verticalSpace,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (GetPlatform.isIOS)
                              GestureDetector(
                                onTap: () {
                                  // Todo: Apple Login
                                  loginController.appleLogin(context);
                                  // flow == 2
                                  //     ? Get.to(() => const VendorBottomNavBar())
                                  //     : flow == 1
                                  //         ? Get.to(() => const UserBottomNavBar())
                                  //         : Get.to(() => const BottomAppbar3());
                                },
                                child: Container(
                                  height: 70.h,
                                  width: 70.w,
                                  padding: EdgeInsets.all(20.r),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border:
                                          Border.all(width: .3, color: mgrey)),
                                  child: Image.asset(
                                      "assets/images/Icon awesome-apple.png"),
                                ),
                              ),
                            20.w.horizontalSpace,
                            GestureDetector(
                              onTap: () {
                                // Todo: Google Login
                                loginController.googleLogin(context);
                                // flow == 2
                                //     ? Get.to(
                                //         () => const VendorBottomNavBar(),
                                //       )
                                //     : flow == 1
                                //         ? Get.to(() => const UserBottomNavBar())
                                //         : Get.to(() => const BottomAppbar3());
                              },
                              child: Container(
                                height: 70.h,
                                width: 70.w,
                                padding: EdgeInsets.all(20.r),
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border:
                                        Border.all(width: .3, color: mgrey)),
                                child: Image.asset("assets/images/7611770.png"),
                              ),
                            ),
                            // 20.w.horizontalSpace,
                            // GestureDetector(
                            //   onTap: () {
                            //     // flow == 2
                            //     //     ? Get.to(() => const VendorBottomNavBar())
                            //     //     : flow == 1
                            //     //         ? Get.to(() => const UserBottomNavBar())
                            //     //         : Get.to(() => const BottomAppbar3());
                            //   },
                            //   child: Container(
                            //     height: 70.h,
                            //     width: 70.w,
                            //     padding: EdgeInsets.all(20.r),
                            //     decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(width: .3, color: mgrey)),
                            //     child: Image.asset("assets/images/Icon awesome-facebook-f.png"),
                            //   ),
                            // )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
