
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/user_detail_model.dart';
import 'package:gopokoloko/screens/auth/login_screen.dart';
import 'package:gopokoloko/repository/user_repository.dart';
import 'package:gopokoloko/screens/vendor_flow/block_custom_dialog.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingController extends GetxController {
  final userDetailsController = Get.put(UserDetailController());
  final user = UserRepository();
  RxBool deleteloading = false.obs;
  RxBool checkAccountLoader = false.obs;
  bool notificationONOFFLoading = false;

  Future<void> connectAccount(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  void notificationLoadingState(bool state) {
    notificationONOFFLoading = state;
    update();
  }

  deleteAcountApi({required BuildContext context}) async {
    deleteloading.value = true;
    final body = {
      "user_id": userDetailsController.userDetail.value.id,
    };
    user.deleteAccount(body: body, context: context).then((res) {
      if (res["status"]) {
        deleteloading.value = false;
        clearAllDataFromStorage();
        Get.offAll(const LoginScreen());
      } else {
        if (context.mounted) {
          Get.close(1);
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return InfoCustomDialog(
                  title: res["message"][0].toString(),
                  onTap: () {
                    Get.close(1);
                  },
                );
              });
        }
        deleteloading.value = false;
      }
    }).onError((error, stackTrace) {
      deleteloading.value = false;
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  void toggleNotification() {
    notificationLoadingState(true);
    // GlobalVaribles.notificationONOFF.value =
    //     !GlobalVaribles.notificationONOFF.value;

    user.notificationToggle().then((value) {
      if (value["status"] == true) {
        GlobalVaribles.notificationONOFF.value =
            (value["data"]["notification_receivable"] == 1 ? true : false);
        notificationLoadingState(false);
        update();
      } else {
        Utils.snackBar('Error', value["message"][0].toString());
      }
    }).onError((error, stackTrace) {
      notificationLoadingState(false);
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  connectStripeAccout() async {
    checkAccountLoader.value = true;
    final res = await user.connectStripeAccout();
    if (res["data"]['status']) {
      checkAccountLoader.value = false;
      UserDetailModel user = userDetailsController.userDetail.value;
      user.isStripConnected = true;
      userDetailsController.userDetail.value = user;
      Get.snackbar(
        'Success',
        res['data']["message"],
        colorText: Colors.black,
        backgroundColor: Colors.white,
      );
    } else {
      Get.snackbar(
        'Success',
        res['data']["message"],
        colorText: Colors.black,
        backgroundColor: Colors.white,
      );
      checkAccountLoader.value = false;
      connectAccount(res['data']["onboarding_url"]);
    }
  }
}
