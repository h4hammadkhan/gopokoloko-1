import 'dart:developer';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/chatcontroller/chat_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/models/chatmodels/chat_list_model.dart';
import 'package:gopokoloko/models/chatmodels/chat_messege_model.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketController extends GetxController {
  final userController = Get.put(UserDetailController());
  final cc = Get.put(ChatController());
  String? token = "";
  @override
  void onInit() {
    super.onInit();
    getToken();
    initSocket();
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
      log("Connection Established", name: "Chat");
      listenRecieverMessage();
      resetChat();
    });
    socket.onReconnect((data) {
      log("Reconnection $data");
    });
    socket
        .onConnectError((data) => log("Connection Error $data", name: "Chat"));
    socket.onDisconnect((data) {
      log("Connection Disconnected $data", name: "Chat");
    });
  }

  void listenRecieverMessage() {
    void handleIncomingMessage(data) {
      if (data.isNotEmpty) {
        bool exists = cc.getMesseges.chatListModel!.any(
          (message) =>
              message.createdAt == data['createdAt'] ||
              message.id == data["id"],
        );
        if (!exists) {
          cc.addNewMessege(data: ChatListModel.fromJson(data));
        }
      }
    }

    socket.on(
        'message-receiver-${GlobalVaribles.recieverid}', handleIncomingMessage);
    socket.on(
      'message-receiver-${userController.userDetail.value.id}-conversation-${GlobalVaribles.conversationid}',
      handleIncomingMessage,
    );
  }

  void activeUser() {
    Map data = {
      "user_id": userController.userDetail.value.id.toString(),
      "conversation_id": GlobalVaribles.conversationid
    };
    log(data.toString(), name: "Active emitData");
    socket.emit("user-active", data);
  }

  void newMessageRecievedFirstTime() {
  }

  void inactiveUser() {
    Map data = {
      "user_id": userController.userDetail.value.id.toString(),
      "conversation_id": GlobalVaribles.conversationid
    };
    log(data.toString(), name: "Inactive emitData");
    socket.emit("user-inactive", data);
  }

  // listenRecieverMessage() {
  //   socket.on('message-receiver-${GlobalVaribles.recieverid}', (data) => {
  //     if (data.isNotEmpty) {
  //       bool exist = cc.getMesseges.any(
  //         (message) => message.createdAt == data['createdAt'] || message.id == data["id"],
  //       );
  //       if (!exist) {
  //         cc.addNewMessege(data: ChatMessegeModel.fromJson(data));
  //       }
  //     }
  //   });
  //   final uc = Get.put(UserDetailController());
  //   socket.on('message-receiver-${uc.userDetail.value.id}-conversation-${GlobalVaribles.conversationid}', (data) async {
  //     if (data.isNotEmpty) {
  //       bool exists = cc.getMesseges.any(
  //         (message) => message.createdAt == data['createdAt'] || message.id == data["id"],
  //       );
  //       if (!exists) {
  //         cc.addNewMessege(data: ChatMessegeModel.fromJson(data));
  //       }
  //     }
  //   });
  // }

  resetChat() {
    final uc = Get.put(UserDetailController());
    socket.on('reset-chat-${uc.userDetail.value.id}', (data) async {
      if (data.isNotEmpty) {
        cc.shuffleInbox(
          data: List.from(
            data
                .map(
                  (item) => ChatInboxListModel.fromJson(item),
                )
                .toList(),
          ),
        );
      }
    });
  }
}
