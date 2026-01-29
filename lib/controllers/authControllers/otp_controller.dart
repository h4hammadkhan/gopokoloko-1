import 'package:circular_countdown_timer/circular_countdown_timer.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/auth/createprofile.dart';
import 'package:gopokoloko/auth/resetpassword.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/utils/enums.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:otp_text_field/otp_field.dart';

class OtpController extends GetxController {
  Rx<OtpFieldController> otpController = OtpFieldController().obs;
  Rx<TextEditingController> otpControllerfield = TextEditingController().obs;

  final authRepo = AuthRepository();
  final countDownController = CountDownController();
  final formKey = GlobalKey<FormState>();
  RxBool isCountOver = true.obs;

  otpApi({
    required BuildContext context,
    required IsFrom isFrom,
  }) async {
    final body = {
      "otp": otpControllerfield.value.text,
    };
    final res = await authRepo.verifyOtpApi(context: context, body: body);
    if (res["data"] != null) {
      isFrom == IsFrom.Signup
          ? Get.offAll(() => const CreatePeofile(
                isEdit: false,
              ))
          : Get.offAll(() => const ResetPaswword());
      if (kDebugMode) {
        print(res);
      }
    }
    return res;
  }

  resendOtp({required BuildContext context}) async {
    if (formKey.currentState!.validate()) {
      final body = {
        "email": GlobalVaribles.email,
      };
      final res = await authRepo.forgotPassword(context: context, body: body);

      if (res != null) {
        await setDataToStorage(StorageKeys.token, res['data']['token']);
      }
    }
  }
}
