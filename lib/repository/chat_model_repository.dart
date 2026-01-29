import 'package:flutter/material.dart';
import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/utils.dart';

class ChatRepository {
  final _network = NetworkApiService();

  Future<dynamic> getChatListApi({required BuildContext context}) async {
    final res = await _network.getApi(
      url: AppUrl.getChatList,
      context: context,
      showSnackbar: false,
      sendHeaders: true,
    );

    return res;
  }

  Future<dynamic> searchChatUser(
      {required BuildContext context, required String name}) async {
    try {
      final res = await _network.getApi(
        url: "${AppUrl.getChatList}?name=$name",
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getMessegeList({
    required BuildContext context,
    required dynamic body,
  }) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.getMessegeList,
        body: body,
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> sendMessege({
    required BuildContext context,
    required dynamic body,
  }) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.sendMessege,
        body: body,
        context: context,
        showLoader: false,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> blockUserFromVendor({
    required BuildContext context,
    required dynamic body,
  }) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.blockuser,
        body: body,
        context: context,
        showLoader: false,
        showSnackbar: true,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }
}
