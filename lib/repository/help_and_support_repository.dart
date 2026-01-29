import 'package:gopokoloko/network/network_api_service.dart';
import 'package:gopokoloko/utils/appurls.dart';

class HelpAndSupportRepository {
  final _network = NetworkApiService();

  Future<dynamic> createTicket(body) async {
    final res = await _network.postSimpleApi(
      body: body,
      url: AppUrl.createTicket,
      sendHeaders: true,
    );
    return res;
  }

  Future<dynamic> getAbourAppContent() async {
    final res = await _network.getSimpleApi(
      url: AppUrl.aboutApp,
      sendHeaders: false,
    );
    return res;
  }

  Future<dynamic> getTermsAndConditionsContent() async {
    final res = await _network.getSimpleApi(
      url: AppUrl.termsAndService,
      sendHeaders: false,
    );
    return res;
  }

  Future<dynamic> getPrivacyAndPolicyContent() async {
    final res = await _network.getSimpleApi(
      url: AppUrl.privacyPolicy,
      sendHeaders: true,
    );
    return res;
  }
}
