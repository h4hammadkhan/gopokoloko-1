import 'package:flutter/material.dart';
import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/utils.dart';

class VendorRepository {
  final _network = NetworkApiService();

  Future<dynamic> createEventApi(
      {var body, required BuildContext context, dynamic multiplefile}) async {
    try {
      final res = await _network.eventApi(
        url: AppUrl.createEvent,
        context: context,
        body: body,
        multipleFile: multiplefile,
        fileKey: 'media',
        showSnackbar: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getPurchaseTicketByIdApi({required dynamic body}) async {
    final res = await _network.postSimpleApi(
      url: AppUrl.getPurchaseTicketById,
      body: body,
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> editEventApi(
      {var body, required BuildContext context, dynamic multiplefile}) async {
    try {
      final res = await _network.eventApi(
        url: AppUrl.editEvent,
        context: context,
        body: body,
        multipleFile: multiplefile,
        fileKey: 'media',
        showSnackbar: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getVendorEventApi({required BuildContext context}) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getVendorEvent,
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getAllVendorEventApi({int page = 1, limit = 5}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.getVendorEvent}?page=$page&perPage=$limit',
      sendHeaders: true,
    );

    return res;
  }

  Future<dynamic> getOtherEvent(
      {required BuildContext context, int page = 1, limit = 5}) async {
    try {
      final res = await _network.getApi(
        url: '${AppUrl.getUserOthersEvents}?page=$page&perPage=$limit',
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getCreateCategoryEventApi() async {
    try {
      final res = await _network.getSimpleApi(
        url: AppUrl.getCreateCategory,
        sendHeaders: true,
      );
      return res;
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getEventCategoriesApi(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.getVendorCategoriesEvent,
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getEventCategoriesByNameApi(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.getEventsCategoriesByName,
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getVendorProfile({required BuildContext context}) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getVendorProfile,
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getTicketOfVendor(
      {required BuildContext context, int page = 1, limit = 100}) async {
    try {
      final res = await _network.getApi(
        url: '${AppUrl.getTicketVendor}?page=$page&perPage=$limit',
        context: context,
        showSnackbar: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getFilterOfTicket({
    required String startdate,
    required String enddate,
  }) async {
    final res = await _network.getSimpleApi(
      url: "${AppUrl.getTicketVendor}?startDate=$startdate&endDate=$enddate",
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> vendorticketdetailed(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.vendorticketdetailed,
        context: context,
        showSnackbar: false,
        showLoader: false,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> eventParticipantsDetailTicket(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.participantticketdetailed,
        context: context,
        showSnackbar: false,
        showLoader: false,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> searchApiVendor(
      {required BuildContext context, required var body}) async {
    try {
      final res = await _network.postApi(
          url: AppUrl.searchForServices,
          context: context,
          showSnackbar: false,
          sendHeaders: true,
          body: body);
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> searchApiFilterVendor(
      {required BuildContext context, required var body}) async {
    try {
      final res = await _network.postApi(
          url: AppUrl.searchFilterUser,
          context: context,
          showSnackbar: true,
          sendHeaders: true,
          body: body);
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }
}
