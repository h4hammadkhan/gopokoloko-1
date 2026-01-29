// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/controllers/chatcontroller/chat_controller.dart';
import 'package:gopokoloko/models/blocked_users_model.dart';
import 'package:gopokoloko/repository/block_repository.dart';
import 'package:gopokoloko/utils/constants.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class BlockController extends GetxController {
  final blockRepo = BlockRepository();
  final cc = Get.put(ChatController());
  RxBool loading = false.obs;
  static const pageSize = 10;

  // controlle for the reported Events
  PagingController<int, BlockedUserModel> blockPagingController =
      PagingController(firstPageKey: 1);

  PagingController<int, BlockedUserModel> searchBlockedPagingController =
      PagingController(firstPageKey: 1);

  final TextEditingController searchEditingController = TextEditingController();

  bool searchEnable = false;

  void updateSearchEnableValue(bool value) {
    searchEnable = value;
    update();
  }

  // fetchRepotedEvent(int pageKey) async {
  //   blockRepo.getAllRepotedEvent(page: pageKey, limit: pageSize).then((res) {
  //     if (res["status"]) {
  //       final newItems = res["data"];
  //       if (newItems.length > 0) {
  //         final isLastPage = newItems['links']['hasNextPage'] == false;
  //         if (isLastPage) {
  //           List<ReportedEventModel> newData = List.from(
  //             res['data']['results']?.isEmpty
  //                 ? []
  //                 : res['data']['results']
  //                     .map((item) => ReportedEventModel.fromJson(item))
  //                     .toList(),
  //           );
  //           reportPagingController.appendLastPage(newData);
  //         } else {
  //           final nextPageKey = pageKey + 1;
  //           List<ReportedEventModel> newData = List.from(
  //             res['data']['results']?.isEmpty
  //                 ? []
  //                 : res['data']['results']
  //                     .map(
  //                       (item) => ReportedEventModel.fromJson(item),
  //                     )
  //                     .toList(),
  //           );
  //           reportPagingController.appendPage(newData, nextPageKey);
  //         }
  //       } else {
  //         reportPagingController.error = "No Data Found";
  //       }
  //     } else {
  //       reportPagingController.error = res["message"][0].toString();
  //     }
  //   }).onError((error, stackTrace) {
  //     reportPagingController.error = "Error while processing";
  //     debugPrint(error.toString());
  //     debugPrint(stackTrace.toString());
  //   });
  // }

  blockVendor(context, String vendorId) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return SpinKitFadingCircle(
          color: themeColor,
        );
      },
    );
    final body = {"block_to": vendorId};
    blockRepo.blockVendor(body).then((res) {
      if (res["status"]) {
        Utils.snackBar("Block", res["message"]);
        cc.getChatListApi(context: context);
        Get.close(2);
      } else {
        Utils.snackBar("Block", res["message"][0]);
        Get.close(1);
      }
    }).onError((error, stackTrace) {
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  unblockVendor(String vendorId, {int? index, BuildContext? context}) async {
    if (index != null) {
      blockPagingController.itemList?[index].loading.value = true;
    } else {
      showDialog(
        context: context!,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return SpinKitFadingCircle(
            color: themeColor,
          );
        },
      );
    }

    final body = {"block_to": vendorId};
    blockRepo.unblockVendor(body).then((res) {
      if (res["status"]) {
        Utils.snackBar("Block", res["message"]);
        if (index != null) {
          blockPagingController.itemList?.removeAt(index);
          update();
        } else {
          if (context!.mounted) {
            cc.getChatListApi(context: context);
          }
          Get.close(2);
        }
      } else {
        if (index != null) {
          blockPagingController.itemList?[index].loading.value = false;
        } else {
          Get.close(1);
        }
        Utils.snackBar("Block", res["message"]);
      }
    }).onError((error, stackTrace) {
      if (index != null) {
        blockPagingController.itemList?[index].loading.value = false;
      } else {
        Get.close(1);
      }
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  fetchBlockedVendors(int pageKey) async {
    blockRepo.getAllBlockedVendors(page: pageKey, limit: pageSize).then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<BlockedUserModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map((item) => BlockedUserModel.fromJson(item))
                      .toList(),
            );
            blockPagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<BlockedUserModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => BlockedUserModel.fromJson(item),
                      )
                      .toList(),
            );
            blockPagingController.appendPage(newData, nextPageKey);
          }
        } else {
          blockPagingController.error = "No Data Found";
        }
      } else {
        blockPagingController.error = res["message"][0].toString();
      }
    }).onError((error, stackTrace) {
      blockPagingController.error = "Error while processing";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  searchBlockedVendorsByName(int pageKey) async {
    blockRepo
        .searchBlockedVendorsByName(
            name: searchEditingController.text, page: pageKey, limit: pageSize)
        .then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<BlockedUserModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map((item) => BlockedUserModel.fromJson(item))
                      .toList(),
            );
            searchBlockedPagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<BlockedUserModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => BlockedUserModel.fromJson(item),
                      )
                      .toList(),
            );
            searchBlockedPagingController.appendPage(newData, nextPageKey);
          }
        } else {
          searchBlockedPagingController.error = "No Data Found";
        }
      } else {
        searchBlockedPagingController.error = res["message"][0].toString();
      }
    }).onError((error, stackTrace) {
      searchBlockedPagingController.error = "Error while processing";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }
}
