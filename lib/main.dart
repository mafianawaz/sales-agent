import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:sales_agent/src/general_controllers/general_controller.dart';
import 'package:sales_agent/src/modules/auth/view.dart';
import 'package:sales_agent/src/services/urls.dart';
import 'package:sales_agent/src/utils/theme.dart';
import 'package:twilio_voice/twilio_voice.dart';


void main() async{
  Get.put(GeneralController());
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'AI Sales Agent',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: ThemeCollection.lightTheme,
      home: LoginView(),
    );
  }
}




class TwilioCallExample extends StatefulWidget {
  @override
  _TwilioCallExampleState createState() => _TwilioCallExampleState();
}

class _TwilioCallExampleState extends State<TwilioCallExample> {
  final _phoneController = TextEditingController(); // Replace with test number
  bool _isReadyToCall = false;

  @override
  void initState() {
    super.initState();
    _initTwilio();
  }

  Future<void> _initTwilio() async {
    debugPrint('🔐 Fetching access token...');
    final token = await _getAccessTokenFromServer();

    await TwilioVoice.instance.setTokens(accessToken: token, deviceToken: '');
    final registered = await TwilioVoice.instance.registerClient('flutter_user', 'flutter_user');
    debugPrint('✅ Twilio client registered: $registered');

    final phoneAccountResult = await TwilioVoice.instance.registerPhoneAccount();
    debugPrint('✅ PhoneAccount registered: $phoneAccountResult');

    // ✨ Prompt the user to enable it (important step!)
    await TwilioVoice.instance.openPhoneAccountSettings();

    await Future.delayed(Duration(seconds: 5));
    setState(() => _isReadyToCall = registered! && phoneAccountResult == true);
  }


  Future<String> _getAccessTokenFromServer() async {

    final response = await Dio().get('$baseUrl/temp/token/');
    return response.data['token'];
  }

  void _makeCall() async {
    if (!_isReadyToCall) {
      debugPrint('❌ Not ready to place a call');
      return;
    }

    final toNumber = _phoneController.text.trim();
    if (toNumber.isEmpty) {
      debugPrint('⚠️ Enter a number');
      return;
    }

    if (toNumber.startsWith('03')) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('⚠️ Please use international format, e.g., +92...'),
        backgroundColor: Colors.orange,
      ));
      return;
    }

    const fromNumber = '+17345085230'; // Your Twilio number

    try {
      debugPrint('📞 Making new call...');
      await TwilioVoice.instance.call.place(
        from: fromNumber,
        to: toNumber,
        extraOptions: {
          'From': fromNumber,
          'To': toNumber,
        },
      );
    } catch (e) {
      debugPrint('❌ Call failed: $e');
    }
  }



  void _hangUp() {
    TwilioVoice.instance.call.hangUp();
    debugPrint('📴 Call ended');
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Twilio Dialer')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            SizedBox(height: 20),

            // ✅ Live number display
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _phoneController,
              builder: (context, value, _) {
                return Text(
                  value.text,
                  style: TextStyle(fontSize: 24, letterSpacing: 2),
                );
              },
            ),

            SizedBox(height: 20),

            // ✅ DialPad widget (updated below)
            DialPad(
              controller: _phoneController,
              onBackspace: () {
                if (_phoneController.text.isNotEmpty) {
                  setState(() {
                    _phoneController.text = _phoneController.text
                        .substring(0, _phoneController.text.length - 1);
                  });
                }
              },
              onClear: () {
                setState(() {
                  _phoneController.clear();
                });
              },
              onDigitPressed: (digit) {
                setState(() {
                  _phoneController.text += digit;
                });
              },
            ),

            SizedBox(height: 16),

            ElevatedButton.icon(
              onPressed: _isReadyToCall ? _makeCall : null,
              icon: Icon(Icons.phone),
              label: Text('Call'),
            ),
            ElevatedButton.icon(
              onPressed: _hangUp,
              icon: Icon(Icons.call_end),
              label: Text('Hang Up'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }


}


class DialPad extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onClear;
  final VoidCallback onBackspace;
  final Function(String) onDigitPressed;

  DialPad({
    required this.controller,
    required this.onClear,
    required this.onBackspace,
    required this.onDigitPressed,
  });

  final List<String> digits = ['1','2','3','4','5','6','7','8','9','+','0'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 25,
          runSpacing: 20,
          children: digits.map((digit) {
            return ElevatedButton(
              onPressed: () => onDigitPressed(digit),
              style: ElevatedButton.styleFrom(
                fixedSize: Size(80, 80),
                shape: CircleBorder(),
              ),
              child: Text(
                digit,
                style: TextStyle(fontSize: 24),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: onBackspace,
              icon: Icon(Icons.backspace),
              tooltip: 'Backspace',
              iconSize: 28,
            ),
            SizedBox(width: 20),
            IconButton(
              onPressed: onClear,
              icon: Icon(Icons.clear),
              tooltip: 'Clear All',
              iconSize: 28,
            ),
          ],
        )
      ],
    );
  }
}
