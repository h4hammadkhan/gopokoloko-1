import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/notification_model.dart';
import 'package:gopokoloko/repository/notification_repository.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class NotificationController extends GetxController {
  final notiRepo = NotificationRepository();

  RxBool loading = false.obs;

  static const pageSize = 10;
  PagingController<int, NotificatioModel> pagingController =
      PagingController(firstPageKey: 1);

  fetchNotification({required int pageKey}) async {
    notiRepo.getAllNotification(page: pageKey, limit: pageSize).then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<NotificatioModel> newData = List.from(
              res['data']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => NotificatioModel.fromJson(item),
                      )
                      .toList(),
            );
            pagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<NotificatioModel> newData = List.from(
              res['data']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => NotificatioModel.fromJson(item),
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
    }).onError((error, stackTrace) {
      pagingController.error = "Error while fetching tickets";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }
}
