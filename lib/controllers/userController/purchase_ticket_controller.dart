// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:gopokoloko/controllers/userController/get_user_event_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/screens/User%20Flow/user_bottomnavber.dart';
import 'package:gopokoloko/models/userFlowModels/ticket_purchase_model.dart';
import 'package:gopokoloko/repository/user_repository.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class PurchaseTicketController extends GetxController {
  final userRepo = UserRepository();
  final getevent = Get.put(GetEventUserOfVendor());
  RxBool showLoaderTicket = false.obs;
  RxBool getPurchaseLoaderTicket = false.obs;
  RxList<PurchaseTicketModel> getBoughtTicket = <PurchaseTicketModel>[].obs;

  TextEditingController noTickets = TextEditingController();
  static const pageSize = 5;

  late PagingController<int, PurchaseTicketModel> pagingController;

  getSavePurchaseTicket({required List<PurchaseTicketModel> data}) {
    getBoughtTicket.clear();
    getBoughtTicket.value = data;
  }

  Future purchaseTicketApi({
    required BuildContext context,
    var eventid,
    amount,
    currency,
    intentId,
    eventName,
    bookingId,
  }) async {
    try {
      if (noTickets.text.isEmpty) {
        throw Exception("Please enter the number of tickets.");
      }

      int ticketCount = int.parse(noTickets.text);

      if (ticketCount <= 0) {
        throw Exception("Number of tickets must be greater than zero.");
      }

      showLoaderTicket.value = true;

      final body = {
        'count': ticketCount,
        'source_id': eventid,
        "amount": amount,
        "currency": currency,
        "paymentIntentId": intentId,
        "booking_id": bookingId,
      };

      final res = await userRepo.purchaseTicketFromUserApi(
          context: context, body: body);
      showLoaderTicket.value = false;

      if (res != null && res['data'] != null) {
        log(res.toString());
        final bottomController = Get.put(SocialBottomBar());

        bottomController.itemSelect(0);
        Get.offAll(() => const UserBottomNavBar());
        getevent.getUserUpcomingEvent(context: context);

        Get.defaultDialog(
          title: "",
          titlePadding: EdgeInsets.zero,
          content: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Payment Success",
                style: TextStyle(
                  color: Color.fromARGB(255, 163, 0, 0),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 8.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  textAlign: TextAlign.center,
                  "You have purchased ticket for $eventName Event",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: 10.h),
            ],
          ),
        );
      } else {
        showLoaderTicket.value = false;
      }
    } catch (e) {
      showLoaderTicket.value = false;
      Get.snackbar(
        "Error",
        e.toString().replaceAll("Exception: ", ""),
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  Future<dynamic> holdTicketApi(
      {required BuildContext context, var eventid}) async {
    try {
      if (noTickets.text.isEmpty) {
        throw Exception("Please enter the number of tickets.");
      }

      int ticketCount = int.parse(noTickets.text);

      if (ticketCount <= 0) {
        throw Exception("Number of tickets must be greater than zero.");
      }

      showLoaderTicket.value = true;

      final body = {
        'count': ticketCount,
        'source_id': eventid,
      };

      final res =
          await userRepo.holdTicketFromUserApi(context: context, body: body);
      showLoaderTicket.value = false;

      if (res != null && res['data'] != null) {
        Get.snackbar(
          'Booking',
          "Ticket(s) booked successfully, please proceed to pay to confirm partcipation",
          colorText: Colors.black,
          backgroundColor: Colors.white,
        );

        return {
          "bookingid": res["data"]["bookTicket"]["id"].toString(),
          "paymentIntent": res["data"]["paymentIntent"].toString(),
        };
      } else {
        showLoaderTicket.value = false;
        Get.snackbar(
          "Error",
          res["message"][0],
          snackPosition: SnackPosition.TOP,
        );
        return null;
      }
    } catch (e) {
      showLoaderTicket.value = false;
      Get.snackbar(
        "Error",
        e.toString().replaceAll("Exception: ", ""),
        snackPosition: SnackPosition.TOP,
      );
      debugPrint(e.toString());
      return null;
    }
  }

  fetchUserTicketApiPagAPI(
      {required BuildContext context,
      var categorydata,
      required int pageKey}) async {
    getPurchaseLoaderTicket.value = true;
    final res = await userRepo.getPurchaseTicketApi(
        context: context, page: pageKey, limit: pageSize);
    if (res != null && res['data'] != null) {
      getPurchaseLoaderTicket.value = false;
      final newItems = res["data"];
      final isLastPage = newItems['links']['hasNextPage'] == false;
      if (isLastPage) {
        List<PurchaseTicketModel> newData = List.from(
          res['data']?.isEmpty
              ? []
              : res['data']['results']
                  .map(
                    (item) => PurchaseTicketModel.fromJson(item),
                  )
                  .toList(),
        );
        pagingController.appendLastPage(newData);
      } else {
        final nextPageKey = pageKey + 1;
        List<PurchaseTicketModel> newData = List.from(
          res['data']?.isEmpty
              ? []
              : res['data']['results']
                  .map(
                    (item) => PurchaseTicketModel.fromJson(item),
                  )
                  .toList(),
        );
        pagingController.appendPage(newData, nextPageKey);
      }
    }
  }

  getPurchaseTicket({required BuildContext context}) async {
    getPurchaseLoaderTicket.value = true;

    final res = await userRepo.getPurchaseTicketApi(
      context: context,
    );
    if (res != null && res['data'] != null) {
      getPurchaseLoaderTicket.value = false;
      getSavePurchaseTicket(
        data: List.from(
          res['data']['results']
              .map(
                (item) => PurchaseTicketModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      getPurchaseLoaderTicket.value = false;
    }
  }
}
