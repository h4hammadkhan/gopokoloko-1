// ignore_for_file: invalid_use_of_protected_member

import 'package:gopokoloko/controllers/locationcontroller/location_controller.dart';
import 'package:gopokoloko/controllers/searchcontrollers/user_search_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/userFlowModels/get_event_of_vendor.dart';
import 'package:gopokoloko/models/userFlowModels/user_profile_mode.dart';
import 'package:gopokoloko/repository/user_repository.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class GetEventUserOfVendor extends GetxController {
  final userRepo = UserRepository();
  final lc = Get.put(LocationController());
  final searchcontroller = Get.put(UserSearchController());
  RxList<GetVendorEventUserCategoryModel> getEventOfUser =
      <GetVendorEventUserCategoryModel>[].obs;
  static const pageSize = 10;

  // this is for event by id, from push notification.
  GetVendorEventUserCategoryModel singleEvent =
      GetVendorEventUserCategoryModel();

  PagingController<int, GetVendorEventUserCategoryModel> pagingController =
      PagingController(firstPageKey: 1);
  PagingController<int, GetVendorEventUserCategoryModel>
      unpaidEventPagingController = PagingController(firstPageKey: 1);

  PagingController<int, GetVendorEventUserCategoryModel>
      otherEventsPagingController = PagingController(firstPageKey: 1);

  RxBool usersEventLoader = true.obs;
  RxInt selectedIndex = 0.obs;
  RxInt currentindex = 0.obs;
  RxString addressstore = ''.obs;
  RxBool likeforSugesstedEvent = false.obs;
  RxBool likeforSearch = false.obs;
  RxBool likeforUpcomingEvent = false.obs;
  RxBool profileLoader = false.obs;
  RxInt profilescreen = 1.obs;

  RxList<GetVendorEventUserCategoryModel> getUpcomingUserEvent =
      <GetVendorEventUserCategoryModel>[].obs;
  RxList<GetVendorEventUserCategoryModel> getFavouriteUserEvent =
      <GetVendorEventUserCategoryModel>[].obs;
  Rx<UserProfileModel> userProfileData = UserProfileModel().obs;

  RxBool favouriteEventLoader = false.obs;
  RxBool upcomingEventLoader = false.obs;

  selectIndex(index) {
    selectedIndex.value = index;
    update();
  }

  saveUpcomingEventData({required List<GetVendorEventUserCategoryModel> data}) {
    getUpcomingUserEvent.clear();
    getUpcomingUserEvent.value = data;
  }

  saveUserProfileData({required UserProfileModel data}) {
    userProfileData.value = UserProfileModel();
    userProfileData.value = data;
  }

  savefavouriteEventData(
      {required List<GetVendorEventUserCategoryModel> data}) {
    getFavouriteUserEvent.value = data;
  }

  saveCategoriesData({required List<GetVendorEventUserCategoryModel> data}) {
    getEventOfUser.clear();
    getEventOfUser.value = data;
  }

  fetchUserCategoryWisePaginateData(
      {required BuildContext context,
      var categorydata,
      required int pageKey}) async {
    final body = {
      'category': categorydata,
    };
    final res = await userRepo.getEventCategoriesApi(
        context: context, body: body, page: pageKey, limit: pageSize);
    if (res != null && res['data'] != null) {
      final newItems = res["data"];
      if (newItems.length > 0) {
        final isLastPage = newItems['links']['hasNextPage'] == false;
        if (isLastPage) {
          List<GetVendorEventUserCategoryModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorEventUserCategoryModel.fromJson(item),
                    )
                    .toList(),
          );
          pagingController.appendLastPage(newData);
        } else {
          final nextPageKey = pageKey + 1;
          List<GetVendorEventUserCategoryModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorEventUserCategoryModel.fromJson(item),
                    )
                    .toList(),
          );
          pagingController.appendPage(newData, nextPageKey);
        }
      } else {
        pagingController.error = "No Data Found";
      }
    } else {
      pagingController.error = res["message"][0].toString();
    }
  }

  fetchgetUserUpcomingEventPaginationData(
      {required BuildContext context, required int pageKey}) async {
    // upcomingEventLoader.value = true;
    try {
      final res = await userRepo.getUserUpcomingApi(
          context: context, page: pageKey, limit: pageSize, status: "paid");
      if (res != null && res['data'] != null) {
        final newItems = res["data"];
        if (newItems.isNotEmpty) {
          if (newItems["results"].length > 0) {
            final isLastPage = newItems['links']['hasNextPage'] == false;
            if (isLastPage) {
              List<GetVendorEventUserCategoryModel> newData = List.from(
                res['data']?.isEmpty
                    ? []
                    : res['data']['results']
                        .map(
                          (item) =>
                              GetVendorEventUserCategoryModel.fromJson(item),
                        )
                        .toList(),
              );
              pagingController.appendLastPage(newData);
            } else {
              final nextPageKey = pageKey + 1;
              List<GetVendorEventUserCategoryModel> newData = List.from(
                res['data']?.isEmpty
                    ? []
                    : res['data']['results']
                        .map(
                          (item) =>
                              GetVendorEventUserCategoryModel.fromJson(item),
                        )
                        .toList(),
              );
              pagingController.appendPage(newData, nextPageKey);
            }
          } else {
            pagingController.error = "No Data Found";
          }
        } else {
          unpaidEventPagingController.error = "No Data Found";
        }
      } else {
        pagingController.error = res["message"][0].toString();
      }
    } catch (e) {
      pagingController.error = "No Data Found";
    }
  }

  fetchgetUserUnpaidEventPaginationData(
      {required BuildContext context, required int pageKey}) async {
    // upcomingEventLoader.value = true;
    try {
      final res = await userRepo.getUserUnPaidUpcomingApi(
          context: context, page: pageKey, limit: pageSize, status: "unpaid");
      if (res != null && res['data'] != null) {
        final newItems = res["data"];
        if (newItems.isNotEmpty) {
          if (newItems["results"].length > 0) {
            final isLastPage = newItems['links']['hasNextPage'] == false;
            if (isLastPage) {
              List<GetVendorEventUserCategoryModel> newData = List.from(
                res['data']?.isEmpty
                    ? []
                    : res['data']['results']
                        .map(
                          (item) =>
                              GetVendorEventUserCategoryModel.fromJson(item),
                        )
                        .toList(),
              );
              unpaidEventPagingController.appendLastPage(newData);
            } else {
              final nextPageKey = pageKey + 1;
              List<GetVendorEventUserCategoryModel> newData = List.from(
                res['data']?.isEmpty
                    ? []
                    : res['data']['results']
                        .map(
                          (item) =>
                              GetVendorEventUserCategoryModel.fromJson(item),
                        )
                        .toList(),
              );
              unpaidEventPagingController.appendPage(newData, nextPageKey);
            }
          } else {
            unpaidEventPagingController.error = "No Data Found";
          }
        } else {
          unpaidEventPagingController.error = "No Data Found";
        }
      } else {
        unpaidEventPagingController.error = res["message"][0].toString();
      }
    } catch (e) {
      unpaidEventPagingController.error = "No Data Found";
    }
  }

  getUserCategoryWiseData(
      {required BuildContext context, var categorydata}) async {
    usersEventLoader.value = true;
    final body = {
      'category': categorydata,
    };
    final res =
        await userRepo.getEventCategoriesApi(context: context, body: body);
    if (res != null && res['data'] != null) {
      usersEventLoader.value = false;
      saveCategoriesData(
        data: List.from(
          res['data']?.isEmpty
              ? []
              : res['data']['results']
                  .map(
                    (item) => GetVendorEventUserCategoryModel.fromJson(item),
                  )
                  .toList(),
        ),
      );
    } else {
      usersEventLoader.value = false;
    }
  }

  getUserEvetsByOtherCategory(
      {required BuildContext context, required int pageKey}) async {
    final res = await userRepo.getOtherEvent(
        context: context, page: pageKey, limit: pageSize);
    if (res != null && res['data'] != null) {
      final newItems = res["data"];
      if (newItems.length > 0) {
        final isLastPage = newItems['links']['hasNextPage'] == false;
        if (isLastPage) {
          List<GetVendorEventUserCategoryModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorEventUserCategoryModel.fromJson(item),
                    )
                    .toList(),
          );
          otherEventsPagingController.appendLastPage(newData);
        } else {
          final nextPageKey = pageKey + 1;
          List<GetVendorEventUserCategoryModel> newData = List.from(
            res['data']?.isEmpty
                ? []
                : res['data']['results']
                    .map(
                      (item) => GetVendorEventUserCategoryModel.fromJson(item),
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

  getUserUpcomingEvent({required BuildContext context}) async {
    upcomingEventLoader.value = true;

    final res = await userRepo.getUserUpcomingApi(
      context: context,
    );
    if (res != null && res['data'] != null) {
      upcomingEventLoader.value = false;
      saveUpcomingEventData(
        data: List.from(
          res['data']?.isEmpty
              ? []
              : res['data']['results']
                  .map(
                    (item) => GetVendorEventUserCategoryModel.fromJson(item),
                  )
                  .toList(),
        ),
      );
    } else {
      upcomingEventLoader.value = false;
    }
  }

  getUserFavouriteEvent({required BuildContext context}) async {
    favouriteEventLoader.value = true;

    final res = await userRepo.getFavouriteApi(
      context: context,
    );
    if (res != null && res['data'] != null) {
      favouriteEventLoader.value = false;

      savefavouriteEventData(
        data: List.from(
          res['data']?.isEmpty
              ? []
              : res['data']['results']
                  .map(
                    (item) => GetVendorEventUserCategoryModel.fromJson(item),
                  )
                  .toList(),
        ),
      );
    } else {
      favouriteEventLoader.value = false;
    }
  }

  getEventById({required String id}) async {
    usersEventLoader.value = true;
    final res = await userRepo.getEventById(
      id: id,
    );
    if (res["status"]) {
      singleEvent = GetVendorEventUserCategoryModel.fromJson(res['data']);
      Utils.snackBar("Event", res["message"].toString());
      usersEventLoader.value = false;
    } else {
      Utils.snackBar("Error", res["message"][0].toString());
      usersEventLoader.value = false;
    }
  }

  createFavouriteUpcomingEvent(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforUpcomingEvent.value = true;

    final res =
        await userRepo.createFavouriteEventApi(context: context, body: body);
    var newdata = getUpcomingUserEvent.value;
    if (res != null && res['data'] != null) {
      newdata[index].favourite = newdata[index].favourite == 0 ? 1 : 0;
      likeforUpcomingEvent.value = false;
      getUpcomingUserEvent.value = newdata;
    } else {
      likeforUpcomingEvent.value = false;
    }
  }

  removeFavouriteUpcomingEvent(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforUpcomingEvent.value = true;

    final res =
        await userRepo.removeFavouriteEventApi(context: context, body: body);
    var newdata = getUpcomingUserEvent.value;
    if (res != null && res['data'] != null) {
      newdata[index].favourite = newdata[index].favourite == 0 ? 1 : 0;
      likeforUpcomingEvent.value = false;
      getUpcomingUserEvent.value = newdata;
    } else {
      likeforUpcomingEvent.value = false;
    }
  }

  createFavouriteSuggestedEvent(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforSugesstedEvent.value = true;

    final res =
        await userRepo.createFavouriteEventApi(context: context, body: body);
    var newdata = getEventOfUser.value;
    // var searchdata = searchcontroller.getSearchList.value;
    if (res != null && res['data'] != null) {
      newdata[index].favourite = newdata[index].favourite == 0 ? 1 : 0;
      // searchdata[index].favourite = searchdata[index].favourite == 0 ? 1 : 0;
      likeforSugesstedEvent.value = false;
      getEventOfUser.value = newdata;
    } else {
      likeforSugesstedEvent.value = false;
    }
  }

  createFavouriteSuggestedEventpag(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforSugesstedEvent.value = true;

    final res =
        await userRepo.createFavouriteEventApi(context: context, body: body);
    var newdata = pagingController.itemList;
    if (res != null && res['data'] != null) {
      newdata![index].favourite = newdata[index].favourite == 0 ? 1 : 0;
      likeforSugesstedEvent.value = false;
      // getEventOfUser.value = newdata;
    } else {
      likeforSugesstedEvent.value = false;
    }
  }

  removeFavouriteSuggestedEvent(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforSugesstedEvent.value = true;
    final res =
        await userRepo.removeFavouriteEventApi(context: context, body: body);
    var newdata = getEventOfUser.value;
    // var searchdata = searchcontroller.getSearchList.value;
    if (res != null && res['data'] != null) {
      newdata[index].favourite = newdata[index].favourite == 0 ? 1 : 0;
      // searchdata[index].favourite = searchdata[index].favourite == 0 ? 1 : 0;
      likeforSugesstedEvent.value = false;
      getEventOfUser.value = newdata;
    } else {
      likeforSugesstedEvent.value = false;
    }
  }

  createfavouriteForSearchListApi(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforSearch.value = true;

    final res =
        await userRepo.createFavouriteEventApi(context: context, body: body);
    var searchdata = searchcontroller.getSearchList.value;
    if (res != null && res['data'] != null) {
      searchdata[index].favourite = searchdata[index].favourite == 0 ? 1 : 0;
      likeforSearch.value = false;
      searchcontroller.getSearchList.value = searchdata;
    } else {
      likeforSearch.value = false;
    }
  }

  removefavouriteForSearchListApi(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforSearch.value = true;
    final res =
        await userRepo.removeFavouriteEventApi(context: context, body: body);
    var searchdata = searchcontroller.getSearchList.value;

    if (res != null && res['data'] != null) {
      searchdata[index].favourite = searchdata[index].favourite == 0 ? 1 : 0;
      likeforSearch.value = false;
      searchcontroller.getSearchList.value = searchdata;
    } else {
      likeforSearch.value = false;
    }
  }

  removeFavouriteSuggestedEventpag(
      {required BuildContext context, var eventid, var index}) async {
    currentindex.value = index;
    final body = {
      'sourceId': eventid,
    };
    likeforSugesstedEvent.value = true;

    final res =
        await userRepo.removeFavouriteEventApi(context: context, body: body);
    var newdata = pagingController.itemList;
    if (res != null && res['data'] != null) {
      newdata![index].favourite = newdata[index].favourite == 0 ? 1 : 0;
      likeforSugesstedEvent.value = false;
    } else {
      likeforSugesstedEvent.value = false;
    }
  }

  getUserProfileApi({required BuildContext context}) async {
    profileLoader.value = true;

    final res = await userRepo.getUserProfileApi(context: context);
    if (res != null && res['data'] != null) {
      profileLoader.value = false;
      addressstore.value = await lc.getAddressFromLatLong(
        lat: double.parse(
          res['data']['latitude'],
        ),
        long: double.parse(
          res['data']['longitude'],
        ),
      );
      saveUserProfileData(
        data: UserProfileModel.fromJson(
          res['data'],
        ),
      );
    } else {
      profileLoader.value = false;
    }
  }
}
