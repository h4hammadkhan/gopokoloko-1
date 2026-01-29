import 'package:gopokoloko/controllers/locationcontroller/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/vendor_own_event_model.dart';
import 'package:gopokoloko/models/vendorprofilemodel.dart';
import 'package:gopokoloko/repository/vendor_repository.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class GetVendorEventContrller extends GetxController {
  final vendorRepo = VendorRepository();
  final lc = Get.put(LocationController());
  RxList<GetVendorOwnEventModel> getEventOwnList =
      <GetVendorOwnEventModel>[].obs;
  RxList<GetVendorOwnEventModel> getEventCategoriesList =
      <GetVendorOwnEventModel>[].obs;
  Rx<VendorProfileModel> vendorProfileData = VendorProfileModel().obs;
  PagingController<int, GetVendorOwnEventModel> otherEventsPagingController =
      PagingController(firstPageKey: 1);

  PagingController<int, GetVendorOwnEventModel> allEventsPagingController =
      PagingController(firstPageKey: 1);
  static const pageSize = 10;
  RxString addressstore = "".obs;
  RxBool getEventLoader = false.obs;
  RxBool getCategoryLoader = false.obs;
  RxBool profileLoader = false.obs;
  RxInt selectedIndex = 0.obs;
  RxBool fristScreen = true.obs;

  saveEventData({required List<GetVendorOwnEventModel> data}) {
    getEventOwnList.clear();
    getEventOwnList.value = data;
  }

  saveCategoriesData({required List<GetVendorOwnEventModel> data}) {
    getEventCategoriesList.clear();
    getEventCategoriesList.value = data;
  }

  saveVendorProfileData({required VendorProfileModel data}) {
    vendorProfileData.value = VendorProfileModel();
    vendorProfileData.value = data;
  }

  getEventOwnListApi({required BuildContext context}) async {
    getEventLoader.value = true;
    final res = await vendorRepo.getVendorEventApi(context: context);
    if (res != null && res['data'] != null) {
      getEventLoader.value = false;
      saveEventData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetVendorOwnEventModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      getEventLoader.value = false;
    }
  }

  fetchAllOwnEventList({required int pageKey}) async {
    final res =
        await vendorRepo.getAllVendorEventApi(page: pageKey, limit: pageSize);
    if (res != null && res['data'] != null) {
      final newItems = res["data"];
      if (newItems["results"].length > 0) {
        final isLastPage = newItems['links']['hasNextPage'] == false;
        if (isLastPage) {
          List<GetVendorOwnEventModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorOwnEventModel.fromJson(item),
                    )
                    .toList(),
          );
          allEventsPagingController.appendLastPage(newData);
        } else {
          final nextPageKey = pageKey + 1;
          List<GetVendorOwnEventModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorOwnEventModel.fromJson(item),
                    )
                    .toList(),
          );
          allEventsPagingController.appendPage(newData, nextPageKey);
        }
      } else {
        allEventsPagingController.error = "No Data Found";
      }
    } else {
      allEventsPagingController.error = res["message"][0].toString();
    }
  }

  getUserEvetsByOtherCategory(
      {required BuildContext context, required int pageKey}) async {
    final res = await vendorRepo.getOtherEvent(
        context: context, page: pageKey, limit: pageSize);
    if (res != null && res['data'] != null) {
      final newItems = res["data"];
      if (newItems.length > 0) {
        final isLastPage = newItems['links']['hasNextPage'] == false;
        if (isLastPage) {
          List<GetVendorOwnEventModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorOwnEventModel.fromJson(item),
                    )
                    .toList(),
          );
          otherEventsPagingController.appendLastPage(newData);
        } else {
          final nextPageKey = pageKey + 1;
          List<GetVendorOwnEventModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorOwnEventModel.fromJson(item),
                    )
                    .toList(),
          );
          otherEventsPagingController.appendPage(newData, nextPageKey);
        }
      } else {
        otherEventsPagingController.error = "No Data Found";
      }
    } else {
      otherEventsPagingController.error = res["message"][0].toString();
    }
  }

  getCategoryHomeScreenApi(
      {required BuildContext context, var categorydata}) async {
    getCategoryLoader.value = true;
    final body = {
      'category': categorydata,
    };
    final res =
        await vendorRepo.getEventCategoriesApi(context: context, body: body);
    if (res != null && res['data'] != null) {
      getCategoryLoader.value = false;
      saveCategoriesData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetVendorOwnEventModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      getCategoryLoader.value = false;
    }
  }

  getVendorProfileApi({required BuildContext context}) async {
    profileLoader.value = true;

    final res = await vendorRepo.getVendorProfile(context: context);
    if (res != null && res['data'] != null) {
      profileLoader.value = false;
      addressstore.value = await lc.getAddressFromLatLong(
          lat: double.parse(res['data']['latitude']),
          long: double.parse(res['data']['longitude']));
      saveVendorProfileData(
        data: VendorProfileModel.fromJson(
          res['data'],
        ),
      );
    } else {
      profileLoader.value = false;
    }
  }
}
