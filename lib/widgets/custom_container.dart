import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gopokoloko/utils/constants.dart';

class CustomContainer extends StatefulWidget {
  final String text;
  final VoidCallback ontap;
  const CustomContainer({super.key, required this.text, required this.ontap});

  @override
  State<CustomContainer> createState() => _CustomContainer();
}

class _CustomContainer extends State<CustomContainer> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 60,
            width: 120,
            decoration: BoxDecoration(
              color: mwhite,
              borderRadius: BorderRadius.circular(100.r),
              border: Border.all(
                color: const Color(0xff667080),
              ),
            ),
            child: Center(
              child: Text(
                widget.text,
                style: const TextStyle(
                    overflow: TextOverflow.ellipsis, color: Color(0xff667080)),
              ),
            ),
          ),
          Positioned(
            right: -8,
            top: -7,
            child: GestureDetector(
              onTap: widget.ontap,
              child: Container(
                height: 25,
                width: 25,
                decoration: BoxDecoration(
                  color: const Color(0xffA30100),
                  borderRadius: BorderRadius.circular(100.r),
                ),
                child: const Icon(
                  CupertinoIcons.clear,
                  color: Colors.white,
                  size: 15,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
