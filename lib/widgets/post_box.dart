import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';

Widget postBox({required dynamic data}) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withAlpha((0.2 * 255).round()),

          spreadRadius: 5,
          blurRadius: 8.r,
          offset: const Offset(4, 0), // changes position of shadow
        ),
      ],
      borderRadius: BorderRadius.circular(20.r),
    ),
    child: Column(
      children: [
        LoaderImage(
          otherUrl: data.media!.isEmpty,
          width: 390.w,
          // url: data.media!.length == 0 ? "https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/No_image_available.svg/1200px-No_image_available.svg.png" : data.media![0].path!,
          url: data.media!.isEmpty
              ? 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/No_image_available.svg/1200px-No_image_available.svg.png'
              : data.media![0].path!,
          height: 410.h,
          borderRadius: 20,
        ),
        8.h.verticalSpace,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    data.serviceName!,
                    style: GoogleFonts.poppins(
                        color: const Color(0xffA30100),
                        fontSize: 22,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              8.h.verticalSpace,
              Text(
                data.about!,
                style: const TextStyle(color: Colors.black, fontSize: 16),
              ),
            ],
          ),
        ),
        24.h.verticalSpace,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 111),
          child: Container(
            height: 36.h,
            width: 172.w,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
                color: const Color(0xffA30100)),
            child: const Center(
              child: Text(
                'View Details',
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
        ),
        20.verticalSpace,
      ],
    ),
  );
}
