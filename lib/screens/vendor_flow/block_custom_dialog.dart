import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class BlockCustomDialog extends StatelessWidget {
  final String title;
  final String no;
  final String yes;
  final VoidCallback? yesonTap;
  final VoidCallback? noOnTap;
  final bool? isloading;

  const BlockCustomDialog(
      {super.key,
      required this.title,
      required this.no,
      required this.yes,
      this.yesonTap,
      this.noOnTap,
      this.isloading = false});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      child: Container(
          height: 203.h,
          width: 318.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              24.verticalSpace,
              Text(
                title,
                style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff03071D)),
                textAlign: TextAlign.center,
              ),
              24.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: noOnTap,
                    child: Container(
                      height: 50.h,
                      width: 124,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          100,
                        ),
                        border: Border.all(
                          color: const Color(
                            0xff19246A,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          no,
                          // "No",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: const Color(
                              0xffA30100,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  20.horizontalSpace,
                  GestureDetector(
                    onTap: yesonTap,
                    child: Container(
                      height: 50.h,
                      width: 124,
                      decoration: BoxDecoration(
                        color: const Color(0xffA30100),
                        borderRadius: BorderRadius.circular(
                          100,
                        ),
                        border: Border.all(
                          color: const Color(
                            0xff19246A,
                          ),
                        ),
                      ),
                      child: Center(
                        child: (isloading ?? false)
                            ? CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 3,
                              )
                            : Text(
                                yes,
                                // "Yes",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          )),
    );
  }
}

class InfoCustomDialog extends StatelessWidget {
  final String title;

  final VoidCallback? onTap;

  const InfoCustomDialog({super.key, required this.title, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: EdgeInsets.zero,
      child: Stack(
        children: [
          Container(
            alignment: Alignment.center,
            height: 203.h,
            width: 318.w,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              title,
              style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xff03071D)),
              textAlign: TextAlign.center,
            ),
          ),
          Positioned(
            right: 0,
            child: IconButton(
              onPressed: onTap,
              icon: Icon(Icons.close),
            ),
          ),
        ],
      ),
    );
  }
}
