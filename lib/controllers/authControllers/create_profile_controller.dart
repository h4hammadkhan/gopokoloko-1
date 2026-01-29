// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/locationcontroller/location_controller.dart';
import 'package:gopokoloko/controllers/permission_controller/permission_controller.dart';
import 'package:gopokoloko/controllers/servicecontrollers/get_service_controller.dart';
import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:gopokoloko/controllers/usermodlcontroller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/get_event_controller.dart';
import 'package:gopokoloko/models/user_detail_model.dart';
import 'package:gopokoloko/navbar/controller.dart';
import 'package:gopokoloko/repository/auth_repository.dart';
import 'package:gopokoloko/utils/helper.dart';
import 'package:gopokoloko/utils/storage.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:url_launcher/url_launcher.dart';

class CreateProfileController extends GetxController {
  final uc = Get.put(UserDetailController());
  final authRepo = AuthRepository();
  final lc = Get.put(LocationController());
  final servicebottom = Get.put(BottomAppBarController());

  final picker = ImagePicker();
  Rx<XFile> file = XFile("").obs;
  Rx<TextEditingController> name = TextEditingController().obs;
  Rx<TextEditingController> phonenumber = TextEditingController().obs;
  Rx<TextEditingController> adress = TextEditingController().obs;
  final formKey = GlobalKey<FormState>();
  final permissionController = Get.put(PermissionController());
  RxBool isPhoneInValid = false.obs;
  Rx<Country> selectedCountry = Country(
    name: "United States",
    nameTranslations: {"en": "United States"},
    flag: "🇺🇸",
    code: "US",
    dialCode: "1",
    minLength: 10,
    maxLength: 10,
  ).obs;
  RxString initialCountryCode = "US".obs;

  void pickImage({
    bool openCamera = false,
  }) async {
    bool status = Platform.isIOS ? true : await permissionController.requestPermission(oepnCamera: openCamera);
    if (status) {
      picker.pickImage(source: openCamera ? ImageSource.camera : ImageSource.gallery).then((selectedImage) {
        if (selectedImage != null) {
          file.value = XFile(selectedImage.path);
        }
      }).onError((error, stackTrace) {
        if (error is PlatformException) {
          Utils.snackBar("Error", error.message ?? "An unknown error occurred.");
        } else {
          Utils.snackBar("Error", error.toString());
        }
        return null;
      });
    }
  }

  bool isNumeric(String s) => s.isNotEmpty && int.tryParse(s.replaceAll("+", "")) != null;

  setSelectedCountry(String countryISOCode) {
    selectedCountry.value =
        countries.firstWhere((country) => countryISOCode.startsWith(country.code), orElse: () => countries.where((ele) => ele.code == "US").first);
    phonenumber.value.text = phonenumber.value.text.replaceFirst("+${selectedCountry.value.fullCountryCode}", "");
    initialCountryCode.value = selectedCountry.value.code;
  }

  void clear() {
    file.value = XFile("");
    name.value.clear();
    phonenumber.value.clear();
    adress.value.clear();
  }

  Future<void> connectAccount(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  Future getLatLongFromPlaceId(String placeId, String googlePlace) async {
    try {
      final url = Uri.parse('https://maps.googleapis.com/maps/api/place/details/json?place_id=$placeId&key=$googlePlace');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'OK') {
          final location = data['result']['geometry']['location'];
          return location;
        } else {
          throw Exception('Failed to fetch place details: ${data['status']}');
        }
      } else {
        throw Exception('HTTP request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  createProfile({required BuildContext context}) async {
    if (formKey.currentState!.validate() && isPhoneInValid.value == false) {
      // if (file.value.path.isEmpty) {
      //   Get.snackbar("Error", "Please select your profile image",
      //       backgroundColor: whiteColor);
      // } else {
      final body = {
        'user_name': name.value.text,
        'phone_number': phonenumber.value.text,
        'latitude': lc.latitude.value.toString(),
        'longitude': lc.longitude.value.toString(),
        'country_ISO_code': selectedCountry.value.code.toString(),
        'country_code': '+${selectedCountry.value.dialCode.toString()}',
      };

      final res = await authRepo.createProfileApi(context: context, body: body, file: file);
      if (res != null) {
        debugPrint(res.toString());
        if (res['data'] != null) {
          if (res['data']['user_details']['onboarding_url'] != null) {
            await setDataToStorage(StorageKeys.token, res['data']['token']);
            await setDataToStorage(StorageKeys.isLogin, 'true');
            uc.saveUserDetailData(userNewDetail: UserDetailModel.fromJson(res['data']['user_details']));

            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(surfaceTintColor: Colors.white, actions: [
                  Column(
                    children: [
                      40.w.verticalSpace,
                      RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          children: [
                            TextSpan(
                              text: 'Set up your payment account to\nreceive payments directly.',
                              style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      38.h.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          GestureDetector(
                            onTap: () {
                              roleRoute(res['data']['user_details']['role']);
                            },
                            child: Container(
                              height: 50.h,
                              width: 133.w,
                              decoration: BoxDecoration(
                                border: Border.all(color: const Color(0x18246A33)),
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              child: const Center(
                                child: Text(
                                  'No ',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xff03071D)),
                                ),
                              ),
                            ),
                          ),
                          12.h.horizontalSpace,
                          GestureDetector(
                            onTap: () async {
                              connectAccount(res['data']['user_details']['onboarding_url']);
                              Get.close(1);
                              roleRoute(res['data']['user_details']['role']);
                            },
                            child: Container(
                              height: 50.h,
                              width: 133.w,
                              decoration: BoxDecoration(
                                color: const Color(0xffA30100),
                                border: Border.all(color: Colors.white),
                                borderRadius: BorderRadius.circular(30.r),
                              ),
                              child: const Center(
                                child: Text(
                                  'Yes ',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ]);
              },
            );
          } else {
            await setDataToStorage(StorageKeys.token, res['data']['token']);
            await setDataToStorage(StorageKeys.isLogin, 'true');
            uc.saveUserDetailData(userNewDetail: UserDetailModel.fromJson(res['data']['user_details']));
            roleRoute(res['data']['user_details']['role']);
          }
        }
      }
      // }
    } else {
      isPhoneInValid.value = phonenumber.value.text.isEmpty;
      // for phone number initial validation
    }
  }

  editProfile({required BuildContext context}) async {
    final gc = Get.put(GetServiceController());
    final gv = Get.put(GetVendorEventContrller());
    final getuser = Get.put(GetEventUserOfVendor());

    if (formKey.currentState!.validate()) {
      final body = {
        'user_name': name.value.text,
        'phone_number': phonenumber.value.text,
        'latitude': lc.latitude.value.toString(),
        'longitude': lc.longitude.value.toString(),
        'id': uc.userDetail.value.id.toString(),
        'country_ISO_code': selectedCountry.value.code.toString(),
        'country_code': '+${selectedCountry.value.dialCode.toString()}',
      };
      final res = await authRepo.editProfileApi(context: context, body: body, file: file);
      if (res != null) {
        if (res['data'] != null) {
          await setDataToStorage(StorageKeys.isLogin, 'true');
          uc.saveUserDetailData(userNewDetail: UserDetailModel.fromJson(res['data']));
          uc.saveEditForEditPage();
          uc.userDetail.value;
          if (res['data']['role'] == 'service-provider') {
            gc.getServiceProfile(context: context);
          } else if (res['data']['role'] == 'vendor') {
            gv.getVendorProfileApi(context: context);
          } else {
            getuser.getUserProfileApi(context: context);
          }
          Get.close(1);
        }
      }
    }
  }
}
