// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:gopokoloko/app_exception.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:http/http.dart' as http;

class NetworkApiService {
  Future<dynamic> postApi({
    required String url,
    required BuildContext context,
    dynamic body,
    bool sendHeaders = true,
    bool showLoader = false,
    bool showSnackbar = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      if (showLoader) {
        Utils.spinKitFadingCircle(context: context);
      }
      final headers = {
        'Content-Type': 'application/json',
        if (sendHeaders) 'Authorization': 'Bearer ${token!}',
      };
      final response = body != null
          ? await http
              .post(
                Uri.parse(url),
                headers: headers,
                body: jsonEncode(body),
              )
              .timeout(
                const Duration(
                  seconds: 30,
                ),
              )
          : await http
              .post(
                Uri.parse(url),
                headers: headers,
              )
              .timeout(
                const Duration(
                  seconds: 30,
                ),
              );
      if (showLoader) {
        Get.back();
      }
      responseJson =
          showSnackbar ? returnResponse(response) : jsonDecode(response.body);
    } catch (e) {
      if (showLoader) {
        Get.back();
      }
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }

    return responseJson;
  }

  Future<dynamic> postSimpleApi({
    required String url,
    dynamic body,
    bool sendHeaders = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      final headers = {
        'Content-Type': 'application/json',
        if (sendHeaders) 'Authorization': 'Bearer ${token!}',
      };
      final response = body != null
          ? await http
              .post(
                Uri.parse(url),
                headers: headers,
                body: jsonEncode(body),
              )
              .timeout(
                const Duration(
                  seconds: 30,
                ),
              )
          : await http
              .post(
                Uri.parse(url),
                headers: headers,
              )
              .timeout(
                const Duration(
                  seconds: 30,
                ),
              );

      responseJson = returnSimpleResponse(response);
    } on SocketException {
      throw InternetException("");
    } on ServerException {
      throw ServerException("");
    } on TimeoutException {
      throw RequestTimeOut("");
    }
    return responseJson;
  }

  Future<dynamic> urlencodedApi({
    required String url,
    required BuildContext context,
    dynamic body,
    bool sendHeaders = true,
    bool showLoader = false,
    bool showSnackbar = true,
  }) async {
    dynamic responseJson;
    try {
      final token = await getDataFromStorage(StorageKeys.token);
      if (showLoader) {
        Utils.spinKitFadingCircle(context: context);
      }
      final headers = {
        'Content-Type': 'application/x-www-form-urlencoded',
        if (sendHeaders) 'Authorization': 'Bearer ${token!}',
      };

      final request = http.Request('POST', Uri.parse(url));
      request.bodyFields = body;
      request.headers.addAll(headers);

      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      if (showLoader) {
        Get.back();
      }
      responseJson =
          showSnackbar ? returnResponse(responsed) : jsonDecode(responsed.body);
    } catch (e) {
      if (showLoader) {
        Get.back();
      }
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }
    return responseJson;
  }

  Future<dynamic> postMultiParts({
    required String url,
    required BuildContext context,
    required dynamic body,
    required String fileKey,
    dynamic file,
    dynamic multipleFile,
    bool showSnackbar = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      Utils.spinKitFadingCircle(context: context);
      final headers = {
        'Authorization': 'Bearer ${token!}',
      };
      final request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields.addAll(body);
      if (file != null && file.value.path.isNotEmpty) {
        var multipartFile = await http.MultipartFile.fromPath(
          fileKey,
          file.value.path,
        );
        request.files.add(multipartFile);
      }

      if (multipleFile != null) {
        for (var multi in multipleFile) {
          var multipartFile = await http.MultipartFile.fromPath(
            fileKey,
            multi["path"],
          );
          request.files.add(multipartFile);
        }
      }
      log(url.toString(), name: "URL");
      request.headers.addAll(headers);
      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      Get.back();
      responseJson =
          showSnackbar ? returnResponse(responsed) : jsonDecode(responsed.body);
    } catch (e) {
      log("", error: e, name: "Error");
      Get.back();
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }
    return responseJson;
  }

  Future<dynamic> eventApi({
    required String url,
    required BuildContext context,
    required String fileKey,
    dynamic body,
    dynamic file,
    dynamic multipleFile,
    bool showSnackbar = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      Utils.spinKitFadingCircle(context: context);
      final headers = {
        'Authorization': 'Bearer ${token!}',
      };
      final request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields.addAll(body);
      if (file != null && file.value.path.isNotEmpty) {
        var multipartFile = await http.MultipartFile.fromPath(
          fileKey,
          file.value.path,
        );
        request.files.add(multipartFile);
      }

      if (multipleFile != null) {
        for (var multi in multipleFile) {
          var multipartFile = await http.MultipartFile.fromPath(
            fileKey,
            multi.path,
          );
          request.files.add(multipartFile);
        }
      }

      request.headers.addAll(headers);
      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      Get.close(1);
      responseJson =
          showSnackbar ? returnResponse(responsed) : jsonDecode(responsed.body);
    } catch (e) {
      log("", error: e, name: "Error");
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }
    return responseJson;
  }

  Future<dynamic> createMemory({
    required String url,
    required BuildContext context,
    required String fileKey,
    dynamic body,
    dynamic file,
    dynamic multipleFile,
    bool showSnackbar = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      // Utils.spinKitFadingCircle(context: context);
      final headers = {
        'Authorization': 'Bearer ${token!}',
      };
      final request = http.MultipartRequest('POST', Uri.parse(url));
      // request.fields.addAll(body);
      if (file != null && file.path.isNotEmpty) {
        var multipartFile = await http.MultipartFile.fromPath(
          fileKey,
          file.path,
        );
        request.files.add(multipartFile);
      }

      if (multipleFile != null) {
        for (var multi in multipleFile) {
          var multipartFile = await http.MultipartFile.fromPath(
            fileKey,
            multi.path,
          );
          request.files.add(multipartFile);
        }
      }

      request.headers.addAll(headers);
      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      Get.back();
      responseJson =
          showSnackbar ? returnResponse(responsed) : jsonDecode(responsed.body);
    } catch (e) {
      log("", error: e, name: "Error");
      Get.back();
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }
    return responseJson;
  }

  Future<dynamic> serviceMultiParts({
    required String url,
    required BuildContext context,
    required dynamic body,
    required String fileKey,
    dynamic file,
    dynamic multipleFile,
    bool showSnackbar = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      Utils.spinKitFadingCircle(context: context);
      final headers = {
        'Authorization': 'Bearer ${token!}',
      };
      final request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields.addAll(body);
      if (file != null && file.value.path.isNotEmpty) {
        var multipartFile = await http.MultipartFile.fromPath(
          fileKey,
          file.value.path,
        );
        request.files.add(multipartFile);
      }

      if (multipleFile != null) {
        for (var multi in multipleFile) {
          if (multi['id'] == '') {
            var multipartFile = await http.MultipartFile.fromPath(
              fileKey,
              multi['path'],
            );
            request.files.add(multipartFile);
          }
        }
      }

      request.headers.addAll(headers);
      var response = await request.send();
      var responsed = await http.Response.fromStream(response);
      Get.back();
      responseJson =
          showSnackbar ? returnResponse(responsed) : jsonDecode(responsed.body);
    } catch (e) {
      log("", error: e, name: "Error");
      Get.back();
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }
    return responseJson;
  }

  Future<dynamic> getApi({
    required String url,
    required BuildContext context,
    bool showLoader = false,
    bool showSnackbar = false,
    bool sendHeaders = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      if (showLoader) {
        Utils.spinKitFadingCircle(context: context);
      }
      final headers = {
        'Content-Type': 'application/json',
        if (sendHeaders) 'Authorization': 'Bearer ${token!}',
      };
      final response = await http.get(
        Uri.parse(url),
        headers: headers,
      );
      if (showLoader) {
        Get.back();
      }
      responseJson =
          showSnackbar ? returnResponse(response) : jsonDecode(response.body);
    } catch (e) {
      if (showLoader) {
        Get.back();
      }
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }
    return responseJson;
  }

  Future<dynamic> getSimpleApi({
    required String url,
    bool sendHeaders = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      final headers = {
        'Content-Type': 'application/json',
        if (sendHeaders) 'Authorization': 'Bearer ${token!}',
      };
      final response = await http.get(
        Uri.parse(url),
        headers: headers,
      );

      responseJson = returnSimpleResponse(response);
    } on SocketException {
      throw InternetException("");
    } on ServerException {
      throw ServerException("");
    } on TimeoutException {
      throw RequestTimeOut("");
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    if (response.statusCode == 200) {
      dynamic responseJson = jsonDecode(response.body);
      Get.snackbar(
        'Success',
        responseJson["message"],
        colorText: Colors.black,
        backgroundColor: Colors.white,
      );
      return responseJson;
    } else {
      dynamic responseJson = jsonDecode(response.body);
      Get.snackbar(
        'Error',
        responseJson["message"][0],
        backgroundColor: Colors.white,
      );
      return responseJson;
    }
  }

  Future<dynamic> deleteApi({
    required String url,
    required BuildContext context,
    dynamic body,
    bool showLoader = false,
    bool showSnackbar = true,
  }) async {
    final token = await getDataFromStorage(StorageKeys.token);
    dynamic responseJson;
    try {
      if (showLoader) {
        Utils.spinKitFadingCircle(context: context);
      }
      final headers = {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${token!}',
      };
      final response = body != null
          ? await http.delete(
              Uri.parse(url),
              headers: headers,
              body: jsonEncode(body),
            )
          : await http.delete(
              Uri.parse(url),
              headers: headers,
            );
      if (showLoader) {
        Get.back();
      }
      responseJson =
          showSnackbar ? returnResponse(response) : jsonDecode(response.body);
    } catch (e) {
      if (showLoader) {
        Get.back();
      }
      Get.snackbar('Error', '$e', backgroundColor: Colors.white);
    }
    return responseJson;
  }

  dynamic returnSimpleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 201:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 401:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 403:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 404:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 409:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 410:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 422:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 424:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 500:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 502:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 503:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;

      default:
        throw FetchDataException(
            "Error while communicating with server ${response.statusCode}");
    }
  }
}
