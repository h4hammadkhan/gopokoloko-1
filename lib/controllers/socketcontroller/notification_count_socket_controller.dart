import 'dart:developer';

import 'package:get/get.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class NotifiCationSocketCountController extends GetxController {
  String? token = "";
  @override
  void onInit() {
    initSocket();
    super.onInit();
  }

  getToken() async {
    token = await getDataFromStorage(StorageKeys.token);
  }

  late io.Socket socket;
  initSocket() async {
    socket = io.io(
      '${AppUrl.socketurl}?token=$token',
      <String, dynamic>{
        'transports': ['websocket'],
        "autoConnect": true,
        'force new connection': true,
      },
    );
    socket.onConnect((data) {
      log("Connection Established", name: "Notification Count");
      listenNotificationCount();
    });
    socket.onReconnect((data) {
      log("Reconnection $data", name: "Notification Count");
    });
    socket.onConnectError(
        (data) => log("Connection Error $data", name: "Notification Count"));
    socket.onDisconnect((data) {
      log("Connection Disconnected $data", name: "Notification Count");
    });
  }

  void listenNotificationCount() {
    final uc = Get.put(UserDetailController());

    socket.on('notification-count-${uc.userDetail.value.id}', (data) async {
      if (data.isNotEmpty) {
        log(data.toString(), name: "Notification Count");
        GlobalVaribles.count.value = data["count"];
      }
    });
  }
}
