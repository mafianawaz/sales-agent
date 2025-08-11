import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/auth/forgort_password/view.dart';
import 'package:sales_agent/src/modules/auth/logic.dart';
import 'package:sales_agent/src/widgets/custom_button.dart';
import 'package:sales_agent/src/widgets/custom_text_form_field.dart';
import '../../utils/constants.dart';
import '../../utils/strings.dart';


class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
      init: LoginLogic(),
    builder: (logic){
      return Scaffold(
        body: Form(
          key: logic.formKey,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: 40,),
                    Center(child: Image.asset(logo,)),
                    SizedBox(height: 20,),
                    Text('Log in to your account', style: TextStyle(fontSize: 30,fontWeight: FontWeight.w700),),
                    SizedBox(height: 20,),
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
                    GetX<LoginLogic>(
                      initState: (_) {},
                      builder: (logic) {
                        return CustomInputTextField(
                          heading: 'Password',
                          hintText: 'Enter Password',
                          obscureText: logic.obscurePassword.value,
                          controller: logic.passwordController,
                          onTogglePasswordStatus: () => logic.obscurePassword.toggle(),
                          validate: (value) {
                            if ((value ?? "").isEmpty) {
                              return ErrorStrings.passwordReq;
                            }
                            return null;
                          },
                        );
                      },
                    ),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Obx((){
                              return Checkbox(
                                value: logic.rememberMe.value,
                                onChanged: (value) {
                                  logic.rememberMe.value = value ?? false;
                                },
                                activeColor: primaryColor,
                              );
                            }),
                            Text('Remember for 30 days', style: TextStyle(
                                fontSize: 14
                            ),),
                          ],
                        ),
                        TextButton(
                          onPressed: () {
                            Get.to(()=> ForgotPasswordView());
                          },
                          child:
                          Text('Forgot Password?',
                            style: TextStyle(
                                fontSize: 14,
                                color: primaryColor
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20,),
                    Obx(() {
                    return CustomButton(
                    text: 'Sign in',
                    isLoading: logic.isLoading.value,
                    onPressed: logic.isLoading.value ? null : () {
                      logic.login();
                    },
                  );
                }),

                ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}


