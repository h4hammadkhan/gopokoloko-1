// ignore_for_file: avoid_print

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/widgets/buttons.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:gopokoloko/widgets/onpress_widget.dart';
import 'package:gopokoloko/screens/vendor_flow/notification_screen.dart';
import 'package:gopokoloko/screens/vendor_flow/view_location_screen.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:gopokoloko/utils/validators.dart';
import 'package:gopokoloko/widgets/currency_formatted.dart';
import 'package:gopokoloko/widgets/custom_container.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:gopokoloko/widgets/show_dialog_add_image.dart';
import 'package:image_picker/image_picker.dart';

class CreatEventScreen extends StatefulWidget {
  const CreatEventScreen({super.key, required this.isEdit, this.eventid});
  final bool isEdit;
  final int? eventid;
  @override
  State<CreatEventScreen> createState() => _CreatEventScreenState();
}

class _CreatEventScreenState extends State<CreatEventScreen> {
  final ce = Get.put(CreateEventController());

  @override
  void initState() {
    if (widget.isEdit == false) {
      ce.resetFields();
    }
    ce.getCreateCategoryApi();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.isEdit
          ? AppBar(
              backgroundColor: Colors.white,
              leading: GestureDetector(
                onTap: () {
                  ce.clearControllers();
                  Get.back();
                },
                child: const Icon(
                  Icons.arrow_back_rounded,
                  color: mgrey,
                ),
              ),
              surfaceTintColor: Colors.transparent,
              centerTitle: true,
              title: Text(
                widget.isEdit ? 'Edit Event' : 'Create Event',
                style: GoogleFonts.poppins(
                    fontSize: 22.sp,
                    color: blackColor,
                    fontWeight: FontWeight.w600),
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
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Padding(
                      padding: EdgeInsets.only(top: 5.h),
                      child: OnPress(
                        onTap: () {
                          Get.to(() => NotificationScreen());
                        },
                        child: SvgPicture.asset("assets/icons/Group 11604.svg"),
                      )),
                ),
                20.w.horizontalSpace
              ],
            )
          : null,
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SizedBox(
        height: Get.height,
        width: Get.width,
        child: Obx(
          () => Padding(
            padding: EdgeInsets.only(left: 30.w, right: 30.w),
            child: SingleChildScrollView(
              child: Form(
                key: ce.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GridView.builder(
                      itemCount: ce.imageFileList.length + 1,
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        childAspectRatio: 1.6,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        crossAxisCount: 4,
                      ),
                      itemBuilder: (context, index) => index ==
                              ce.imageFileList.length
                          ? GestureDetector(
                              onTap: () {
                                showImagePickerDialog(
                                    context: context,
                                    onCameraPressed: () {
                                      ce.pickImages(source: ImageSource.camera);
                                      navigator!.pop(context);
                                    },
                                    onGalleryPressed: () {
                                      ce.pickImages(
                                          source: ImageSource.gallery);
                                      navigator!.pop(context);
                                    });
                              },
                              child: Container(
                                height: 70.h,
                                width: 92.w,
                                decoration: BoxDecoration(
                                    border: Border.all(width: 2, color: mblue),
                                    color: Colors.white,
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.r))),
                                child: const Center(
                                  child: Icon(Icons.add),
                                ),
                              ),
                            )
                          : Stack(
                              children: [
                                widget.isEdit &&
                                        ce.imageFileList[index].id != null
                                    ? LoaderImage(
                                        url: ce.imageFileList[index].path,
                                        height: 70.h,
                                        width: 92.w,
                                        borderRadius: 8,
                                      )
                                    : Container(
                                        height: 70.h,
                                        width: 92.w,
                                        decoration: BoxDecoration(
                                          image: DecorationImage(
                                              image: FileImage(
                                                File(ce
                                                    .imageFileList[index].path),
                                              ),
                                              fit: BoxFit.cover),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(8.r),
                                          ),
                                        ),
                                      ),
                                Positioned(
                                  right: -6,
                                  top: -8,
                                  child: GestureDetector(
                                    onTap: () {
                                      ce.removeImage(index);
                                    },
                                    child: SizedBox(
                                        height: 35.h,
                                        width: 35.w,
                                        child: const Icon(
                                          Icons.cancel_outlined,
                                          color: whiteColor,
                                        )),
                                  ),
                                ),
                              ],
                            ),
                    ),
                    SizedBox(
                      height: 50.h,
                    ),
                    Text(
                      'Event Name',
                      style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    5.h.verticalSpace,
                    NormalTextField(
                      text: "Music",
                      maxLength: 20,
                      inputController: ce.eventname.value,
                      validator: (name) => eventNameValidator(name!),
                    ),
                    24.h.verticalSpace,
                    Text(
                      'Event Category',
                      style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    5.h.verticalSpace,
                    SizedBox(
                      child: TextFormField(
                        controller: ce.category.value,
                        onFieldSubmitted: (value) async {},
                        readOnly:
                            ce.selectedCategoryName.isEmpty ? false : true,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        cursorColor: Colors.grey,
                        validator: (name) => categoryNameValidator(name!),
                        onChanged: (value) {
                          ce.searchCategoryByCharacter(context);
                        },
                        keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.lato(
                            fontSize: 18.sp,
                            color: const Color(0xff747474),
                            fontWeight: FontWeight.w400),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: const Color.fromRGBO(255, 255, 255, 1),
                          hintText: "Search...",
                          suffixIcon: ce.selectedCategoryName.isEmpty
                              ? Icon(
                                  Icons.search_sharp,
                                  color: mgrey.withAlpha((0.5 * 255).round()),
                                  size: 25,
                                )
                              : GestureDetector(
                                  onTap: () {
                                    ce.selectedCategoryName.value = "";
                                  },
                                  child: Icon(
                                    Icons.close,
                                    color: mgrey.withAlpha((0.5 * 255).round()),
                                    size: 25,
                                  ),
                                ),
                          hintStyle: const TextStyle(
                              color: Color(0xff97A7C3), fontWeight: light),
                          contentPadding: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 20.0.w),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xff97A7C3)),
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0.r)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xff97A7C3)),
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
                            borderSide: BorderSide(color: Color(0xff97A7C3)),
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0.r)),
                          ),
                        ),
                      ),
                    ),
                    5.verticalSpace,
                    Obx(
                      () => ce.searchCategoryLoader.value
                          ? Center(
                              child: CircularProgressIndicator(),
                            )
                          : ce.selectedCategoryName.isNotEmpty
                              ? SizedBox.shrink()
                              : ce.categorybyName.isNotEmpty
                                  ? Container(
                                      // color: Colors.red,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 20.w),
                                      height: 100,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: ce.categorybyName.length,
                                        itemBuilder: (context, index) {
                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 20.w),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    ce.category.value.text = ce
                                                        .categorybyName[index]
                                                        .eventCategory
                                                        .toString();
                                                    ce.updateSelectedCategoryData(
                                                        ce.categorybyName[index]
                                                                .id ??
                                                            0,
                                                        ce.categorybyName[index]
                                                            .eventCategory
                                                            .toString());
                                                  },
                                                  child: Text(ce
                                                      .categorybyName[index]
                                                      .eventCategory
                                                      .toString()),
                                                ),
                                              ),
                                              Divider(),
                                            ],
                                          );
                                        },
                                      ))
                                  : SizedBox.shrink(),
                    ),
                    Obx(() => ce.selectedCategoryName.contains("Other")
                        ? Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              15.h.verticalSpace,
                              Text(
                                'Others',
                                style: GoogleFonts.poppins(
                                    fontSize: 14.sp,
                                    color: mgrey,
                                    fontWeight: FontWeight.w600),
                              ),
                              5.h.verticalSpace,
                              SizedBox(
                                child: TextFormField(
                                  controller: ce.otherCategoryController,
                                  onFieldSubmitted: (value) async {},
                                  readOnly: false,
                                  cursorColor: Colors.grey,
                                  onChanged: (value) {},
                                  keyboardType: TextInputType.text,
                                  style: GoogleFonts.lato(
                                      fontSize: 18.sp,
                                      color: const Color(0xff747474),
                                      fontWeight: FontWeight.w400),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor:
                                        const Color.fromRGBO(255, 255, 255, 1),
                                    hintText: "Type New Category",
                                    hintStyle: const TextStyle(
                                        color: Color(0xff97A7C3),
                                        fontWeight: light),
                                    contentPadding: EdgeInsets.symmetric(
                                        vertical: 10.h, horizontal: 20.0.w),
                                    border: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff97A7C3)),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(100.0.r)),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff97A7C3)),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(100.0.r)),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff97A7C3)),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(100.0.r)),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide:
                                          BorderSide(color: Color(0xff97A7C3)),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(100.0.r)),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : SizedBox.shrink()),
                    24.h.verticalSpace,
                    Text(
                      'Event Date',
                      style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    5.h.verticalSpace,
                    SizedBox(
                      child: TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (date) => dateValidator(date!),
                        controller: ce.date.value,
                        onTap: () async {
                          ce.time.value.text = "";
                          Utils.selectDate(context, ce.date.value,
                              createEventFormate: true);
                        },
                        readOnly: true,
                        cursorColor: mgrey,
                        keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.lato(
                            fontSize: 18.sp,
                            color: const Color(0xff747474),
                            fontWeight: FontWeight.w400),
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          hintText: "MM/DD/YYYY",
                          suffixIcon: const Icon(
                            Icons.calendar_month_rounded,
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
                    24.h.verticalSpace,
                    Text(
                      'Event Time',
                      style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    5.h.verticalSpace,
                    SizedBox(
                      child: TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (time) => timeValidator(time!),
                        controller: ce.time.value,
                        onTap: () async {
                          Utils.selectTime(context, ce.time.value,
                              previousTimeValidation: true,
                              date: ce.date.value.text);
                        },
                        readOnly: true,
                        cursorColor: mgrey,
                        keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.lato(
                            fontSize: 18.sp,
                            color: const Color(0xff747474),
                            fontWeight: FontWeight.w400),
                        decoration: InputDecoration(
                          fillColor: Colors.white,
                          hintText: "00:00",
                          suffixIcon: const Icon(
                            Icons.watch_later_outlined,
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
                    24.h.verticalSpace,
                    Text(
                      "Location",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    5.h.verticalSpace,
                    NormalTextField(
                      validator: (lc) => locatonValidator(lc!),
                      inputController: ce.lc.address.value,
                      text: "Enter location",
                      suffixicon: GestureDetector(
                        onTap: () {
                          Get.to(() => const ViewLocationScreen());
                        },
                        child: const Icon(
                          Icons.location_on_outlined,
                        ),
                      ),
                    ),
                    24.h.verticalSpace,
                    Row(
                      children: [
                        Text(
                          "Total Tickets",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mgrey,
                              fontWeight: FontWeight.w600),
                        ),
                        125.horizontalSpace,
                        Text(
                          "Ticket Price",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mgrey,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    5.h.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 160.w,
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            validator: (tickets) =>
                                totalticketValidator(tickets!),
                            controller: ce.totaltickets.value,
                            cursorColor: mgrey,
                            keyboardType: TextInputType.number,
                            style: GoogleFonts.lato(
                                fontSize: 18.sp,
                                color: const Color(0xff747474),
                                fontWeight: FontWeight.w400),
                            decoration: InputDecoration(
                              isDense: true,
                              errorMaxLines: 1,
                              // prefixIcon: Icon(Icons.email),
                              filled: true,
                              fillColor: Colors.white,
                              // prefixIcon: widget.icon,
                              hintText: "2000",
                              hintStyle: TextStyle(
                                  color: Colors.grey
                                      .withAlpha((0.75 * 255).round()),
                                  fontFamily: 'Poppins',
                                  fontSize: 14.sp),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 15.h),
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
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
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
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
                        SizedBox(
                          width: 160.w,
                          child: TextFormField(
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            controller: ce.ticketprice.value,
                            validator: (price) => ticketPriceValidator(price!),
                            cursorColor: mgrey,
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              CurrencyInputFormatter(),
                            ],
                            style: GoogleFonts.lato(
                                fontSize: 18.sp,
                                color: const Color(0xff747474),
                                fontWeight: FontWeight.w400),
                            decoration: InputDecoration(
                              isDense: true,
                              errorMaxLines: 1,
                              // prefixIcon: Icon(Icons.email),
                              filled: true,
                              fillColor: Colors.white,
                              // prefixIcon: widget.icon,
                              hintText: "\$2000",
                              hintStyle: TextStyle(
                                  color: Colors.grey
                                      .withAlpha((0.75 * 255).round()),
                                  fontFamily: 'Poppins',
                                  fontSize: 14.sp),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 20.w, vertical: 15.h),
                              border: OutlineInputBorder(
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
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
                                borderSide: const BorderSide(
                                    color: themeColor, width: 1.5),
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
                      ],
                    ),
                    24.h.verticalSpace,
                    Text(
                      "Discount Type",
                      style: TextStyle(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    5.h.verticalSpace,
                    DropdownButtonFormField<String>(
                        // validator: (name) => categoryValidator(name!),
                        // value: ce.selectedCategory.value,
                        hint: Text(
                          ce.selectedDiscount.value != ''
                              ? ce.selectedDiscount.value
                              : "Select percentage or Fixed",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mgrey,
                              fontWeight: FontWeight.w100),
                        ),
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 14),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: mgrey.withAlpha((0.3 * 255).round()),
                                width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(100.0.r)),
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                  color: mgrey.withAlpha((0.3 * 255).round()),
                                  width: 1.5),
                              borderRadius: BorderRadius.circular(50)),
                        ),
                        items: ce.discounttype.map((String category) {
                          return DropdownMenuItem<String>(
                            value: category,
                            child: Text(category,
                                style: GoogleFonts.lato(
                                  fontSize: 18.sp,
                                  color: const Color(0xff747474),
                                  fontWeight: FontWeight.w400,
                                )),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          ce.discount.value.clear();
                          ce.selectedDiscount.value = newValue!;
                        }),
                    24.verticalSpace,
                    ce.selectedDiscount.value.toString().isEmpty
                        ? const SizedBox.shrink()
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                ce.selectedDiscount.value == "Fixed"
                                    ? "Fixed"
                                    : ce.selectedDiscount.value,
                                style: TextStyle(
                                    fontSize: 14.sp,
                                    color: mgrey,
                                    fontWeight: FontWeight.w600),
                              ),
                              5.h.verticalSpace,
                              NormalTextField(
                                text: ce.selectedDiscount.value == "Fixed"
                                    ? "50\$"
                                    : "10%",
                                validator: (discount) => discountValidator(
                                  discount ?? '',
                                  ce.selectedDiscount.value,
                                  double.tryParse(ce.ticketprice.value.text
                                          .replaceAll('\$', '')
                                          .trim()) ??
                                      0.0,
                                ),
                                inputController: ce.discount.value,
                                onFieldSubmitted: (val) =>
                                    ce.formateDiscountValue(),
                                onTapOutside: (point) =>
                                    ce.formateDiscountValue(),
                                onEditingComplete: () =>
                                    ce.formateDiscountValue(),
                              ),
                            ],
                          ),
                    ce.selectedDiscount.value == 'Fixed' ||
                            ce.selectedDiscount.value == 'Percentage'
                        ? 24.h.verticalSpace
                        : 0.verticalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Speakers(s)",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mgrey,
                              fontWeight: FontWeight.w600),
                        ),
                        5.verticalSpace,
                        NormalTextField(
                          validator: (check) =>
                              speakerValidator(check!, ce.speakerList),
                          inputController: ce.speakerController,
                          text: "John Doe",
                          onFieldSubmitted: (data) {
                            if (data!.isEmpty) {
                              // Manually trigger the validation error
                              ce.speakerController.text =
                                  ''; // Reset the text to trigger validation
                            } else {
                              ce.addSpeakers(
                                  data); // Add the speaker if input is valid
                              ce.speakerController
                                  .clear(); // Clear the text field after adding
                            }
                            return null;
                          },
                        ),
                        10.h.verticalSpace,
                        SizedBox(
                          height: ce.speakerList.isEmpty
                              ? 0
                              : (ce.speakerList.length <= 3)
                                  ? 50
                                  : ((ce.speakerList.length / 3).ceil() * 50)
                                      .toDouble(),
                          child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: ce.speakerList.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                childAspectRatio: 2.5,
                                crossAxisCount: 3,
                                crossAxisSpacing: 5.w,
                              ),
                              itemBuilder: (context, index) {
                                return CustomContainer(
                                  text: ce.speakerList[index].name.toString(),
                                  ontap: () {
                                    ce.removeSpeaker(index);
                                  },
                                );
                              }),
                        ),
                      ],
                    ),
                    24.h.verticalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Performer(s)",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mgrey,
                              fontWeight: FontWeight.w600),
                        ),
                        5.verticalSpace,
                        NormalTextField(
                          validator: (check) =>
                              performerValidator(check!, ce.performerList),
                          inputController: ce.performerController,
                          text: "John Doe",
                          onFieldSubmitted: (data) {
                            ce.addPerformer(data);
                            return null;
                          },
                        ),
                        10.h.verticalSpace,
                        SizedBox(
                          height: ce.performerList.isEmpty
                              ? 0
                              : (ce.performerList.length <= 3)
                                  ? 50
                                  : ((ce.performerList.length / 3).ceil() * 50)
                                      .toDouble(),
                          child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: ce.performerList.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                childAspectRatio: 2.5,
                                crossAxisCount: 3,
                                crossAxisSpacing: 5.w,
                              ),
                              itemBuilder: (context, index) {
                                return CustomContainer(
                                  text: ce.performerList[index].name.toString(),
                                  ontap: () {
                                    ce.removePerformer(index);
                                  },
                                );
                              }),
                        ),
                      ],
                    ),
                    24.h.verticalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Activities",
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: mgrey,
                              fontWeight: FontWeight.w600),
                        ),
                        5.verticalSpace,
                        NormalTextField(
                          validator: (check) =>
                              activitiesValidator(check!, ce.activityList),
                          inputController: ce.activityController,
                          text: "John Doe",
                          onFieldSubmitted: (data) {
                            ce.addActivity(data);
                            return null;
                          },
                        ),
                        10.h.verticalSpace,
                        SizedBox(
                          height: ce.activityList.isEmpty
                              ? 0
                              : (ce.activityList.length <= 3)
                                  ? 50
                                  : ((ce.activityList.length / 3).ceil() * 50)
                                      .toDouble(),
                          child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: ce.activityList.length,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                childAspectRatio: 2.5,
                                crossAxisCount: 3,
                                crossAxisSpacing: 5.w,
                              ),
                              itemBuilder: (context, index) {
                                return CustomContainer(
                                  text: ce.activityList[index].name.toString(),
                                  ontap: () {
                                    ce.removeActivity(index);
                                  },
                                );
                              }),
                        ),
                      ],
                    ),
                    24.h.verticalSpace,
                    Text(
                      'About Event',
                      style: GoogleFonts.poppins(
                          fontSize: 14.sp,
                          color: mgrey,
                          fontWeight: FontWeight.w600),
                    ),
                    5.h.verticalSpace,
                    SizedBox(
                      child: TextFormField(
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        validator: (about) => aboutEventValidator(about!),
                        controller: ce.aboutevent.value,
                        maxLines: 3,
                        cursorColor: mgrey,
                        keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.lato(
                            fontSize: 18.sp,
                            color: const Color(0xff747474),
                            fontWeight: FontWeight.w400),
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          hintText: "Enter Description",
                          hintStyle: TextStyle(
                              color:
                                  Colors.grey.withAlpha((0.75 * 255).round()),
                              fontFamily: 'Poppins',
                              fontSize: 14.sp),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 15.h),
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: themeColor, width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.0.r)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: mgrey, width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.0.r)),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: themeColor, width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.0.r)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                                color: mgrey.withAlpha((0.3 * 255).round()),
                                width: 1.5),
                            borderRadius:
                                BorderRadius.all(Radius.circular(30.0.r)),
                          ),
                        ),
                      ),
                    ),
                    16.h.verticalSpace,
                    Center(
                      child: SizedBox(
                        height: 50.h,
                        width: 0.72.sw,
                        child: GestureDetector(
                          onTap: () {
                            if (widget.isEdit) {
                              ce.editEventApi(
                                  context: context, eventid: widget.eventid);
                            } else {
                              ce.createEvent(context: context);
                            }
                            ce.formateDiscountValue();
                          },
                          child: Button1(
                              title: widget.isEdit
                                  ? 'Update Event'
                                  : "Create Event"),
                        ),
                      ),
                    ),
                    20.verticalSpace,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
