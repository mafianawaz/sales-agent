import 'package:sales_agent/src/services/urls.dart';

import '../widgets/custom_snack_bar.dart';
import 'get_service.dart';

class CallService {
  static Future<void> getTwilioAccessToken(Function(String token) onTokenReady) async {
    await getMethod(twilioTokenURL,
      {},
          (success, response) {
        if (success && response['token'] != null) {
          onTokenReady(response['token']);
        } else {
          showErrorSnackBar(title: 'Token Error', subTitle: 'Failed to get Twilio token.');
        }
      },
    );
  }
}
