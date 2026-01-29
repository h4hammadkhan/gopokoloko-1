// ignore_for_file: unused_local_variable

import 'package:avatar_stack/positions.dart';
import 'package:gopokoloko/controllers/searchcontrollers/searchcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/widgets/event_card.dart';

class VendorResultScreen extends StatefulWidget {
  const VendorResultScreen({super.key});

  @override
  State<VendorResultScreen> createState() => _VendorResultScreenState();
}

class _VendorResultScreenState extends State<VendorResultScreen> {
  final sc = Get.put(SearchTextfieldController());

  @override
  Widget build(BuildContext context) {
    final settings = RestrictedAmountPositions(
      maxAmountItems: 5,
      maxCoverage: 0.3,
      minCoverage: 0.4,
    );
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(Icons.arrow_back_rounded)),
        centerTitle: true,
        title: Text(
          'Results',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
      ),
      backgroundColor: whiteColor,
      body: Obx(() {
        return SizedBox(
          height: 1.sh,
          width: Get.width,
          child: sc.searchloading.value
              ? Center(
                  child: Utils.spinkitFadingCircle,
                )
              : sc.getSearchList.isEmpty
                  ? const Center(child: Text("No Events Available"))
                  : ListView.builder(
                      clipBehavior: Clip.none,
                      itemCount: sc.getSearchList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final data = sc.getSearchList[index];

                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: EventCard(
                            cardData: data,
                            index: index,
                            height: 329,
                            width: 288,
                            participantwidth: 0.6.sw,
                          ),
                        );
                      },
                    ),
        );
      }),
    );
  }
}
