import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/screens/User%20Flow/interested_screen2.dart';
import 'package:table_calendar/table_calendar.dart';

class InteretedScreen extends StatefulWidget {
  const InteretedScreen({super.key});

  @override
  State<InteretedScreen> createState() => _InteretedScreenState();
}

class _InteretedScreenState extends State<InteretedScreen> {
  DateTime _selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Column(
          children: [
            TableCalendar(
              calendarStyle: const CalendarStyle(
                todayDecoration:
                    BoxDecoration(color: themeColor, shape: BoxShape.circle),
                selectedDecoration:
                    BoxDecoration(color: themeColor, shape: BoxShape.circle),
              ),
              headerStyle: HeaderStyle(
                titleCentered: true,
                formatButtonVisible: false,
                titleTextStyle: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: semiBold,
                  color: themeColor,
                ),
              ),
              onDaySelected: (selectedDay, focusedDay) {
                Get.to(() => const Interested2());

                _selectedDate = selectedDay;
                setState(() {});
              },
              selectedDayPredicate: (day) => day == _selectedDate,
              focusedDay: _selectedDate,
              firstDay: DateTime.now(),
              lastDay: DateTime(2050),
            )
          ],
        ),
      ),
    );
  }
}
