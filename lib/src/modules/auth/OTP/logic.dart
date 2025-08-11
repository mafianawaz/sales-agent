import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../services/post_service.dart';
import '../../../services/urls.dart';
import '../../../widgets/custom_snack_bar.dart';
import '../forgort_password/logic.dart';
import '../reset_password/view.dart';

class VerifyOTPLogic extends GetxController{
  ForgotPasswordLogic forgotPasswordLogic =   Get.find<ForgotPasswordLogic>();
  String otpCode = '';
  RxBool isLoading = false.obs;

  void verifyOTP() async{
    FocusManager.instance.primaryFocus?.unfocus();

    if (otpCode.isEmpty) {
      showErrorSnackBar(subTitle: 'Enter the verification code');
      return;
    }
    isLoading.value = true;
    await  postMethod(verifyOTPURL, {
      'email': forgotPasswordLogic.emailController.text,
      "otp": otpCode
    }, (bool responseCheck, Map<String, dynamic> response) {
      isLoading.value = false;
      if (responseCheck) {
        Get.to(()=> ResetPasswordView());
        return;
      }
      if (response['message']!=null) {
        showErrorSnackBar(subTitle: response['message']);
      }
    });
  }
}