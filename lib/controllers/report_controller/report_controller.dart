// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/reported_event_model.dart';
import 'package:gopokoloko/models/reported_users_model.dart';
import 'package:gopokoloko/repository/report_repository.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ReportController extends GetxController {
  final reportRepo = ReportRepository();
  final TextEditingController reasonController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController searchEditingController = TextEditingController();

  static const pageSize = 10;

  // controlle for the reported Events
  PagingController<int, ReportedEventModel> reportPagingController =
      PagingController(firstPageKey: 1);

  // controlle for the reported user/Vendor
  PagingController<int, ReportedUsersModel> repotredUserPagingController =
      PagingController(firstPageKey: 1);

  PagingController<int, ReportedUsersModel> searchRepotredUserPagingController =
      PagingController(firstPageKey: 1);

  bool searchEnable = false;

  void updateSearchEnableValue(bool value) {
    searchEnable = value;
    update();
  }

  RxBool reportLoading = false.obs;

  final List<String> reportReasons = [
    "Violation of Terms of Service",
    "Harassment or Bullying",
    "Inappropriate Content",
    "Fraud or Scamming",
    "Spam or Phishing",
    "Hate Speech or Discrimination",
    "Illegal Activities"
  ];

  fetchRepotedEvent(int pageKey) async {
    reportRepo.getAllRepotedEvent(page: pageKey, limit: pageSize).then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems.length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<ReportedEventModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map((item) => ReportedEventModel.fromJson(item))
                      .toList(),
            );
            reportPagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<ReportedEventModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ReportedEventModel.fromJson(item),
                      )
                      .toList(),
            );
            reportPagingController.appendPage(newData, nextPageKey);
          }
        } else {
          reportPagingController.error = "No Data Found";
        }
      } else {
        reportPagingController.error = res["message"][0].toString();
      }
    }).onError((error, stackTrace) {
      reportPagingController.error = "Error while processing";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  fetchRepotedUsers(int pageKey) async {
    reportRepo.getAllRepotedUsers(page: pageKey, limit: pageSize).then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<ReportedUsersModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map((item) => ReportedUsersModel.fromJson(item))
                      .toList(),
            );
            repotredUserPagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<ReportedUsersModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ReportedUsersModel.fromJson(item),
                      )
                      .toList(),
            );
            repotredUserPagingController.appendPage(newData, nextPageKey);
          }
        } else {
          repotredUserPagingController.error = "No Data Found";
        }
      } else {
        repotredUserPagingController.error = res["message"][0].toString();
      }
    }).onError((error, stackTrace) {
      repotredUserPagingController.error = "Error while processing";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  fetchRepotedVendors(int pageKey) async {
    reportRepo.getAllRepotedVendor(page: pageKey, limit: pageSize).then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<ReportedUsersModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map((item) => ReportedUsersModel.fromJson(item))
                      .toList(),
            );
            repotredUserPagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<ReportedUsersModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ReportedUsersModel.fromJson(item),
                      )
                      .toList(),
            );
            repotredUserPagingController.appendPage(newData, nextPageKey);
          }
        } else {
          repotredUserPagingController.error = "No Data Found";
        }
      } else {
        repotredUserPagingController.error = res["message"][0].toString();
      }
    }).onError((error, stackTrace) {
      repotredUserPagingController.error = "Error while processing";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  searchRepotedUsersOrVendorsByName(int pageKey) async {
    reportRepo
        .searchReportedVendorsByName(
            name: searchEditingController.text, page: pageKey, limit: pageSize)
        .then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<ReportedUsersModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map((item) => ReportedUsersModel.fromJson(item))
                      .toList(),
            );
            searchRepotredUserPagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<ReportedUsersModel> newData = List.from(
              res['data']['results']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ReportedUsersModel.fromJson(item),
                      )
                      .toList(),
            );
            searchRepotredUserPagingController.appendPage(newData, nextPageKey);
          }
        } else {
          searchRepotredUserPagingController.error = "No Data Found";
        }
      } else {
        searchRepotredUserPagingController.error = res["message"][0].toString();
      }
    }).onError((error, stackTrace) {
      searchRepotredUserPagingController.error = "Error while processing";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  reportEvent(String eventId, String vendorId) async {
    reportLoading.value = true;
    final body = {
      "reported_to": vendorId,
      "source_id": eventId,
      "type": "Event",
      "reason": reasonController.text,
      "description": descriptionController.text,
    };
    reportRepo.reportEvent(body).then((res) {
      if (res["status"]) {
        Utils.snackBar("Report Event", res["message"]);
        reportLoading.value = false;
        Get.close(2);
      } else {
        Utils.snackBar("Report Event", res["message"][0]);
        reportLoading.value = false;
      }
    }).onError((error, stackTrace) {
      reportLoading.value = false;
      debugPrint(error.toString());
    });
  }

  reportVendor(String eventId, String vendorId) async {
    reportLoading.value = true;
    final body = {
      "reported_to": vendorId,
      "source_id": eventId,
      "type": "Event",
      "reason": reasonController.text,
      "description": descriptionController.text,
    };
    reportRepo.reportEvent(body).then((res) {
      if (res["status"]) {
        Utils.snackBar("Report Event", res["message"]);
        reportLoading.value = false;
        Get.close(2);
      } else {
        Utils.snackBar("Report Event", res["message"][0]);
        reportLoading.value = false;
      }
    }).onError((error, stackTrace) {
      reportLoading.value = false;
      debugPrint(error.toString());
    });
  }

  reportUser(String userId, bool isVendor) async {
    reportLoading.value = true;
    final body = {
      "reported_to": userId,
      "type": isVendor ? "User" : "Vendor",
      "reason": reasonController.text,
      "description": descriptionController.text,
    };
    reportRepo.reportEvent(body).then((res) {
      if (res["status"]) {
        Utils.snackBar("Report Event", res["message"]);
        reportLoading.value = false;
        Get.close(2);
      } else {
        Utils.snackBar("Report Event", res["message"][0]);
        reportLoading.value = false;
      }
    }).onError((error, stackTrace) {
      reportLoading.value = false;
      debugPrint(error.toString());
    });
  }
}
