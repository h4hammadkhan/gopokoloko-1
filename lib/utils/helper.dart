import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/User%20Flow/user_bottomnavber.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/screens/vendor_flow/vendor_bottom_nav_bar_screen.dart';
import 'package:intl/intl.dart';

final Completer<bool> autoLoginCompleter = Completer<bool>();

String getRole(int flow) {
  switch (flow) {
    case 1:
      return 'user';
    case 2:
      return 'vendor';
    case 3:
      return 'service-provider';
    default:
      return 'user';
  }
}

roleRoute(String userRole) {
  switch (userRole.toLowerCase()) {
    case 'user':
      flow = 1;
      Get.to(() => const UserBottomNavBar());
    case 'vendor':
      flow = 2;
      Get.to(() => const VendorBottomNavBar());

    default:
      return 'user';
  }
}

bool currentRoleIsVendor(String userRole) {
  switch (userRole.toLowerCase()) {
    case 'user':
      return false;
    case 'vendor':
      return true;
    default:
      return false;
  }
}

bool containsHttpOrHttps(String url) {
  try {
    final uri = Uri.parse(url);
    return uri.scheme == 'http' || uri.scheme == 'https';
  } catch (e) {
    return false;
  }
}

dateTimeOfEvent({required String date, required String time}) {
  String dateTime = "$date $time";
  DateFormat format = DateFormat("MM-dd-yyyy HH:mm");
  DateTime parsedDateTime = format.parse(dateTime);
  return parsedDateTime;
}

String formateMMMDDYYYYHHMM(String date) {
  DateTime? dateTime = DateTime.tryParse(date);
  if (dateTime == null) {
    return "Invalid Date";
  } else {
    DateFormat format = DateFormat("MMM dd yyyy,").add_jm();
    return format.format(dateTime);
  }
}

String formatDateFromString(String dateString) {
  DateTime? dateTime;

  try {
    dateTime = DateTime.parse(dateString);
  } catch (e) {
    try {
      dateTime = DateFormat('MM-dd-yyyy').parse(dateString);
    } catch (e) {
      return 'Invalid date format';
    }
  }

  return formatDate(dateTime);
}

String formatDate(DateTime dateTime) {
  String day = DateFormat('d').format(dateTime);
  String month = DateFormat('MMMM').format(dateTime);
  String year = DateFormat('yyyy').format(dateTime);
  String suffix = _getDaySuffix(dateTime.day);

  return "$day$suffix $month $year";
}

String _getDaySuffix(int day) {
  if (day >= 11 && day <= 13) {
    return 'th';
  }
  switch (day % 10) {
    case 1:
      return 'st';
    case 2:
      return 'nd';
    case 3:
      return 'rd';
    default:
      return 'th';
  }
}

String formatChatTime(String dateTime) {
  DateTime dateTime1 = DateTime.parse(dateTime);
  return DateFormat('h:mm a').format(dateTime1.toLocal());
}

String getTimeOfDayFromTimeString(String timeString) {
  try {
    timeString = timeString.trim();

    if (!RegExp(r'^(0?[1-9]|1[0-2]):[0-5][0-9] [APMapm]{2}$')
        .hasMatch(timeString)) {
      throw const FormatException("Invalid time format");
    }

    DateTime now = DateTime.now();
    int hour = int.parse(timeString.split(':')[0]) % 12 +
        (timeString.toUpperCase().endsWith('PM') ? 12 : 0);
    int minute = int.parse(timeString.split(':')[1].split(' ')[0]);

    DateTime eventTime = DateTime(now.year, now.month, now.day, hour, minute);

    if (eventTime.hour >= 5 && eventTime.hour < 12) {
      return 'In The Morning';
    } else if (eventTime.hour >= 12 && eventTime.hour < 17) {
      return 'In The Afternoon';
    } else {
      return 'In The Evening';
    }
  } catch (e) {
    return 'Invalid time format'; // Return error message if parsing fails
  }
}

bool isVideoUrl(String url) {
  final List<String> videoExtensions = [
    '.mp4',
    '.avi',
    '.mkv',
    '.mov',
    '.flv',
    '.wmv'
  ];
  for (var extension in videoExtensions) {
    if (url.toLowerCase().endsWith(extension)) {
      return true;
    }
  }
  return false;
}

void keyboardDismissle(BuildContext context) {
  FocusScope.of(context).unfocus();
}
