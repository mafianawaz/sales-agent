import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/services/urls.dart';
import 'package:twilio_voice/twilio_voice.dart';
import 'package:dio/dio.dart';

class TwilioController extends GetxController {
  final phoneController = TextEditingController();
  final isReadyToCall = false.obs;
  final isCalling = false.obs;

  @override
  void onInit() {
    super.onInit();
    initTwilio();

    TwilioVoice.instance.callEventsListener.listen((event) {
      debugPrint('📞 Call Event: $event');

      if (event == CallEvent.callEnded || event == CallEvent.declined) {
        isCalling.value = false;
        clearNumber();
      }
    });
  }

  // Future<void> initTwilio() async {
  //   try {
  //     final token = await getAccessTokenFromServer();
  //
  //     await TwilioVoice.instance.setTokens(accessToken: token, deviceToken: '');
  //     final registered = await TwilioVoice.instance.registerClient('flutter_user', 'flutter_user');
  //     final phoneAccountResult = await TwilioVoice.instance.registerPhoneAccount();
  //
  //     await TwilioVoice.instance.openPhoneAccountSettings();
  //
  //     await Future.delayed(Duration(seconds: 2));
  //     isReadyToCall.value = registered! && phoneAccountResult == true;
  //   } catch (e) {
  //     debugPrint('❌ Init failed: $e');
  //   }
  // }
  Future<void> initTwilio() async {
    try {
      final token = await getAccessTokenFromServer();

      await TwilioVoice.instance.setTokens(accessToken: token, deviceToken: '');

      final registered = await TwilioVoice.instance.registerClient('flutter_user', 'flutter_user');

      final phoneAccountResult = await TwilioVoice.instance.registerPhoneAccount();

      final isEnabled = await TwilioVoice.instance.isPhoneAccountEnabled();
      debugPrint('📞 PhoneAccount enabled: $isEnabled');

      // 🚀 Only open settings if not already enabled
      if (!isEnabled) {
        await TwilioVoice.instance.openPhoneAccountSettings();
      }

      await Future.delayed(Duration(seconds: 2));
      isReadyToCall.value = registered! && phoneAccountResult == true && isEnabled;
    } catch (e) {
      debugPrint('❌ Twilio init failed: $e');
    }
  }

  Future<String> getAccessTokenFromServer() async {
    final response = await Dio().get('$baseUrl/temp/token/');
    return response.data['token'];
  }

  void makeCall() async {
    final number = phoneController.text.trim();
    if (number.isEmpty || !number.startsWith('+')) {
      Get.snackbar('Invalid', 'Use international format like +92...',
      backgroundColor: Colors.red.shade50);
      return;
    }

    try {
      isCalling.value = true;
      await TwilioVoice.instance.call.place(
        from: '+17345085230',
        to: number,
        extraOptions: {
          'From': '+17345085230',
          'To': number,
        },
      );
    } catch (e) {
      Get.snackbar('Error', 'Call failed: $e');
    }
  }

  void hangUp() {
    TwilioVoice.instance.call.hangUp();
    isCalling.value = false;
  }

  void addDigit(String digit) {
    phoneController.text += digit;
    update();
  }

  void removeLastDigit() {
    if (phoneController.text.isNotEmpty) {
      phoneController.text =
          phoneController.text.substring(0, phoneController.text.length - 1);
      update();
    }
  }

  void clearNumber() {
    phoneController.clear();
    update();
  }

  @override
  void onClose() {
    phoneController.dispose();
    super.onClose();
  }
}
