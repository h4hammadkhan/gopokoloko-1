import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/back_widget.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:gopokoloko/widgets/onpress_widget.dart';
import 'package:gopokoloko/screens/vendor_flow/up_coming_event_screen.dart';

import '../../staticData/favorites_model.dart';

class FavoriteEvents extends StatefulWidget {
  const FavoriteEvents({super.key});

  @override
  State<FavoriteEvents> createState() => _FavoriteEventsState();
}

class _FavoriteEventsState extends State<FavoriteEvents> {
  List<FavoriteModel> favorites = [
    FavoriteModel("Music", false),
    FavoriteModel("Clothing", false),
    FavoriteModel("Festival", false),
    FavoriteModel("Comedy", false),
    FavoriteModel("Business", false),
    FavoriteModel("Food", false),
    FavoriteModel("Vegan", false),
    FavoriteModel("Art", false),
    FavoriteModel("Comedy", false),
  ];

  int favIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: const GetBack(
            child: Icon(
              Icons.arrow_back_rounded,
              color: mgrey,
            ),
          ),
          centerTitle: true,
          title: Text(
            textAlign: TextAlign.center,
            'Choose your\nfavorite events',
            style: GoogleFonts.poppins(
                fontSize: 22.sp, color: blackColor, fontWeight: bold),
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 68.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    20.h.verticalSpace,
                    Center(
                      child: Text(
                        'based on what you choose',
                        style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            color: blackColor,
                            fontWeight: regular),
                      ),
                    ),
                    48.h.verticalSpace,
                    Text(
                      'Location',
                      style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    const NormalTextField(text: "Lorem ipsum dolor sit amet,"),
                    24.h.verticalSpace,
                    Text(
                      'Date',
                      style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      child: TextFormField(
                        onTap: () {
                          showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(1970),
                              lastDate: DateTime(2050));
                        },
                        readOnly: true,
                        cursorColor: mgrey,
                        keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.lato(
                            fontSize: 18.sp,
                            color: const Color(0xff747474),
                            fontWeight: FontWeight.w400),
                        decoration: InputDecoration(
                          // prefixIcon: Icon(Icons.email),S
                          fillColor: Colors.white,
                          hintText: "MM/DD/YYYY",
                          suffixIcon: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: mgrey,
                          ),
                          hintStyle: TextStyle(
                              color:
                                  Colors.grey.withAlpha((0.75 * 255).round()),
                              fontFamily: 'Poppins',
                              fontSize: 14.sp),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.0.w, vertical: 15.h),
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: themeColor, width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0.r)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: mgrey, width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0.r)),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: themeColor, width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0.r)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: mgrey.withAlpha((0.3 * 255).round()),
                                width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0.r)),
                          ),
                        ),
                      ),
                    ),
                    20.h.verticalSpace,
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 35.w),
                child: Center(
                  child: Wrap(
                    direction: Axis.horizontal,
                    children: favorites.map((e) {
                      return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (e.isSelected) {
                                e.isSelected = false;
                              } else {
                                e.isSelected = true;
                              }
                            });
                          },
                          child: e.isSelected
                              ? IntrinsicWidth(
                                  child: Container(
                                    margin: const EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: themeColor
                                                .withAlpha((0.2 * 255).round()),
                                            offset: const Offset(
                                              5.0,
                                              5.0,
                                            ),
                                            blurRadius: 15.0,
                                            spreadRadius: 1.0,
                                          ), //BoxShadow
                                          //BoxShadow
                                        ],
                                        color: themeColor,
                                        borderRadius:
                                            BorderRadius.circular(100.r)),
                                    child: Center(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.w, vertical: 10.h),
                                        child: Text(
                                          e.title,
                                          style: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              color: mwhite,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : IntrinsicWidth(
                                  child: Container(
                                    margin: EdgeInsets.symmetric(
                                        vertical: 5.h, horizontal: 5.w),
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1, color: mborderColor),
                                        color: mwhite,
                                        borderRadius:
                                            BorderRadius.circular(100.r)),
                                    child: Center(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20.w, vertical: 10.h),
                                        child: Text(
                                          e.title,
                                          style: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              color: blackColor,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                    ),
                                  ),
                                ));
                    }).toList(),
                  ),
                ),
              ),
              20.h.verticalSpace,
              OnPress(
                onTap: () {
                  Get.to(() => UpComingEventScreen());
                },
                child: SizedBox(
                  height: 50.h,
                  width: 0.72.sw,
                  child: const Button1(title: "Search"),
                ),
              )
            ],
          ),
        ));
  }
}









                // SizedBox(
                //   height: 500,
                //   width: 500,
                //   child: GridView.builder(

                //     shrinkWrap: true,
                //     itemCount: favorites.length,
                //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                //         crossAxisCount: 3, childAspectRatio: 2.2, crossAxisSpacing: 20, mainAxisSpacing: 10),
                //     itemBuilder: (context, index) {
                //       return GestureDetector(
                //           onTap: () {
                //             setState(() {
                //               if (favorites[index].isSelected) {
                //                 favorites[index].isSelected = false;
                //               } else {
                //                 favorites[index].isSelected = true;
                //               }
                //             });
                //           },
                //           child: favorites[index].isSelected
                //               ? Container(
                //                   decoration: BoxDecoration(boxShadow: [
                //                     BoxShadow(
                //                       color: themeColor.withAlpha((0.2 * 255).round()),
                //                       offset: const Offset(
                //                         5.0,
                //                         5.0,
                //                       ),
                //                       blurRadius: 15.0,
                //                       spreadRadius: 1.0,
                //                     ), //BoxShadow
                //                     //BoxShadow
                //                   ], color: themeColor, borderRadius: BorderRadius.circular(100.r)),
                //                   child: Center(
                //                     child: Text(
                //                       favorites[index].title,
                //                       style: GoogleFonts.poppins(fontSize: 14.sp, color: mwhite, fontWeight: FontWeight.w600),
                //                     ),
                //                   ),
                //                 )
                //               : Button2(title: favorites[index].title));
                //     },
                //   ),

                // )