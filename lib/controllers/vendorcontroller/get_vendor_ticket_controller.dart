import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gopokoloko/models/vendormodels/vendor_get_ticket_models.dart';
import 'package:gopokoloko/models/vendormodels/vendor_ticket_detailed_model.dart';
import 'package:gopokoloko/repository/vendor_repository.dart';
import 'package:gopokoloko/utils/utils.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class GetVendorTicketController extends GetxController {
  final vendorrepo = VendorRepository();

  RxList<ModelForVendorGetTicket> getBoughtTicket =
      <ModelForVendorGetTicket>[].obs;

  RxList<VendorTicketDetailedModel> vendorticketdetailedlist =
      <VendorTicketDetailedModel>[].obs;
  RxList<VendorTicketDetailedModel> participantdetailedtickets =
      <VendorTicketDetailedModel>[].obs;

  VendorTicketDetailedModel singleBoughtTicket = VendorTicketDetailedModel();
  RxBool singleBoughtTicketLoader = true.obs;

  TextEditingController starttime = TextEditingController();
  TextEditingController endtime = TextEditingController();

  RxString startDateFormatted = "".obs;
  RxString endDateFormatted = "".obs;

  RxBool getTicket = false.obs;
  RxBool filterOnOff = false.obs;
  RxBool detailedticketloader = false.obs;
  RxBool participantloader = false.obs;
  RxBool secondScreen = false.obs;
  static const pageSize = 10;

  PagingController<int, ModelForVendorGetTicket> pagingController =
      PagingController(firstPageKey: 1);

  PagingController<int, ModelForVendorGetTicket> filterTicketsPagingController =
      PagingController(firstPageKey: 1);

  getSavePurchaseTicket({required List<ModelForVendorGetTicket> data}) {
    getBoughtTicket.clear();
    getBoughtTicket.value = data;
  }

  saveVendorTicketDetailed({required List<VendorTicketDetailedModel> data}) {
    vendorticketdetailedlist.clear();
    vendorticketdetailedlist.value = data;
  }

  saveParticipantTicketEach({required List<VendorTicketDetailedModel> data}) {
    participantdetailedtickets.clear();
    participantdetailedtickets.value = data;
  }

  getVendorTicketApiPag(
      {required BuildContext context, required int pageKey}) async {
    getTicket.value = true;
    final res = await vendorrepo.getTicketOfVendor(
      limit: pageSize,
      page: pageKey,
      context: context,
    );
    if (res["status"]) {
      getTicket.value = false;
      final newItems = res["data"];
      if (newItems.isNotEmpty) {
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<ModelForVendorGetTicket> newData = List.from(
              res['data']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ModelForVendorGetTicket.fromJson(item),
                      )
                      .toList(),
            );
            pagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<ModelForVendorGetTicket> newData = List.from(
              res['data']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ModelForVendorGetTicket.fromJson(item),
                      )
                      .toList(),
            );
            pagingController.appendPage(newData, nextPageKey);
          }
        } else {
          pagingController.error = "No Data Found";
        }
      } else {
        pagingController.error = "No Data Found";
      }
    } else {
      pagingController.error = res["message"][0].toString();
    }
  }

  getTicketFilterApi({required int pageKey}) async {
    filterOnOff.value = true;
    vendorrepo
        .getFilterOfTicket(
      startdate: startDateFormatted.value.toString(),
      enddate: endDateFormatted.value.toString(),
    )
        .then((res) {
      if (res["status"]) {
        final newItems = res["data"];
        if (newItems["results"].length > 0) {
          final isLastPage = newItems['links']['hasNextPage'] == false;
          if (isLastPage) {
            List<ModelForVendorGetTicket> newData = List.from(
              res['data']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ModelForVendorGetTicket.fromJson(item),
                      )
                      .toList(),
            );
            filterTicketsPagingController.appendLastPage(newData);
          } else {
            final nextPageKey = pageKey + 1;
            List<ModelForVendorGetTicket> newData = List.from(
              res['data']?.isEmpty
                  ? []
                  : res['data']['results']
                      .map(
                        (item) => ModelForVendorGetTicket.fromJson(item),
                      )
                      .toList(),
            );
            filterTicketsPagingController.appendPage(newData, nextPageKey);
          }
        } else {
          filterTicketsPagingController.error = "No Data Found";
        }
        starttime.clear();
        endtime.clear();
      } else {
        filterTicketsPagingController.error = res["message"][0].toString();
      }
    }).onError((error, stackTrace) {
      filterTicketsPagingController.error = "Error while fetching tickets";
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }

  vendorticketdetailApi({required BuildContext context, var ticketid}) async {
    detailedticketloader.value = true;
    final body = {
      'ticket_id': ticketid,
    };
    final res =
        await vendorrepo.vendorticketdetailed(context: context, body: body);

    if (res != null && res['data'] != null) {
      detailedticketloader.value = false;
      saveVendorTicketDetailed(
        data: List.from(
          res['data']['results']
              .map(
                (item) => VendorTicketDetailedModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      detailedticketloader.value = false;
    }
  }

  getParticipantUserById(
      {required BuildContext context, var participantid, var eventid}) async {
    participantloader.value = true;
    final body = {'participant_id': participantid, 'source_id': eventid};
    final res = await vendorrepo.eventParticipantsDetailTicket(
        context: context, body: body);

    if (res != null && res['data'] != null) {
      participantloader.value = false;
      saveParticipantTicketEach(
        data: List.from(
          res['data']['results']
              .map(
                (item) => VendorTicketDetailedModel.fromJson(item),
              )
              .toList(),
        ),
      );
    } else {
      participantloader.value = false;
    }
  }

  getPurchaseTicketByID(String ticketId) async {
    singleBoughtTicketLoader.value = true;

    Map data = {"ticket_id": ticketId};
    await vendorrepo.getPurchaseTicketByIdApi(body: data).then((res) {
      if (res["status"]) {
        singleBoughtTicket = VendorTicketDetailedModel.fromJson(res['data']);

        singleBoughtTicketLoader.value = false;
      } else {
        singleBoughtTicketLoader.value = false;
        Utils.snackBar("Error", res["message"][0]);
      }
    }).onError((error, stackTrace) {
      singleBoughtTicketLoader.value = false;
      debugPrint(error.toString());
      debugPrint(stackTrace.toString());
    });
  }
}
