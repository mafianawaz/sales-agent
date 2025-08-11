import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:sales_agent/src/modules/auth/OTP/logic.dart';
import '../../../widgets/back_to_login.dart';
import '../../../widgets/custom_button.dart';
import '../../../utils/constants.dart';

class VerifyOTPView extends StatelessWidget {
  const VerifyOTPView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: VerifyOTPLogic(),
        builder: (logic){
          return SafeArea(
              child: Scaffold(
                body: Padding(
                  padding:  EdgeInsets.symmetric(vertical: 15,horizontal: 15),
                  child: SingleChildScrollView(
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
                            child: Image.asset(key,color: Colors.black,),
                          ),
                        ),
                        SizedBox(height: 20,),
                        Text('Forgot Password?', style: TextStyle(fontSize: 30,fontWeight: FontWeight.w700),),
                        SizedBox(height: 10,),
                        Text("We’ve sent OTP code to your email", style: TextStyle(fontSize: 16,color: Colors.grey),),
                        SizedBox(height: 30,),
                        OTPTextField(
                          length: 5,
                          width: MediaQuery.of(context).size.width,
                          fieldWidth: mQ.width * 0.13,
                          style: TextStyle(
                            fontSize: mQ.height * 0.02,
                          ),
                          textFieldAlignment: MainAxisAlignment.spaceAround,
                          fieldStyle: FieldStyle.box,
                          onChanged: (pin) {
                            print("Changed: $pin");
                            logic.otpCode = pin;
                          },
                        ),
                        SizedBox(height: 40,),
                        Obx(() {
                          return CustomButton(
                            text: 'Verify OTP',
                            isLoading: logic.isLoading.value,
                            onPressed: logic.isLoading.value ? null : () {
                              logic.verifyOTP();
                            },
                          );
                        }),
                        SizedBox(height: 20,),
                        GoBackToLogin(),
                      ],
                    ),
                  ),
                ),
              ));
        });
  }
}
