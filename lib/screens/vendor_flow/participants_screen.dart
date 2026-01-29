import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/screens/vendor_flow/participant_detail_screen.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

class ParticipantScreen extends StatefulWidget {
  const ParticipantScreen({super.key, required this.data});
  final dynamic data;

  @override
  State<ParticipantScreen> createState() => _ParticipantScreenState();
}

class _ParticipantScreenState extends State<ParticipantScreen> {
  @override
  Widget build(BuildContext context) {
    final data = widget.data;
    return Scaffold(
      appBar: AppBar(
        leading: const GetBack(child: Icon(Icons.arrow_back_rounded)),
        centerTitle: true,
        title: Text(
          'Participants',
          style: GoogleFonts.poppins(
              fontSize: 22.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
      ),
      backgroundColor: whiteColor,
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.6,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10),
        padding: EdgeInsets.symmetric(horizontal: 33.w, vertical: 10.h),
        clipBehavior: Clip.none,
        itemCount: data.eventParticipants.length,
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () => Get.to(() => ParticipantDetailScreen(
                  eventid: data.eventParticipants![index].sourceId.toString(),
                  participantid:
                      data.eventParticipants![index].user!.id.toString(),
                  data: data.eventParticipants![index].user!,
                )),
            child: Container(
              width: 118.w,
              margin: EdgeInsets.only(top: 24.h),
              padding: EdgeInsets.only(top: 16.h),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.r),
                  color: whiteColor,
                  boxShadow: [
                    BoxShadow(
                      color: grayColor.withAlpha((0.4 * 255).round()),
                      blurRadius: 8,
                      offset: const Offset(2, 4),
                    )
                  ]),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    LoaderImage(
                      width: 80.w,
                      url: data.eventParticipants![index].user!.profileImage,
                      height: 80.h,
                      borderRadius: 100,
                    ),
                    15.h.verticalSpace,
                    Text(
                      data.eventParticipants![index].user!.userName,
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: semiBold,
                        color: themeColor,
                      ),
                    ),
                    Text(
                      "Participants",
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: regular,
                        color: grayColor,
                      ),
                    ),
                  ]),
            ),
          );
        },
      ),
    );
  }
}
