import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/screens/auth/login_screen.dart';

class ChangePassword extends GetxController {
  final authRepo = AuthRepository();

  TextEditingController password = TextEditingController();
  TextEditingController retypePassword = TextEditingController();

  final formKey = GlobalKey<FormState>();

  changePassword({required BuildContext context}) async {
    if (formKey.currentState!.validate()) {
      final body = {
        "password": password.text,
        "confirm_password": retypePassword.text,
      };
      final res = await authRepo.changePassword(context: context, body: body);
      if (res != null) {
        if (res['data'] != null) {
          Get.off(() => const LoginScreen());
        }
      }
    }
  }
}
