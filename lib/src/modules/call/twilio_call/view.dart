import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/widgets/center_appbar.dart';
import '../../../widgets/custom_dialpad.dart';
import 'logic.dart';


class DialerView extends StatelessWidget {
  final controller = Get.put(TwilioController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomCenterAppBar(title: 'Dialer'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: GetBuilder<TwilioController>(
          builder: (c) => Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Text(
                c.phoneController.text,
                style: TextStyle(fontSize: 26, letterSpacing: 2,),
              ),
              SizedBox(height: 30),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: DialPad(),
                ),
              ),
              SizedBox(height: 20),
              // Obx(() => ElevatedButton.icon(
              //   onPressed: c.isReadyToCall.value ? c.makeCall : null,
              //   icon: Icon(Icons.phone),
              //   label: Text('Call'),
              // )),
              // Obx(() => ElevatedButton.icon(
              //   onPressed: c.isCalling.value ? c.hangUp : null,
              //   icon: Icon(Icons.call_end),
              //   label: Text('Hang Up'),
              //   style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              // )),
            ],
          ),
        ),
      ),
    );
  }
}
