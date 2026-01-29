import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';

class ChatAppBar extends StatelessWidget {
  const ChatAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: SvgPicture.asset(
        "assets/icons/Component 4 – 2.svg",
        fit: BoxFit.scaleDown,
      ),
      centerTitle: true,
      title: Text(
        textAlign: TextAlign.center,
        'Chats',
        style: GoogleFonts.poppins(
            fontSize: 22.sp, color: blackColor, fontWeight: bold),
      ),
      actions: [
        Container(
          width: 32.w,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha((0.3 * 255).round()),
                spreadRadius: 5,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
              padding: EdgeInsets.only(top: 5.h),
              child: SvgPicture.asset("assets/icons/Group 11604.svg")),
        ),
        20.w.horizontalSpace
      ],
    );
  }
}

class InterestedAppBar extends StatelessWidget {
  const InterestedAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: SvgPicture.asset(
        "assets/icons/Component 4 – 2.svg",
        fit: BoxFit.scaleDown,
      ),
      centerTitle: true,
      title: Text(
        textAlign: TextAlign.center,
        'Interested',
        style: GoogleFonts.poppins(
            fontSize: 22.sp, color: blackColor, fontWeight: bold),
      ),
      actions: [
        Container(
          width: 32.w,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha((0.3 * 255).round()),
                spreadRadius: 5,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
              padding: EdgeInsets.only(top: 5.h),
              child: SvgPicture.asset("assets/icons/Group 11604.svg")),
        ),
        20.w.horizontalSpace
      ],
    );
  }
}

class UserHomeFeedAppbar extends StatelessWidget {
  const UserHomeFeedAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: SvgPicture.asset(
        "assets/icons/Component 4 – 2.svg",
        fit: BoxFit.scaleDown,
      ),
      centerTitle: true,
      title: Text(
        textAlign: TextAlign.center,
        'Home',
        style: GoogleFonts.poppins(
            fontSize: 22.sp, color: blackColor, fontWeight: bold),
      ),
      actions: [
        Container(
          width: 32.w,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha((0.3 * 255).round()),
                spreadRadius: 5,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
              padding: EdgeInsets.only(top: 5.h),
              child: SvgPicture.asset("assets/icons/Group 11604.svg")),
        ),
        20.w.horizontalSpace
      ],
    );
  }
}

class TicketsAppbar extends StatelessWidget {
  const TicketsAppbar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: SvgPicture.asset(
        "assets/icons/Component 4 – 2.svg",
        fit: BoxFit.scaleDown,
      ),
      centerTitle: true,
      title: Text(
        textAlign: TextAlign.center,
        'Tickets',
        style: GoogleFonts.poppins(
            fontSize: 22.sp, color: blackColor, fontWeight: bold),
      ),
      actions: [
        Container(
          width: 32.w,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha((0.3 * 255).round()),
                spreadRadius: 5,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
              padding: EdgeInsets.only(top: 5.h),
              child: SvgPicture.asset("assets/icons/Group 11604.svg")),
        ),
        20.w.horizontalSpace
      ],
    );
  }
}

class LiveStreamAppBar extends StatelessWidget {
  const LiveStreamAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.transparent,
      leading: SvgPicture.asset(
        "assets/icons/Component 4 – 2.svg",
        fit: BoxFit.scaleDown,
      ),
      centerTitle: true,
      title: Text(
        textAlign: TextAlign.center,
        'Live',
        style: GoogleFonts.poppins(
            fontSize: 22.sp, color: blackColor, fontWeight: bold),
      ),
      actions: [
        Container(
          width: 32.w,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha((0.3 * 255).round()),
                spreadRadius: 5,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
              padding: EdgeInsets.only(top: 5.h),
              child: SvgPicture.asset("assets/icons/Group 11604.svg")),
        ),
        20.w.horizontalSpace
      ],
    );
  }
}

class EvenStreamAppBar extends StatelessWidget {
  const EvenStreamAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      surfaceTintColor: Colors.white,
      leading: SvgPicture.asset(
        "assets/icons/Component 4 – 2.svg",
        fit: BoxFit.scaleDown,
      ),
      centerTitle: true,
      title: Text(
        textAlign: TextAlign.center,
        'Events',
        style: GoogleFonts.poppins(
            fontSize: 22.sp, color: blackColor, fontWeight: bold),
      ),
      actions: [
        Container(
          width: 32.w,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.r),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withAlpha((0.3 * 255).round()),
                spreadRadius: 5,
                blurRadius: 5,
                offset: const Offset(0, 3), // changes position of shadow
              ),
            ],
          ),
          child: Padding(
              padding: EdgeInsets.only(top: 5.h),
              child: SvgPicture.asset("assets/icons/Group 11604.svg")),
        ),
        20.w.horizontalSpace
      ],
    );
  }
}
