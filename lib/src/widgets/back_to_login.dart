import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/auth/view.dart';
import '../utils/constants.dart';

class GoBackToLogin extends StatelessWidget {
  const GoBackToLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return  TextButton.icon(
      onPressed: () {
        Get.offAll(()=> LoginView());
      },
      icon: const Icon(Icons.arrow_back_rounded, color: Colors.black54,size: 30,),
      label:  Text(
        'Back to log in',
        style: TextStyle(color: Colors.black54,fontSize: mQ.height * 0.022,),
      ),
    )
    ;
  }
}
