import 'package:gopokoloko/controllers/searchcontrollers/user_search_controller.dart';
import 'package:gopokoloko/controllers/vendorcontroller/create_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/service_provider_model.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/repository/service_provider_repository.dart';
import 'package:gopokoloko/repository/vendor_repository.dart';
import 'package:gopokoloko/screens/vendor_flow/vendor_result_screen.dart';

class SearchTextfieldController extends GetxController {
  final service = ServiceRepository();
  final vendor = VendorRepository();
  Rx<TextEditingController> search = TextEditingController().obs;
  Rx<TextEditingController> searchService = TextEditingController().obs;
  RxList<GetVendorOwnEventModel> getSearchList = <GetVendorOwnEventModel>[].obs;
  RxList<GetServiceProviderModel> serviceGetSearchList =
      <GetServiceProviderModel>[].obs;
  RxBool searchloading = false.obs;

  vendorSaveSearchData({required List<GetVendorOwnEventModel> data}) {
    getSearchList.clear();
    getSearchList.value = data;
  }

  serviceSaveSearchData({required List<GetServiceProviderModel> data}) {
    serviceGetSearchList.clear();
    serviceGetSearchList.value = data;
  }

  searchVendorApi({required BuildContext context, required String type}) async {
    searchloading.value = true;
    final body = {
      'search_text': search.value.text,
      'type': type,
    };
    final res = await vendor.searchApiVendor(context: context, body: body);
    searchloading.value = false;
    if (res != null) {
      vendorSaveSearchData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetVendorOwnEventModel.fromJson(item),
              )
              .toList(),
        ),
      );

      Get.to(
        () => const VendorResultScreen(),
      );
    } else {
      searchloading.value = false;
    }
  }

  filterSearchVendorApi({required BuildContext context}) async {
    final ce = Get.put(CreateEventController());
    final ue = Get.put(UserSearchController());

    searchloading.value = true;
    final body = {
      'start_date': ue.startDateFormatted.toString() == "null"
          ? ""
          : ue.startDateFormatted.toString(),
      'category': ce.selectedEventIds,
      'latitude': ue.latitude.toString() == "0.0" ? "" : ue.latitude.toString(),
      'longitude':
          ue.longitude.toString() == "0.0" ? "" : ue.longitude.toString(),
    };
    final res =
        await vendor.searchApiFilterVendor(context: context, body: body);
    searchloading.value = false;
    if (res != null) {
      vendorSaveSearchData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetVendorOwnEventModel.fromJson(item),
              )
              .toList(),
        ),
      );
      if (res['data']["results"].length != 0) {
        Get.to(
          () => const VendorResultScreen(),
        );
      }

      ce.selectedEventIds.clear();
      ue.date.value.clear();
      ue.location.value.clear();
      ue.latitude.value = 0.0;
      ue.longitude.value = 0.0;
      ue.startDateFormatted = "";
    } else {
      searchloading.value = false;
    }
  }
}
