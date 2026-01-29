import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';

class ReportRepository {
  final _network = NetworkApiService();

  Future<dynamic> reportEvent(body) async {
    final res = await _network.postSimpleApi(
      body: body,
      url: AppUrl.reportUserOrEvent,
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> getAllRepotedEvent({int page = 1, limit = 10}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.getAllRepotedEvent}?page=$page&perPage=$limit',
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> getAllRepotedUsers({int page = 1, limit = 10}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.getAllRepotedUsers}?page=$page&perPage=$limit',
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> getAllRepotedVendor({int page = 1, limit = 10}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.getAllRepotedVendors}?page=$page&perPage=$limit',
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> searchReportedVendorsByName(
      {String name = "", int page = 1, limit = 10}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.searchReportVendor}?name=$name&page=$page&perPage=$limit',
      sendHeaders: true,
    );
    return res;
  }
}
