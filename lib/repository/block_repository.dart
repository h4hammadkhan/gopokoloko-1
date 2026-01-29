import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';

class BlockRepository {
  final _network = NetworkApiService();

  Future<dynamic> blockVendor(body) async {
    final res = await _network.postSimpleApi(
      body: body,
      url: AppUrl.blockVendor,
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> unblockVendor(body) async {
    final res = await _network.postSimpleApi(
      body: body,
      url: AppUrl.unblockVendor,
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> getAllBlockedVendors({int page = 1, limit = 10}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.getAllBlockedVendors}?page=$page&perPage=$limit',
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> searchBlockedVendorsByName(
      {String name = "", int page = 1, limit = 10}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.searchBlockedVendor}?name=$name&page=$page&perPage=$limit',
      sendHeaders: true,
    );
    return res;
  }
}
