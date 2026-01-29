// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/socketcontroller/notification_count_socket_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/subscription_controller.dart';
import 'package:gopokoloko/models/user_detail_model.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/screens/User%20Flow/single_event.dart';
import 'package:gopokoloko/screens/User%20Flow/single_user_ticket_screen.dart';
import 'package:gopokoloko/screens/auth/welcome_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/chatting_screen.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:gopokoloko/utils/utils.dart';

class AutoLogin extends GetxController {
  final uc = Get.put(UserDetailController());
  final authRepo = AuthRepository();
  changeScreen() async {
    final isLogin = await getDataFromStorage(StorageKeys.isLogin);

    if (isLogin != null) {
      await autoLogin();
    } else {
      Get.offAll(() => const WelcomeScreen());
    }
  }

  autoLogin() async {
    authRepo.autoLoginApi().then((res) async {
      if (res['status']) {
        await setDataToStorage(StorageKeys.token, res['data']['token']);
        uc.saveUserDetailData(
            userNewDetail:
                UserDetailModel.fromJson(res['data']['user_details']));
        autoLoginCompleter.complete(true); // Resolve with Success

        GlobalVaribles.notificationONOFF.value =
            (res["data"]['user_details']["notification_receivable"] == 1
                ? true
                : false);
        if (!GlobalVaribles.isHandlingNotification) {
          roleRoute(res['data']['user_details']['role']);
        }
        Get.put(SubscriptionController());
      } else {
        if (res['error'] == "User does not exist") {
          await clearAllDataFromStorage();
          Get.offAll(() => const WelcomeScreen());
        } else {
          Utils.snackBar("Error", res['error']);
        }

        autoLoginCompleter.complete(false); // Resolve with Error
      }
      //  to init socket
      Get.put(NotifiCationSocketCountController());
    }).onError((error, stackTrace) {
      Utils.snackBar("Error", "Session Expired, please login");
      Get.offAll(() => const WelcomeScreen());
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  handleNotificationFunction(RemoteMessage message) {
    // Get.defaultDialog(
    //     content: SizedBox(
    //   height: 300,
    //   child: SingleChildScrollView(
    //     child: Text(message.data.toString()),
    //   ),
    // ));
    autoLoginCompleter.future.then((isAutoLoginSuccessful) {
      if (isAutoLoginSuccessful) {
        if (message.data["type"] == "Event") {
          GlobalVaribles.isHandlingNotification = true;
          log(message.data.toString(), name: "Event");

          Get.to(() =>
              SingleEventScreen(eventId: message.data["source_id"].toString()));
        } else if (message.data["type"] == "Ticket-Booking") {
          GlobalVaribles.isHandlingNotification = true;
          log(message.data.toString(), name: "Ticket-Booking");
          Get.to(() => SingleUserTicketScreen(
                ticketId: message.data["source_id"].toString(),
              ));
        }
        if (message.data["type"] == "Message") {
          GlobalVaribles.isHandlingNotification = true;
          log(message.data.toString(), name: "Message");
          GlobalVaribles.recieverid = message.data["sender_id"].toString();
          GlobalVaribles.conversationid = message.data["related_id"].toString();
          Get.to(() => ChattingScreen(
                recieverid: message.data["sender_id"].toString(),
                formNotification: true,
              ));
        }
        // GlobalVaribles.isHandlingNotification = false;
      } else {
        // Get.defaultDialog(
        //     content: SizedBox(
        //   height: 300,
        //   child: SingleChildScrollView(
        //     child: Text(message.data.toString()),
        //   ),
        // ));
        // do nothing
      }
    }).onError(
      (error, stackTrace) {
        // Get.defaultDialog(
        //     content: SizedBox(
        //   height: 300,
        //   child: SingleChildScrollView(
        //     child: Column(
        //       children: [
        //         Text(message.data.toString()),
        //         20.verticalSpace,
        //         Text(error.toString()),
        //         20.verticalSpace,
        //         Text(stackTrace.toString()),
        //       ],
        //     ),
        //   ),
        // ));
      },
    );
  }
}
