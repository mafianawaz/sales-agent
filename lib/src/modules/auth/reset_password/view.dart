import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/auth/reset_password/logic.dart';
import 'package:sales_agent/src/utils/constants.dart';
import 'package:sales_agent/src/widgets/custom_button.dart';

import '../../../utils/strings.dart';
import '../../../widgets/back_to_login.dart';
import '../../../widgets/custom_text_form_field.dart';
import '../reset_success/view.dart';

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
    init: ResetPasswordLogic(),
    builder: (logic){
      return SafeArea(
        child: Scaffold(
          body: Padding(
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
                      child: Image.asset(updatePassword,color: Colors.black,),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Text('Set new Password', style: TextStyle(fontSize: 30,fontWeight: FontWeight.w700),),
                  SizedBox(height: 10,),
                  Text("Your new password must be different to previously used passwords.", style: TextStyle(fontSize: 16,color: Colors.grey),textAlign: TextAlign.center,),
                  SizedBox(height: 30,),
                  GetX<ResetPasswordLogic>(
                    initState: (_) {},
                    builder: (logic) {
                      return CustomInputTextField(
                        heading: 'Password',
                        obscureText: logic.obscurePassword.value,
                        controller: logic.passwordController,
                        onTogglePasswordStatus: () => logic.obscurePassword.toggle(),
                        validate: (value) {
                          if ((value ?? "").isEmpty) {
                            return ErrorStrings.passwordReq;
                          }
                          return null;
                        }, hintText: '',
                      );
                    },
                  ),
                  SizedBox(height: 10),
                  GetX<ResetPasswordLogic>(
                    initState: (_) {},
                    builder: (logic) {
                      return CustomInputTextField(
                        heading: 'Confirm Password',
                        controller: logic.confirmPasswordController,
                        obscureText: logic.obscureConfirmPassword.value,
                        onTogglePasswordStatus: () => logic.obscureConfirmPassword.toggle(),
                        validate: (value) {
                          if ((value ?? "").isEmpty) {
                            return ErrorStrings.passwordReq;
                          }
                          return null;
                        }, hintText: '',
                      );
                    },
                  ),
                  SizedBox(height: 20),

                // Show validations only if user starts typing
                  Obx(() {
                    if (logic.showValidation.value) {
                      return Column(
                        children: [
                          _validationRow("Must be at least 8 characters", logic.hasMinLength),
                          const SizedBox(height: 6),
                          _validationRow("Must contain one special character", logic.hasSpecialChar),
                          const SizedBox(height: 6),
                          _validationRow("Passwords must match", logic.passwordsMatch),
                        ],
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  }),
                  SizedBox(height: 20),
                  Obx(() {
                    return CustomButton(
                      text: 'Reset Password',
                      isLoading: logic.isLoading.value,
                      onPressed: logic.isLoading.value ? null : () {
                        logic.resetPassword();
                      },
                    );
                  }),
                  SizedBox(height: 10,),
                  GoBackToLogin(),
               ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

Widget _validationRow(String text, RxBool isValid) {
  return Obx(() => Row(
    children: [
      Icon(
        isValid.value ? Icons.check_circle : Icons.cancel,
        color: isValid.value ? Colors.green : Colors.red,
        size: 25,
      ),
      const SizedBox(width: 8),
      Text(
        text,
        style: TextStyle(
          color: isValid.value ? Colors.green : Colors.red,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
      ),
    ],
  ));
}
