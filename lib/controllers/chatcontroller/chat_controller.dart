// ignore_for_file: non_constant_identifier_names, iterable_contains_unrelated_type, use_build_context_synchronously

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/socketcontroller/socket_controller.dart';
import 'package:gopokoloko/models/chatmodels/chat_list_model.dart';
import 'package:gopokoloko/models/chatmodels/chat_messege_model.dart';
import 'package:gopokoloko/repository/chat_model_repository.dart';
import 'package:gopokoloko/utils/global_varibale.dart';
import 'package:gopokoloko/utils/utils.dart';

class ChatController extends GetxController {
  final chatrepo = ChatRepository();

  RxList<ChatInboxListModel> getchats = <ChatInboxListModel>[].obs;
  ChatMessage getMesseges = ChatMessage(Receiver(), []);
  TextEditingController chatcontroller = TextEditingController();
  TextEditingController searchUserEditingController = TextEditingController();
  RxBool getchatloading = false.obs;
  bool emojiShowing = true;
  bool getMessegeloading = true;
  bool sendMessegeloading = false;
  RxBool blockloading = false.obs;
  RxBool searchUser = false.obs;

  changeEmojiValue(val) {
    emojiShowing = val;
    update();
  }

  saveChatListData({required List<ChatInboxListModel> data}) {
    getchats.clear();
    getchats.value = data;
  }

  saveChatMessgeData({required ChatMessage data}) {
    getMesseges = ChatMessage(Receiver(), []);
    getMesseges = data;
    updateMessegeloading(false);
  }

  addNewMessege({required ChatListModel data}) {
    getMesseges.chatListModel!.insert(0, data);
    update();
  }

  shuffleInbox({required List<ChatInboxListModel> data}) {
    getchats.value = data;
  }

  getChatListApi({required BuildContext context}) async {
    getchatloading.value = true;

    final res = await chatrepo.getChatListApi(context: context);
    if (res != null && res['data'] != null) {
      getchatloading.value = false;
      saveChatListData(
        data: List.from(
          // res['data']['results']
          res['data']
              .map(
                (item) => ChatInboxListModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      getchatloading.value = false;
    }
  }

  searchChatUser({required BuildContext context}) async {
    getchatloading.value = true;
    searchUser.value = true;
    final res = await chatrepo.searchChatUser(
        context: context, name: searchUserEditingController.text);
    if (res != null && res['data'] != null) {
      getchatloading.value = false;
      saveChatListData(
        data: List.from(
          // res['data']['results']
          res['data']
              .map(
                (item) => ChatInboxListModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      getchatloading.value = false;
    }
  }

  void updateMessegeloading(bool value) {
    getMessegeloading = value;
    update();
  }

  getMessegesListApi({
    required BuildContext context,
    required String recieverId,
  }) async {
    final body = {'user_id': recieverId};
    updateMessegeloading(true);
    final res = await chatrepo.getMessegeList(
      context: context,
      body: body,
    );
    if (res["status"]) {
      saveChatMessgeData(data: ChatMessage.fromJson(res["data"]));
    } else {
      updateMessegeloading(false);
      Utils.snackBar("Error", res["message"][0]);
    }
  }

  SendMessegeApi(
      {required String recieverid,
      required BuildContext context,
      required SocketController socket}) async {
    sendMessegeloading = true;
    update();
    final body = {
      "receiver_id": recieverid,
      "message": chatcontroller.text,
      "file_type": "message",
    };
    final res = await chatrepo.sendMessege(body: body, context: context);
    if (res["status"]) {
      sendMessegeloading = false;
      chatcontroller.clear();
      if (GlobalVaribles.conversationid.isEmpty) {
        GlobalVaribles.conversationid =
            res["data"]["conversation_id"].toString();
        socket.socket.dispose();
        socket.initSocket();

        bool exists = getMesseges.chatListModel!.any(
          (message) =>
              message.createdAt == res["data"]['createdAt'] ||
              message.id == res["data"]["id"],
        );
        if (!exists) {
          addNewMessege(data: ChatListModel.fromJson(res["data"]));
        }
      }
    } else {
      sendMessegeloading = false;
      chatcontroller.clear();
    }
    update();
  }

  blockFromVendorApi(
      {required String userid, required BuildContext context}) async {
    blockloading.value = true;
    final body = {
      "user_id": userid,
    };
    final res =
        await chatrepo.blockUserFromVendor(body: body, context: context);
    if (res != null && res['data'] != null) {
      blockloading.value = false;
      Get.close(2);
      await getChatListApi(context: context);
    } else {
      blockloading.value = false;
    }
  }
}
