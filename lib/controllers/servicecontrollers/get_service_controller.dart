import 'package:gopokoloko/controllers/locationcontroller/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/service_provider_model.dart';
import 'package:gopokoloko/models/serviceprofilemodel.dart';
import 'package:gopokoloko/repository/service_provider_repository.dart';

class GetServiceController extends GetxController {
  final servicerepo = Get.put(ServiceRepository());
  RxList<GetServiceProviderModel> getServiceProviderList =
      <GetServiceProviderModel>[].obs;
  RxList<GetServiceProviderModel> getAllServiceProviderList =
      <GetServiceProviderModel>[].obs;
  Rx<ServiceProfileModel> serviceProfileData = ServiceProfileModel().obs;
  RxBool getServiceLoading = false.obs;
  RxBool getAllServiceLoading = false.obs;
  RxBool profileLoader = false.obs;
  RxString addressStore = "".obs;
  RxBool isServices = true.obs;

  saveGetServiceOwnData({required List<GetServiceProviderModel> data}) {
    getServiceProviderList.clear();
    getServiceProviderList.value = data;
  }

  saveProfileData({required ServiceProfileModel data}) {
    serviceProfileData.value = ServiceProfileModel();
    serviceProfileData.value = data;
  }

  saveGetAllServiceOwnData({required List<GetServiceProviderModel> data}) {
    getServiceProviderList.clear();
    getAllServiceProviderList.value = data;
  }

  getServiceApi({required BuildContext context}) async {
    getServiceLoading.value = true;
    final res = await servicerepo.getServiceOwnApi(context: context);
    if (res != null && res['data'] != null) {
      getServiceLoading.value = false;
      saveGetServiceOwnData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetServiceProviderModel.fromJson(item),
              )
              .toList(),
        ),
      );
    }
  }

  getAllServiceProviderApi({required BuildContext context}) async {
    getAllServiceLoading.value = true;
    final res = await servicerepo.getAllServiceOwnApi(context: context);
    if (res != null && res['data'] != null) {
      getAllServiceLoading.value = false;
      saveGetAllServiceOwnData(
        data: List.from(
          res['data']['results']
              .map(
                (item) => GetServiceProviderModel.fromJson(item),
              )
              .toList(),
        ),
      );
    }
  }

  getServiceProfile({required BuildContext context}) async {
    profileLoader.value = true;
    final res = await servicerepo.getServiceProfile(context: context);
    final lc = Get.put(LocationController());
    if (res != null && res['data'] != null) {
      addressStore.value = await lc.getAddressFromLatLong(
          lat: double.parse(res['data']["latitude"]),
          long: double.parse(res['data']["longitude"].toString()));
      saveProfileData(
        data: ServiceProfileModel.fromJson(
          res['data'],
        ),
      );
      profileLoader.value = false;
    } else {
      profileLoader.value = false;
    }

    return res;
  }
}
