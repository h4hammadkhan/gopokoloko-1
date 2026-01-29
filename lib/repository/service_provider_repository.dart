// ignore_for_file: empty_catches

import 'package:flutter/material.dart';
import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/utils.dart';

class ServiceRepository {
  final _network = NetworkApiService();

  Future<dynamic> createServiceApi(
      {var body, required BuildContext context, dynamic multiplefile}) async {
    try {
      final res = await _network.postMultiParts(
        url: AppUrl.createService,
        context: context,
        body: body,
        multipleFile: multiplefile,
        fileKey: 'media',
        showSnackbar: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> editServiceApi(
      {var body, required BuildContext context, dynamic multiplefile}) async {
    try {
      final res = await _network.serviceMultiParts(
        url: AppUrl.editService,
        context: context,
        body: body,
        multipleFile: multiplefile,
        fileKey: 'media',
        showSnackbar: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getServiceOwnApi({required BuildContext context}) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getServiceOwnUrl,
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

  Future<dynamic> getAllServiceOwnApi({required BuildContext context}) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getAllServiceUrl,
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

  Future<dynamic> getServiceProfile({required BuildContext context}) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getServiceProfile,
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

  Future<dynamic> searchApiService(
      {required BuildContext context, required var body}) async {
    try {
      final res = await _network.postApi(
          url: AppUrl.searchForServices,
          context: context,
          showSnackbar: false,
          sendHeaders: true,
          body: body);
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }
}
