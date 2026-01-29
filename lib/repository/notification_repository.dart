import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';

class NotificationRepository {
  final _network = NetworkApiService();

  Future<dynamic> getAllNotification({int page = 1, limit = 5}) async {
    final res = await _network.getSimpleApi(
      url: '${AppUrl.getNotification}?page=$page&perPage=$limit',
      sendHeaders: true,
    );

    return res;
  }
}
