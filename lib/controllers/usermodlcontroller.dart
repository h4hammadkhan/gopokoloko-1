import 'package:get/get.dart';
import 'package:gopokoloko/controllers/authControllers/create_profile_controller.dart';
import 'package:gopokoloko/controllers/locationcontroller/location_controller.dart';
import 'package:gopokoloko/models/user_detail_model.dart';

class UserDetailController extends GetxController {
  Rx<UserDetailModel> userDetail = UserDetailModel().obs;
  saveUserDetailData({required UserDetailModel userNewDetail}) {
    userDetail.value = userNewDetail;
  }

  saveEditForEditPage({bool fromAppleLogin = false}) async {
    final pc = Get.put(CreateProfileController());
    final lc = Get.put(LocationController());

    if (fromAppleLogin) {
      pc.name.value.text = userDetail.value.userName?.substring(0, 5) ?? "";
    } else {
      pc.name.value.text = userDetail.value.userName ?? "";
    }

    pc.phonenumber.value.text = userDetail.value.phoneNumber ?? "";
    pc.adress.value.text = userDetail.value.latitude == null && userDetail.value.latitude == null
        ? ""
        : await lc.getAddressFromLatLong(lat: double.parse(userDetail.value.latitude!), long: double.parse(userDetail.value.latitude!));
    lc.latitude.value = double.tryParse(userDetail.value.latitude ?? "") ?? 40.710623; // new york lat
    lc.longitude.value = double.tryParse(userDetail.value.longitude ?? "") ?? -74.005804; // new york long
    pc.setSelectedCountry(userDetail.value.countryIOSCode.toString());
  }
}
