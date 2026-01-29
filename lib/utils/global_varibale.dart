import 'package:get/get.dart';

class GlobalVaribles {
  static String email = '';
  static String conversationid = "";
  static String recieverid = "";
  static String deviceToken = "";

  static RxBool notificationONOFF = false.obs;
  static bool isHandlingNotification = false;
  static RxInt count = 0.obs;
}
