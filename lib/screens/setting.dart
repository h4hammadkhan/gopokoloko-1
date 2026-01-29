// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:gopokoloko/controllers/setting_controller/setting_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/screens/about_app.dart';
import 'package:gopokoloko/screens/help_support.dart';
import 'package:gopokoloko/screens/privacy_policy.dart';
import 'package:gopokoloko/screens/terms_conditionse.dart';
import 'package:gopokoloko/screens/vendor_flow/block_custom_dialog.dart';
import 'package:gopokoloko/utils/global_varibale.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
  final settingController = Get.put(SettingController());
  final userDetailController = Get.put(UserDetailController());

  List<Widget> settingOptions = [
    customCard(title: "Notifications", icon: Container(), onTap: () {}),
    customCard(
        title: "Help Support",
        icon: const Icon(Icons.chevron_right_outlined),
        onTap: () {
          Get.to(() => const HelpSupport());
        }),
    customCard(
        title: "About App",
        icon: const Icon(Icons.chevron_right_outlined),
        onTap: () {
          Get.to(() => const AboutApp());
        }),
    customCard(
        title: "Privacy Policy",
        icon: const Icon(Icons.chevron_right_outlined),
        onTap: () {
          Get.to(() => const PrivacyPolicy());
        }),
    customCard(
      icon: const Icon(Icons.chevron_right_outlined),
      onTap: () {
        Get.to(() => const TermsConditionse());
      },
      title: "Terms & Conditions",
    ),
    // if (flow == 2)
    //   customCard(
    //     icon: const Icon(Icons.chevron_right_outlined),
    //     onTap: () {
    //       Get.to(() => const PaymentHistory());
    //     },
    //     title: "Payment History",
    //   ),
    // if (flow == 2)
    //   customCard(
    //     icon: const Icon(Icons.chevron_right_outlined),
    //     onTap: () {
    //       Get.to(() => const BlockedUser());
    //     },
    //     title: "Blocked Users",
    //   ),
  ];

  @override
  void initState() {
    if (flow == 2) {
      settingOptions.add(
        Obx(() {
          return customCard(
              icon: settingController.checkAccountLoader.value
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: themeColor,
                      ))
                  : const Icon(Icons.chevron_right_outlined),
              onTap: () {
                // if (!(userDetailController.userDetail.value.isStripConnected ??
                //     false)) {
                settingController.connectStripeAccout();
                // }
              },
              title: (userDetailController.userDetail.value.isStripConnected ??
                      false)
                  ? "Stripe Account Connected"
                  : "Connect Stripe Account");
        }),
      );
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'Settings',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        // shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        leading: GestureDetector(
          onTap: () {
            Get.back();
          },
          child: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 24, top: 56),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                16.h.verticalSpace,
                ...List.generate(
                  settingOptions.length,
                  (index) => Column(
                    children: [
                      settingOptions[index],
                      16.h.verticalSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: GestureDetector(
        onTap: () {
          showDialog(
              barrierDismissible: false,
              context: context,
              builder: (BuildContext context) {
                return Obx(() {
                  return BlockCustomDialog(
                    title: "Are you sure you want to\ndelete your account?",
                    no: "No",
                    yes: "Yes",
                    isloading: settingController.deleteloading.value,
                    noOnTap: () {
                      Get.back();
                    },
                    yesonTap: () {
                      settingController.deleteAcountApi(context: context);
                    },
                  );
                });
              });
        },
        child: SizedBox(
          height: 100,
          width: 1.sw,
          child: Column(
            children: [
              Container(
                height: 50.h,
                width: 295.w,
                decoration: BoxDecoration(
                  color: const Color(0xffA30100),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: Center(
                  child: Text(
                    "Delete Account",
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget customCard(
      {required String title,
      required Widget icon,
      required VoidCallback onTap}) {
    return StatefulBuilder(
      builder: (context, setState) => GestureDetector(
        onTap: onTap,
        child: Container(
          height: 50.h,
          width: 382.w,
          decoration: BoxDecoration(
            color: const Color(0xffFFFFFF),
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                blurRadius: 50.r,
                color: const Color(0xff19246a40),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: FontWeight.w600),
                ),
                if (title == "Notifications")
                  GetBuilder<SettingController>(builder: (controller) {
                    return FittedBox(
                      child: Transform.scale(
                        scale: 0.75,
                        child: AnimatedToggleSwitch<bool>.dual(
                          current: GlobalVaribles.notificationONOFF.value,
                          first: false,
                          second: true,
                          spacing: 0.0,
                          onChanged: (i) async {
                            controller.toggleNotification();
                          },
                          loading: controller.notificationONOFFLoading,
                          style: ToggleStyle(
                              backgroundColor: GlobalVaribles
                                              .notificationONOFF.value ==
                                          true &&
                                      controller.notificationONOFFLoading ==
                                          false
                                  ? Colors.green
                                  : Colors.black,
                              borderColor:
                                  GlobalVaribles.notificationONOFF.value ==
                                              true &&
                                          controller.notificationONOFFLoading ==
                                              false
                                      ? Colors.green
                                      : Colors.black,
                              indicatorColor: Colors.white,
                              indicatorBoxShadow: [
                                const BoxShadow(
                                    blurStyle: BlurStyle.outer,
                                    color: Colors.grey,
                                    blurRadius: 5,
                                    spreadRadius: 1)
                              ],
                              indicatorBorderRadius:
                                  BorderRadius.circular(100.r),
                              indicatorBorder: Border.all(
                                color: Colors.white,
                              )),
                          onTap: (props) async {
                            controller.toggleNotification();
                          },
                          loadingIconBuilder: (context, global) {
                            return const CircularProgressIndicator(
                              color: themeColor,
                              strokeWidth: 5,
                            );
                          },
                        ),
                      ),
                    );
                  })
                else
                  icon,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SettingOption {
  final String name;
  final Widget icon;
  final VoidCallback onTap;

  SettingOption({
    required this.name,
    required this.icon,
    required this.onTap,
  });
}
