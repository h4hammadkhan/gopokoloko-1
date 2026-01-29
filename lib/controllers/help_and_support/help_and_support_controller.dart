// ignore_for_file: invalid_use_of_protected_member

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/repository/help_and_support_repository.dart';
import 'package:gopokoloko/utils/utils.dart';

class SupportAboutAndPolicyController extends GetxController {
  final supportRepo = HelpAndSupportRepository();
  final userDetailController = Get.put(UserDetailController());
  RxBool loading = false.obs;

  final TextEditingController nameEditingController = TextEditingController();
  final TextEditingController emailEditingController = TextEditingController();
  final TextEditingController messageEditingController =
      TextEditingController();

  RxList appContent = [].obs;

  createTicket() async {
    try {
      loading.value = true;
      Map<String, String> body = {
        "name": nameEditingController.text.toString(),
        "email": emailEditingController.text.toString(),
        "message": messageEditingController.text.toString(),
        "role": userDetailController.userDetail.value.role.toString(),
      };
      supportRepo.createTicket(body).then((res) {
        if (res["status"]) {
          loading.value = false;
          Get.close(1);
          Get.defaultDialog(
            backgroundColor: Colors.white,
            title: "",
            titlePadding: EdgeInsets.zero,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset("assets/icons/success_checkbox.svg"),
                10.verticalSpace,
                Text(
                  "Success",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffA30100)),
                ),
                SizedBox(height: 8.h),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    textAlign: TextAlign.center,
                    "Your message has\nbeen submitted",
                    style: TextStyle(
                        color: Color(0xff03071D),
                        fontSize: 16,
                        fontWeight: FontWeight.w400),
                  ),
                ),
                SizedBox(height: 20.h),
              ],
            ),
          );
        } else {
          loading.value = false;

          Utils.snackBar("Block", res["message"][0]);
        }
      }).onError((error, stackTrace) {
        loading.value = false;

        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      loading.value = false;
      debugPrint(error.toString());
    }
  }

  getAboutAppContent() async {
    try {
      loading.value = true;
      supportRepo.getAbourAppContent().then((res) {
        if (res["status"]) {
          var aboutUsList = jsonDecode(
              res["data"]["about_us"]); // Convert JSON string to list
          appContent.addAll(List<String>.from(aboutUsList));

          loading.value = false;
        } else {
          loading.value = false;

          Utils.snackBar("Error", res["message"][0]);
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      loading.value = false;
      debugPrint(error.toString());
    }
  }

  getTermsAndServicesContent() async {
    try {
      loading.value = true;
      supportRepo.getTermsAndConditionsContent().then((res) {
        if (res["status"]) {
          loading.value = false;
          var aboutUsList = jsonDecode(res["data"]["terms_and_services"]);
          appContent.addAll(aboutUsList);
        } else {
          loading.value = false;

          Utils.snackBar("Error", res["message"][0]);
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      loading.value = false;
      debugPrint(error.toString());
    }
  }

  getPrivacyPolicyContent() async {
    try {
      loading.value = true;
      supportRepo.getPrivacyAndPolicyContent().then((res) {
        if (res["status"]) {
          loading.value = false;
          var aboutUsList = jsonDecode(res["data"]["privacy_policy"]);
          appContent.addAll(aboutUsList);
        } else {
          loading.value = false;

          Utils.snackBar("Error", res["message"][0]);
        }
      }).onError((error, stackTrace) {
        loading.value = false;
        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      loading.value = false;
      debugPrint(error.toString());
    }
  }
}
