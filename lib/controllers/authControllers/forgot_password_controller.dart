import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/auth/otpscreen.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/utils/enums.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/storage.dart';

class ForgotPasswordController extends GetxController {
  final authRepo = AuthRepository();
  final RxBool isLoading = false.obs;

  TextEditingController email = TextEditingController();
  final formKey = GlobalKey<FormState>();

  forgotPassword({required BuildContext context}) async {
    if (formKey.currentState!.validate()) {
      isLoading.value = true;
      final body = {
        "email": email.text,
      };
      GlobalVaribles.email = email.text;
      final res = await authRepo.forgotPassword(context: context, body: body);
      if (res != null) {
        if (res["status"]) {
          await setDataToStorage(StorageKeys.token, res['data']['token']);
          Get.to(() => OtpScreen(from: IsFrom.ForgetPaswword));
          isLoading.value = false;
        } else {
          isLoading.value = false;
        }
      } else {
        isLoading.value = false;
      }
    }
  }
}
