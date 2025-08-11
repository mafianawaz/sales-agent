import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/auth/forgort_password/logic.dart';
import 'package:sales_agent/src/widgets/back_to_login.dart';
import 'package:sales_agent/src/widgets/custom_button.dart';
import 'package:sales_agent/src/widgets/custom_text_form_field.dart';
import '../../../utils/constants.dart';
import '../../../utils/strings.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
    init: ForgotPasswordLogic(),
    builder: (logic){
      return SafeArea(
      child: Scaffold(
        body: Form(
          key: logic.formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15,horizontal: 15),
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
                  Text("No worries, we'll send you reset instructions.", style: TextStyle(fontSize: 16,color: Colors.grey),),
                  SizedBox(height: 30,),
                  CustomInputTextField(
                  heading: 'Email',
                  hintText: 'Enter Email',
                  controller: logic.emailController,
                    validate: (value) {
                      if ((value ?? "").isEmpty) {
                        return ErrorStrings.emailInvalid;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20,),
                  Obx(() {
                    return CustomButton(
                      text: 'Verify Email',
                      isLoading: logic.isLoading.value,
                      onPressed: logic.isLoading.value ? null : () {
                        logic.forgotPassword();
                      },
                    );
                  }),
                  SizedBox(height: 20,),
                  GoBackToLogin(),
                ],
              ),
            ),
          ),
        ),
      ));
    });
  }
}
