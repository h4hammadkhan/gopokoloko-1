import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/auth/createprofile.dart';
import 'package:gopokoloko/auth/otpscreen.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/subscription_controller.dart';
import 'package:gopokoloko/models/user_detail_model.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/services/notification/notification-service.dart';
import 'package:gopokoloko/services/social_auth_service/social_auth_service.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/enums.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:gopokoloko/utils/utils.dart';

class LoginController extends GetxController {
  FireBaseNotificationServices notificationServices =
      FireBaseNotificationServices();
  final uc = Get.put(UserDetailController());
  final authRepo = AuthRepository();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final RxBool isLoading = false.obs;
  RxBool privacyPolicyCheck = false.obs;

  login({required BuildContext context}) async {
    notificationServices.getDeviceToken();

    isLoading.value = true;
    final body = {
      'email': emailController.text,
      'password': passwordController.text,
      'device_token': GlobalVaribles.deviceToken,
    };
    GlobalVaribles.email = emailController.text;
    final res = await authRepo.loginApi(
      context: context,
      body: body,
    );
    if (res != null) {
      if (res['data'] != null) {
        await setDataToStorage(
            StorageKeys.token, res['data']['token'].toString());
      }
      if (res['error'] == 'User is not verified' ||
          res['error'] == "Account not verified") {
        await setDataToStorage(StorageKeys.token, res['message'][1]["token"]);
        Get.to(
          () => OtpScreen(from: IsFrom.Signup),
        );
      } else if (res['error'] == 'Please first create your profile') {
        await setDataToStorage(StorageKeys.token, res['message'][1]["token"]);
        Get.to(() => const CreatePeofile(
              isEdit: false,
            ));
      } else if (res['data'] != null) {
        await setDataToStorage(StorageKeys.isLogin, 'true');
        uc.saveUserDetailData(
            userNewDetail:
                UserDetailModel.fromJson(res['data']['user_details']));
        roleRoute(res['data']['user_details']['role']);
        GlobalVaribles.notificationONOFF.value =
            (res["data"]['user_details']["notification_receivable"] == 1
                ? true
                : false);
        Get.put(SubscriptionController());
        if (!autoLoginCompleter.isCompleted) {
          autoLoginCompleter.complete(true); // for notification handller
        }
      }
      isLoading.value = false;
    } else {
      isLoading.value = false;
    }
  }

  googleLogin(context) {
    try {
      Utils.spinKitFadingCircle(context: context);
      SocialAuthService().signInWithGoogle().then((user) {
        if (user != null) {
          log(user.toString());
          Map<String, String> reqBody = {
            'token': accessToken,
            'device_token': GlobalVaribles.deviceToken,
            'role': getRole(flow),
            'provider': signInMethod,
          };
          authRepo.socialLogin(reqBody).then((res) async {
            if (res["status"]) {
              await setDataToStorage(StorageKeys.token, res['data']['token']);
              if (res["data"]['user_details']['is_completed'] == 1) {
                await setDataToStorage(StorageKeys.isLogin, 'true');
                uc.saveUserDetailData(
                    userNewDetail:
                        UserDetailModel.fromJson(res['data']['user_details']));
                GlobalVaribles.notificationONOFF.value =
                    (res["data"]['user_details']["notification_receivable"] == 1
                        ? true
                        : false);
                Get.close(1); //for loader
                roleRoute(res['data']['user_details']['role']);
              } else {
                uc.saveUserDetailData(
                    userNewDetail:
                        UserDetailModel.fromJson(res['data']['user_details']));
                GlobalVaribles.notificationONOFF.value =
                    (res["data"]['user_details']["notification_receivable"] == 1
                        ? true
                        : false);
                uc.saveEditForEditPage();
                Get.close(1); //for loader
                Get.to(() => const CreatePeofile(
                      isEdit: false,
                      fromSocial: true,
                    ));
              }
            } else {
              Get.close(1); //for loader
              Utils.snackBar("Error", res["message"][0]);
            }
          }).onError((error, stackTrace) {
            Get.close(1); //for loader
            debugPrint(error.toString());
            debugPrint(stackTrace.toString());
          });
        } else {
          Get.close(1); //for loader
        }
      }).onError((error, stackTrace) {
        Get.close(1); //for loader
        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      Get.close(1); //for loader
      debugPrint(error.toString());
      throw error.toString();
    }
  }

  appleLogin(context) {
    try {
      Utils.spinKitFadingCircle(context: context);
      SocialAuthService().signInWithApple().then((user) {
        if (user != null) {
          log(user.toString());
          Map<String, String> reqBody = {
            'token': accessToken,
            'device_token': GlobalVaribles.deviceToken,
            'role': getRole(flow),
            'provider': signInMethod,
          };
          authRepo.socialLogin(reqBody).then((res) async {
            if (res["status"]) {
              await setDataToStorage(StorageKeys.token, res['data']['token']);
              if (res["data"]['user_details']['is_completed'] == 1) {
                await setDataToStorage(StorageKeys.isLogin, 'true');
                uc.saveUserDetailData(
                    userNewDetail:
                        UserDetailModel.fromJson(res['data']['user_details']));
                GlobalVaribles.notificationONOFF.value =
                    (res["data"]['user_details']["notification_receivable"] == 1
                        ? true
                        : false);
                Get.close(1); //for loader
                roleRoute(res['data']['user_details']['role']);
              } else {
                uc.saveUserDetailData(
                    userNewDetail:
                        UserDetailModel.fromJson(res['data']['user_details']));
                GlobalVaribles.notificationONOFF.value =
                    (res["data"]['user_details']["notification_receivable"] == 1
                        ? true
                        : false);
                uc.saveEditForEditPage(fromAppleLogin: true);
                Get.close(1); //for loader
                Get.to(() => const CreatePeofile(
                      isEdit: false,
                      fromSocial: true,
                    ));
              }
            } else {
              Get.close(1); //for loader
              Utils.snackBar("Error", res["message"][0]);
            }
          }).onError((error, stackTrace) {
            Get.close(1); //for loader
            debugPrint(error.toString());
            debugPrint(stackTrace.toString());
          });
        }
      }).onError((error, stackTrace) {
        Get.close(1); //for loader
        debugPrint(error.toString());
        debugPrint(stackTrace.toString());
      });
    } catch (error) {
      Get.close(1); //for loader
      debugPrint(error.toString());
      throw error.toString();
    }
  }
}
