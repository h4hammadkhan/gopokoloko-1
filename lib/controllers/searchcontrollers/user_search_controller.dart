import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';
import 'package:gopokoloko/repository/user_repository.dart';
import 'package:gopokoloko/screens/User%20Flow/user_results_screen.dart';

class UserSearchController extends GetxController {
  final userrepo = UserRepository();
  Rx<TextEditingController> searchUser = TextEditingController().obs;
  Rx<TextEditingController> location = TextEditingController().obs;
  Rx<TextEditingController> date = TextEditingController().obs;
  String? startDateFormatted;

  var latitude = RxDouble(0.0);
  var longitude = RxDouble(0.0);
  RxList<GetVendorEventUserCategoryModel> getSearchList =
      <GetVendorEventUserCategoryModel>[].obs;

  RxBool userSearchLoading = false.obs;
  userSaveSrachData({required List<GetVendorEventUserCategoryModel> data}) {
    getSearchList.clear();
    getSearchList.value = data;
  }

  searchUserApi({required BuildContext context, required String type}) async {
    userSearchLoading.value = true;
    final body = {
      'search_text': searchUser.value.text,
      'type': type,
    };
    final res = await userrepo.searchApiUser(context: context, body: body);
    userSearchLoading.value = false;
    if (res != null) {
      userSaveSrachData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetVendorEventUserCategoryModel.fromJson(item),
              )
              .toList(),
        ),
      );

      Get.to(
        () => const UserResults(),
      );
    } else {
      userSearchLoading.value = false;
    }
  }

  searchFilterApi({required BuildContext context}) async {
    final ce = Get.put(CreateEventController());

    userSearchLoading.value = true;
    final body = {
      'start_date': startDateFormatted.toString() == "null"
          ? ""
          : startDateFormatted.toString(),
      'category': ce.selectedEventIds,
      'latitude': latitude.toString() == "0.0" ? "" : latitude.toString(),
      'longitude': longitude.toString() == "0.0" ? "" : longitude.toString(),
    };
    final res = await userrepo.searchFilter(context: context, body: body);
    userSearchLoading.value = false;
    if (res != null) {
      userSaveSrachData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetVendorEventUserCategoryModel.fromJson(item),
              )
              .toList(),
        ),
      );
      if (res['data']["results"].length != 0) {
        Get.to(
          () => const UserResults(),
        );
      }

      ce.selectedEventIds.clear();
      date.value.clear();
      location.value.clear();
      latitude.value = 0.0;
      longitude.value = 0.0;
      startDateFormatted = "";
    } else {
      userSearchLoading.value = false;
    }
  }
}
