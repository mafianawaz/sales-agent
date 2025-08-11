import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/widgets/back_to_login.dart';
import 'package:sales_agent/src/widgets/custom_button.dart';
import '../../../utils/constants.dart';
import 'logic.dart';

class ResetPasswordSuccessView extends StatelessWidget {
  const ResetPasswordSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
    init: ResetPasswordSuccessLogic(),
    builder: (logic){
      return SafeArea(
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: Column(
              children: [
                SizedBox(height: 50,),
                Center(
                  child: Container(
                    height: 55,
                    width: 55,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.asset(checkCircle,color: Colors.black,),
                  ),
                ),
                SizedBox(height: 20,),
                Text('Password reset', style: TextStyle(fontSize: 30,fontWeight: FontWeight.w700),),
                SizedBox(height: 10,),
                Text("Your password has been successfully reset.Click below to log in magically.", style: TextStyle(fontSize: 16,color: Colors.grey),textAlign: TextAlign.center,),
                SizedBox(height: 30,),
                Obx(() {
                  return CustomButton(
                    text: 'Continue',
                    isLoading: logic.isLoading.value,
                    onPressed: logic.isLoading.value ? null : () {
                      logic.loginAfterReset();
                    },
                  );
                }),
                SizedBox(height: 20,),
                GoBackToLogin(),
              ],
            ),
          ),
        ),
      );
    });
  }
}
