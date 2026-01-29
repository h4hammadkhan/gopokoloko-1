import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';

class Button1 extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final Color color;
  final double? buttonHeight;
  final double? buttonwidth;
  final bool isLoading;

  const Button1({
    super.key,
    required this.title,
    this.onTap,
    this.buttonHeight,
    this.buttonwidth,
    this.color = themeColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: buttonHeight,
        width: buttonwidth,
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: color.withAlpha((0.2 * 255).round()),
            offset: const Offset(
              5.0,
              5.0,
            ),
            blurRadius: 15.0,
            spreadRadius: 1.0,
          ),
        ], color: color, borderRadius: BorderRadius.circular(100.r)),
        child: Center(
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                )
              : Text(
                  title,
                  style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      color: mwhite,
                      fontWeight: FontWeight.w600),
                ),
        ),
      ),
    );
  }
}

class Button2 extends StatelessWidget {
  final String title;
  const Button2({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // width: 100.w,
      decoration: BoxDecoration(
          border: Border.all(width: 1, color: mborderColor),
          color: mwhite,
          borderRadius: BorderRadius.circular(100.r)),
      child: Center(
        child: Text(
          title,
          style: GoogleFonts.poppins(
              fontSize: 14.sp, color: blackColor, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
