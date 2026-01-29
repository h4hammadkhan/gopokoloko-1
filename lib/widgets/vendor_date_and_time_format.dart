import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:intl/intl.dart';

class VendorCustomDateTimeAndCategoryDisplay extends StatelessWidget {
  final DateTime dateTime;
  final VendorEventCategory category;

  const VendorCustomDateTimeAndCategoryDisplay(
      {super.key, required this.dateTime, required this.category});

  @override
  Widget build(BuildContext context) {
    String day = DateFormat('d').format(dateTime);
    String suffix = _getDaySuffix(dateTime.day);
    String dayOfWeek = DateFormat('EEEE').format(dateTime);
    String month = DateFormat('MMMM').format(dateTime);
    String time = DateFormat('hh:mm a').format(dateTime);

    return Row(
      children: [
        SizedBox(
          width: 85.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Category',
                style: TextStyle(
                    fontSize: 12.sp, color: darktextColor, fontWeight: medium),
              ),
              4.h.verticalSpace,
              Text(
                category.eventCategory.toString().capitalize ?? "",
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 12.sp, color: grayColor, fontWeight: regular),
              ),
            ],
          ),
        ),
        10.w.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$day$suffix',
              style: TextStyle(
                  fontSize: 12.sp, color: darktextColor, fontWeight: medium),
            ),
            4.h.verticalSpace,
            Text(
              month,
              style: TextStyle(
                  fontSize: 12.sp, color: grayColor, fontWeight: regular),
            ),
          ],
        ),
        10.w.horizontalSpace,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              dayOfWeek,
              style: TextStyle(
                  fontSize: 12.sp, color: darktextColor, fontWeight: medium),
            ),
            4.h.verticalSpace,
            Text(
              time,
              style: TextStyle(
                  fontSize: 12.sp, color: grayColor, fontWeight: regular),
            ),
          ],
        ),
      ],
    );
    //  Row(
    //   mainAxisAlignment: MainAxisAlignment.spaceAround,
    //   children: [
    //     Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         Text(
    //           '$day$suffix',
    //           style: const TextStyle(
    //             fontWeight: FontWeight.bold,
    //             fontSize: 18,
    //           ),
    //         ),
    //         Text(
    //           month,
    //           style: const TextStyle(
    //             color: Colors.grey,
    //             fontSize: 14,
    //           ),
    //         ),
    //       ],
    //     ),
    //     Column(
    //       crossAxisAlignment: CrossAxisAlignment.end,
    //       children: [
    //         Text(
    //           dayOfWeek,
    //           style: const TextStyle(
    //             fontWeight: FontWeight.bold,
    //             fontSize: 16,
    //           ),
    //         ),
    //         Text(
    //           time,
    //           style: const TextStyle(
    //             color: Colors.grey,
    //             fontSize: 14,
    //           ),
    //         ),
    //       ],
    //     ),
    //   ],
    // );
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
}

// void main() {
//   runApp(MaterialApp(
//     home: Scaffold(
//       body: Center(
//         child: CustomDateTimeDisplay(dateTime: DateTime.parse("2024-10-17 12:46:00.000")),
//       ),
//     ),
//   ));
// }
