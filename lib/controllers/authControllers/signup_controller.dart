// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/auth/otpscreen.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/screens/auth/terms_of_services.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/enums.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/storage.dart';

class SignUpController extends GetxController {
  final authRepo = AuthRepository();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final emailFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  RxBool loading = false.obs;
  RxBool privacyPolicyCheck = false.obs;

  signup({required BuildContext context}) async {
    if (formKey.currentState!.validate()) {
      final body = {
        'email': emailController.text,
        'password': passwordController.text,
        'confirm_password': confirmPasswordController.text,
        'device_token': 'abc',
        'role': getRole(flow),
      };
      GlobalVaribles.email = emailController.text;
      final res = await authRepo.signupApi(
        context: context,
        body: body,
      );
      if (res['data'] != null) {
        await setDataToStorage(StorageKeys.token, res['data']['token']);
        Get.to(() => OtpScreen(from: IsFrom.Signup));
      }
      if (res['error'] ==
          "${GlobalVaribles.email} already exists. Choose another.") {
        Get.close(1);
      }
    }
  }

  checkkUserValidateApi({required BuildContext context}) async {
    try {
      if (formKey.currentState!.validate()) {
        loading.value = true;
        final body = {
          'email': emailController.text,
        };
        final res = await authRepo.checkUser(
          body,
        );
        if (res['data']['status'] == false) {
          loading.value = false;
          Get.to(() => const TermsOfService());
          Get.snackbar(
            "Terms Of service",
            "Please accept terms of service",
            colorText: Colors.black,
            backgroundColor: Colors.white,
          );
        } else {
          Get.snackbar(
            'Error',
            res["message"],
            colorText: Colors.black,
            backgroundColor: Colors.white,
          );
          loading.value = false;
        }
      } else {}
    } catch (error) {
      loading.value = false;
      debugPrint(error.toString());
    }
  }
}
