import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/authControllers/create_profile_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/subscription_controller.dart';
import 'package:gopokoloko/models/user_detail_model.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/screens/auth/welcome_screen.dart';
import 'package:gopokoloko/utils/storage.dart';

class LogoutController extends GetxController {
  final authRepo = AuthRepository();
  final uc = Get.put(UserDetailController());

  final cp = Get.put(CreateProfileController());
  final subscriptionController = Get.put(SubscriptionController());

  logoutApi({required BuildContext context}) async {
    final res = await authRepo.logoutApi(context: context);
    if (res != null) {
      await clearAllDataFromStorage();
      subscriptionController.revenueCatlogout();
      cp.clear();

      uc.userDetail.value = UserDetailModel();
      Get.offAll(() => const WelcomeScreen());
    }
  }
}
