import 'package:flutter/material.dart';
import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';
import 'package:gopokoloko/utils/utils.dart';

class UserRepository {
  final _network = NetworkApiService();

  Future<dynamic> getEventCategoriesApi(
      {required BuildContext context,
      var body,
      int page = 1,
      limit = 5}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url:
            '${AppUrl.getVendorCategoriesEventOfUser}?page=$page&perPage=$limit',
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

  Future<dynamic> getUserUpcomingApi(
      {required BuildContext context, int page = 1, limit = 5, status}) async {
    try {
      final res = await _network.getApi(
        url:
            '${AppUrl.getUpcomingEventUser}?page=$page&perPage=$limit&status=$status',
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

  Future<dynamic> getUserUnPaidUpcomingApi(
      {required BuildContext context, int page = 1, limit = 5, status}) async {
    try {
      final res = await _network.getApi(
        url:
            '${AppUrl.getUpcomingEventUser}?page=$page&perPage=$limit&status=$status',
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

  Future<dynamic> getFavouriteApi({
    required BuildContext context,
  }) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getfvouriteEvent,
        context: context,
        showSnackbar: true,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getEventById({
    required String id,
  }) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.getEventById}?event_id=$id',
      sendHeaders: true,
    );

    return res;
  }

  Future<dynamic> purchaseTicketFromUserApi(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.purchaseTicket,
        context: context,
        showSnackbar: true,
        showLoader: false,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> holdTicketFromUserApi(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.holdTicket,
        context: context,
        showSnackbar: false,
        showLoader: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getPurchaseTicketApi(
      {required BuildContext context, int page = 1, limit = 100}) async {
    try {
      final res = await _network.getApi(
        url: '${AppUrl.getPurchaseTicket}?page=$page&perPage=$limit',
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

  Future<dynamic> createFavouriteEventApi(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.createFavouriteEvent,
        context: context,
        showSnackbar: true,
        showLoader: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> removeFavouriteEventApi(
      {required BuildContext context, var body}) async {
    try {
      final res = await _network.postApi(
        body: body,
        url: AppUrl.removeFavouriteEvent,
        context: context,
        showSnackbar: true,
        showLoader: false,
        sendHeaders: true,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getUserProfileApi({required BuildContext context}) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getUserProfile,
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

  Future<dynamic> connectStripeAccout() async {
    try {
      final res = await _network.getSimpleApi(
        url: AppUrl.checkAccountStatus,
        sendHeaders: true,
      );

      return res;
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> createMemories(
      {required BuildContext context, required file}) async {
    try {
      final res = await _network.createMemory(
        url: AppUrl.createMemory,
        context: context,
        fileKey: 'media',
        showSnackbar: false,
        file: file,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> getMemoriesList({required BuildContext context}) async {
    try {
      final res = await _network.getApi(
        url: AppUrl.getMemoriesList,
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

  Future<dynamic> deleteMemoriesList(
      {required BuildContext context, required int id}) async {
    try {
      final res = await _network.deleteApi(
        url: '${AppUrl.deleteMemoriesList}/$id',
        context: context,
        showSnackbar: false,
      );
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> searchApiUser(
      {required BuildContext context, required var body}) async {
    try {
      final res = await _network.postApi(
          url: AppUrl.searchForuser,
          context: context,
          showSnackbar: false,
          sendHeaders: true,
          showLoader: true,
          body: body);
      if (res != null) {
        return res;
      }
    } catch (e) {
      Utils.snackBar('Error', '$e');
    }
  }

  Future<dynamic> searchFilter(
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

  Future<dynamic> deleteAccount(
      {required BuildContext context, required var body}) async {
    try {
      final res = await _network.postApi(
          url: AppUrl.deleteaccountuservendor,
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

  Future<dynamic> notificationToggle() async {
    final res = await _network.getSimpleApi(
        url: AppUrl.notificationToggle, sendHeaders: true);
    return res;
  }
}
