// ignore_for_file: avoid_print

import 'package:gopokoloko/controllers/searchcontrollers/searchcontroller.dart';
import 'package:gopokoloko/controllers/searchcontrollers/user_search_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:gopokoloko/screens/vendor_flow/view_location_screen.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:intl/intl.dart';

class FilterScreen extends StatefulWidget {
  final bool? isfrompage;
  const FilterScreen({super.key, required this.isfrompage});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  final ce = Get.put(CreateEventController());
  final searchcontroller = Get.put(UserSearchController());
  final vendorsearchcontroller = Get.put(SearchTextfieldController());
  // List<FavoriteModel> favorites = [
  //   FavoriteModel("Music", false),
  //   FavoriteModel("Clothing", false),
  //   FavoriteModel("Festival", false),
  //   FavoriteModel("Comedy", false),
  //   FavoriteModel("Business", false),
  //   FavoriteModel("Food", false),
  //   FavoriteModel("Vegan", false),
  //   FavoriteModel("Art", false),
  //   FavoriteModel("Comedy", false),
  // ];

  TextEditingController dateController = TextEditingController();
  TextEditingController locationController = TextEditingController();

  // int favIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const Icon(
              Icons.arrow_back_rounded,
              color: mgrey,
            ),
          ),
          centerTitle: true,
          title: Text(
            textAlign: TextAlign.center,
            'Filter',
            style: GoogleFonts.poppins(
                fontSize: 22.sp, color: blackColor, fontWeight: bold),
          ),
        ),
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 68.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    25.h.verticalSpace,
                    if (widget.isfrompage == false)
                      Text(
                        'Location',
                        style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            color: mgrey,
                            fontWeight: FontWeight.w600),
                      ),
                    if (widget.isfrompage == false)
                      Obx(() => NormalTextField(
                          text: "Location",
                          inputController: searchcontroller.location.value,
                          suffixicon: GestureDetector(
                            onTap: () {
                              Get.to(const ViewLocationScreen());
                            },
                            child: const Icon(
                              Icons.gps_fixed_rounded,
                              color: Colors.black26,
                            ),
                          ))),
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
                        controller: searchcontroller.date.value,
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2050),
                          );
                          if (pickedDate != null) {
                            searchcontroller.date.value.text =
                                DateFormat.yMMMMd().format(pickedDate);
                            searchcontroller.startDateFormatted =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                            setState(() {});
                          }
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
                          hintText: "YYYY/DD/MM",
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
                    25.h.verticalSpace,
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 68.w),
                child: Text(
                  'Select Category',
                  style: GoogleFonts.lato(
                    fontSize: 18.sp,
                    color: const Color(0xff667080),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              12.verticalSpace,
              Obx(() => Padding(
                    padding: EdgeInsets.symmetric(horizontal: 35.w),
                    child: Center(
                      child: Wrap(
                        direction: Axis.horizontal,
                        runSpacing: 8,
                        spacing: 10,
                        alignment: WrapAlignment.center,
                        children: ce.categoriesfromapi.map((e) {
                          bool isSelected =
                              ce.selectedEventIds.contains(e['id']);

                          return GestureDetector(
                            onTap: () {
                              if (isSelected) {
                                ce.selectedEventIds.remove(e['id']);
                              } else {
                                ce.selectedEventIds.add(e['id']);
                              }
                            },
                            child: IntrinsicWidth(
                              child: Container(
                                margin: EdgeInsets.all(2.r),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 1, color: Colors.transparent),
                                  boxShadow: [
                                    BoxShadow(
                                      color: isSelected
                                          ? themeColor
                                              .withAlpha((0.5 * 255).round())
                                          : themeColor
                                              .withAlpha((0.2 * 255).round()),
                                      offset: const Offset(5.0, 5.0),
                                      blurRadius: 15.0,
                                      spreadRadius: 1.0,
                                    ),
                                  ],
                                  color: isSelected ? themeColor : mwhite,
                                  borderRadius: BorderRadius.circular(100.r),
                                ),
                                child: Center(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20.w, vertical: 5.h),
                                    child: Text(
                                      e['name'], // Display event name from API
                                      style: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        color: isSelected
                                            ? mwhite
                                            : Colors.black54,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  )),
              20.h.verticalSpace,
              Center(
                child: GestureDetector(
                  onTap: () {
                    print(searchcontroller.latitude.toString());
                    print(searchcontroller.longitude.toString());
                    print(searchcontroller.startDateFormatted.toString());
                    print(ce.selectedEventIds.toString());
                    if (widget.isfrompage == false) {
                      searchcontroller.searchFilterApi(context: context);
                    } else {
                      vendorsearchcontroller.filterSearchVendorApi(
                          context: context);
                    }
                  },
                  child: Obx(
                    () => widget.isfrompage == false
                        ? SizedBox(
                            height: 50.h,
                            width: 0.72.sw,
                            child: searchcontroller.userSearchLoading.value
                                ? Utils.spinkitFadingCircle
                                : const Button1(
                                    title: "Search",
                                  ),
                          )
                        : SizedBox(
                            height: 50.h,
                            width: 0.72.sw,
                            child: vendorsearchcontroller.searchloading.value
                                ? Utils.spinkitFadingCircle
                                : const Button1(
                                    title: "Search",
                                  ),
                          ),
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
