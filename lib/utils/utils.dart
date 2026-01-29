import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class Utils {
  static void fieldFocusChange(
      BuildContext context, FocusNode current, FocusNode nextFocus) {
    current.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static snackBar(String title, String message, {int? durationsInSeconds}) {
    Get.snackbar(title, message,
        colorText: blackColor,
        duration: Duration(seconds: durationsInSeconds ?? 3));
  }

  static bool isValidPassword(String password) {
    final passwordRegExp =
        RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@#$%^&+=!?*_-]).{8,}$');
    return passwordRegExp.hasMatch(password);
  }

  static bool validateUrl(String url) {
    final RegExp urlRegExp = RegExp(
      r'^(https?|ftp):\/\/[^\s/$.?#].[^\s]*$',
      caseSensitive: false,
    );
    return urlRegExp.hasMatch(url);
  }

  // static Widget spinkit = LoadingAnimationWidget.newtonCradle(
  //   color: themeColor,
  //   size: 150,
  // );

  static Widget spinkitFadingCircle = SpinKitFadingCircle(
    color: themeColor,
  );

  static Widget sizeChangeSpinkit({required double size}) {
    return LoadingAnimationWidget.newtonCradle(
      color: themeColor,
      size: size,
    );
  }

  // static dialogSpinkit({required BuildContext context}) {
  //   return showDialog(
  //     context: context,
  //     barrierDismissible: false,
  //     builder: (BuildContext context) {
  //       return spinkit;
  //     },
  //   );
  // }

  static spinKitFadingCircle({required BuildContext context}) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return spinkitFadingCircle;
      },
    );
  }

  // Method to show time picker and handle the result
  static Future<void> selectTime(
    BuildContext context,
    TextEditingController controller, {
    TimePickerEntryMode? initialEntryMode,
    String? date,
    required bool previousTimeValidation,
  }) async {
    final TimeOfDay? picked =
        await _showTimePicker(context, initialEntryMode: initialEntryMode);
    if (picked != null) {
      if (previousTimeValidation) {
        DateTime selectedDateTime;
        if (date != null) {
          // List<String> parts = date.split("-");
          // String formattedDate =
          //     "${parts[2]}-${parts[0]}-${parts[1]}"; // Convert to YYYY-MM-DD

          DateTime temp = DateTime.parse("$date 00:00:00");
          selectedDateTime = DateTime(
            temp.year,
            temp.month,
            temp.day,
            DateTime.now().hour,
            DateTime.now().minute,
            DateTime.now().second,
          );
          debugPrint(selectedDateTime.toString());
        } else {
          selectedDateTime = DateTime.now();
        }

        final pickedTime = DateTime(
          DateTime.now().year,
          DateTime.now().month,
          DateTime.now().day,
          picked.hour,
          picked.minute,
        );
        if (pickedTime.day == selectedDateTime.day) {
          if (pickedTime.isBefore(selectedDateTime)) {
            Utils.snackBar("Time", "Please select a future time.");
            controller.clear();
          } else {
            // ignore: use_build_context_synchronously
            _updateControllerText(context, controller, picked);
          }
        } else {
          if (pickedTime.isAfter(selectedDateTime)) {
            Utils.snackBar("Time", "Please select a future time.");
            controller.clear();
          } else {
            // ignore: use_build_context_synchronously
            _updateControllerText(context, controller, picked);
          }
        }
      } else {
        // ignore: use_build_context_synchronously
        _updateControllerText(context, controller, picked);
      }
    }
  }

  // Method to handle the time picker dialog
  static Future<TimeOfDay?> _showTimePicker(BuildContext context,
      {TimePickerEntryMode? initialEntryMode}) async {
    return await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      initialEntryMode: initialEntryMode ?? TimePickerEntryMode.dial,
    );
  }

  // Method to update the text controller
  static void _updateControllerText(BuildContext context,
      TextEditingController controller, TimeOfDay picked) {
    controller.text = picked.format(context);
  }

  static Future<void> selectDate(
    BuildContext context,
    TextEditingController controller, {
    bool createEventFormate = false,
  }) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      controller.text = createEventFormate
          ? DateFormat('yyyy-MM-dd').format(picked)
          : DateFormat('MM-dd-yyyy').format(picked);
    }
  }

  static Future<void> urlLaunch(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }
}
