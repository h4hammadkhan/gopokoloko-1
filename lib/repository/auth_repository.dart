// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/utils.dart';

class AuthRepository {
  final _network = NetworkApiService();

  Future<dynamic> signupApi({var body, required BuildContext context}) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.register,
        context: context,
        sendHeaders: false,
        showSnackbar: true,
        showLoader: true,
        body: body,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> checkUser(var body) async {
    final res = await _network.postSimpleApi(
      url: AppUrl.checkuser,
      sendHeaders: false,
      body: body,
    );

    return res;
  }

  Future<dynamic> loginApi({var body, required BuildContext context}) async {
    try {
      final res = await _network.urlencodedApi(
        url: AppUrl.login,
        context: context,
        sendHeaders: false,
        showSnackbar: true,
        showLoader: false,
        body: body,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> verifyOtpApi(
      {var body, required BuildContext context}) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.otp,
        context: context,
        sendHeaders: true,
        showSnackbar: true,
        showLoader: true,
        body: body,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> createProfileApi(
      {var body, required BuildContext context, dynamic file}) async {
    try {
      final res = await _network.postMultiParts(
        url: AppUrl.cp,
        context: context,
        body: body,
        file: file,
        fileKey: 'image',
        showSnackbar: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> editProfileApi(
      {var body, required BuildContext context, dynamic file}) async {
    try {
      final res = await _network.postMultiParts(
        url: AppUrl.editProfile,
        context: context,
        body: body,
        file: file,
        fileKey: 'image',
        showSnackbar: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> forgotPassword(
      {var body, required BuildContext context}) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.forgotPassword,
        context: context,
        sendHeaders: false,
        showSnackbar: true,
        showLoader: false,
        body: body,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> changePassword(
      {var body, required BuildContext context}) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.changePassword,
        context: context,
        sendHeaders: true,
        showSnackbar: true,
        showLoader: true,
        body: body,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> autoLoginApi() async {
    final res = await _network.postSimpleApi(
      url: AppUrl.autLogin,
      sendHeaders: true,
    );

    return res;
  }

  Future<dynamic> socialLogin(body) async {
    final res = await _network.postSimpleApi(
      url: AppUrl.socialLogin,
      body: body,
      sendHeaders: false,
    );
    return res;
  }

  Future<dynamic> logoutApi({required BuildContext context}) async {
    try {
      final res = await _network.postApi(
        url: AppUrl.logoutUrl,
        context: context,
        sendHeaders: true,
        showSnackbar: true,
        showLoader: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }
}
