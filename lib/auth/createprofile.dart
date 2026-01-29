// ignore_for_file: use_full_hex_values_for_flutter_colors

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gopokoloko/controllers/authControllers/create_profile_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/screens/vendor_flow/view_location_screen.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/validators.dart';
import 'package:gopokoloko/widgets/loader_image_cached.dart';
import 'package:gopokoloko/widgets/normal_textfield.dart';
import 'package:gopokoloko/widgets/show_dialog_add_image.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class CreatePeofile extends StatefulWidget {
  const CreatePeofile({
    super.key,
    required this.isEdit,
    this.fromSocial = false,
  });
  final bool isEdit;
  final bool fromSocial;

  @override
  State<CreatePeofile> createState() => _CreatePeofileState();
}

class _CreatePeofileState extends State<CreatePeofile> {
  final cp = Get.put(CreateProfileController());
  final uc = Get.put(UserDetailController());

  @override
  initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      uc.saveEditForEditPage();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/background.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          leading: GestureDetector(
            onTap: () {
              if (widget.isEdit) {
                Get.close(1);
              } else {
                Get.close(1);
              }
            },
            child: const Icon(
              Icons.arrow_back,
              color: Color(0xff667080),
            ),
          ),
        ),
        // extendBodyBehindAppBar: true,
        body: SingleChildScrollView(
          child: Form(
            key: cp.formKey,
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 68.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      RichText(
                        textAlign: TextAlign.start,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  '${widget.isEdit ? 'Edit' : 'Create'}\nProfile',
                              style: GoogleFonts.poppins(
                                  fontSize: 35.sp,
                                  color: const Color(0xffA30100),
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      16.h.verticalSpace,
                      Text(
                        widget.isEdit
                            ? 'Edit your profile'
                            : 'Enter your account details below.',
                        style: TextStyle(
                            fontSize: 16.sp, color: const Color(0xff03071D)),
                      ),
                      16.h.verticalSpace,
                      Center(
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Obx(() {
                              return GestureDetector(
                                onTap: () {
                                  showImagePickerDialog(
                                    context: context,
                                    onCameraPressed: () {
                                      cp.pickImage(openCamera: true);
                                      Get.close(1);
                                    },
                                    onGalleryPressed: () {
                                      cp.pickImage(openCamera: false);
                                      Get.close(1);
                                    },
                                  );
                                },
                                child: Container(
                                    width: 102.w,
                                    height: 102.h,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.grey),
                                    ),
                                    child: cp.file.value.path != ""
                                        ? Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              image: DecorationImage(
                                                image: FileImage(
                                                    File(cp.file.value.path)),
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          )
                                        : uc.userDetail.value.profileImage !=
                                                null
                                            ? LoaderImage(
                                                url: uc.userDetail.value
                                                    .profileImage!,
                                              )
                                            : const LoaderImage(
                                                url:
                                                    'https://upload.wikimedia.org/wikipedia/commons/thumb/a/ac/No_image_available.svg/1200px-No_image_available.svg.png',
                                                otherUrl: true,
                                              )),
                              );
                            }),
                            Positioned(
                              bottom: 0,
                              right: 8.w,
                              child: GestureDetector(
                                onTap: () {
                                  showImagePickerDialog(
                                    context: context,
                                    onCameraPressed: () {
                                      cp.pickImage(openCamera: true);
                                      Get.close(1);
                                    },
                                    onGalleryPressed: () {
                                      cp.pickImage(openCamera: false);
                                      Get.close(1);
                                    },
                                  );
                                },
                                child: Container(
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.white,
                                  ),
                                  child: Image.asset(
                                    'assets/images/addcircle.png',
                                    scale: 4,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      20.h.verticalSpace,
                      const Text(
                        'Name',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff667080)),
                      ),
                      4.h.verticalSpace,
                      NormalTextField(
                        text: 'Enter your name',
                        inputController: cp.name.value,
                        validator: (name) {
                          return nameValidator(name!);
                        },
                      ),
                      24.h.verticalSpace,
                      const Text(
                        'Phone Number',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff667080)),
                      ),
                      4.h.verticalSpace,
                      Obx(() {
                        return IntlPhoneField(
                          showDropdownIcon: false,
                          disableLengthCheck: true,
                          controller: cp.phonenumber.value,
                          // autofocus: true,
                          disableAutoFillHints: true,
                          validator: (value) {
                            if (value == null || !cp.isNumeric(value.number)) {
                              return "Phone number is required";
                            } else if (value.number.length >=
                                    cp.selectedCountry.value.minLength &&
                                value.number.length <=
                                    cp.selectedCountry.value.maxLength) {
                              cp.isPhoneInValid.value = false;
                              return null;
                            } else {
                              return "Invalid phone number";
                            }
                          },
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          flagsButtonPadding: EdgeInsets.only(left: 10.w),
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            errorText: cp.isPhoneInValid.value
                                ? "Phone number is required"
                                : null,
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
                          onChanged: (phone) {},
                          initialCountryCode: cp.initialCountryCode.value,
                          onCountryChanged: (country) {
                            cp.selectedCountry.value = country;
                          },
                        );
                      }),
                      20.h.verticalSpace,
                      const Text(
                        'Address',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff667080)),
                      ),
                      4.h.verticalSpace,
                      Obx(() {
                        return NormalTextField(
                          inputController: cp.adress.value,
                          istrue: false,
                          text: 'Enter Address',
                          validator: (address) => addressValidator(address!),
                          suffixicon: GestureDetector(
                            onTap: () {
                              Get.to(() => ViewLocationScreen(
                                    lat: cp.lc.latitude.value,
                                    lng: cp.lc.longitude.value,
                                  ));
                            },
                            child: const Icon(
                              Icons.location_on_outlined,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      }),
                      15.h.verticalSpace,
                      GestureDetector(
                        onTap: () async {
                          if (widget.isEdit) {
                            // cp.selectedCountry.code;
                            // cp.phonenumber.value.text =
                            //     "+${_selectedCountry.dialCode}${cp.phonenumber.value.text}";
                            await cp.editProfile(context: context);
                          } else {
                            // _selectedCountry.code;
                            // cp.phonenumber.value.text =
                            //     "+${_selectedCountry.dialCode}${cp.phonenumber.value.text}";
                            await cp.createProfile(context: context);
                          }
                        },
                        child: Container(
                          height: 50.h,
                          width: 295.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            color: const Color(0xffA30100),
                          ),
                          child: Center(
                            child: Text(
                              widget.isEdit ? 'Save' : 'Create Profile',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                100.h.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
