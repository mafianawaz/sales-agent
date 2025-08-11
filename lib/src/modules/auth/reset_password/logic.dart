import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/modules/auth/OTP/logic.dart';
import '../../../services/post_service.dart';
import '../../../services/urls.dart';
import '../../../widgets/custom_snack_bar.dart';
import '../forgort_password/logic.dart';
import '../reset_success/view.dart';


class ResetPasswordLogic extends GetxController {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  RxBool obscurePassword = true.obs;
  RxBool obscureConfirmPassword = true.obs;
  RxBool isLoading = false.obs;

  RxBool hasMinLength = false.obs;
  RxBool hasSpecialChar = false.obs;
  RxBool passwordsMatch = false.obs;
  RxBool showValidation = false.obs;

  ForgotPasswordLogic forgotPasswordLogic =   Get.find<ForgotPasswordLogic>();
  VerifyOTPLogic verifyOTPLogic =   Get.find<VerifyOTPLogic>();

  @override
  void onInit() {
    super.onInit();

    passwordController.addListener(_validatePasswords);
    confirmPasswordController.addListener(_validatePasswords);
  }

  void _validatePasswords() {
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    hasMinLength.value = password.length >= 8;
    hasSpecialChar.value = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(password);
    passwordsMatch.value = password == confirmPassword && password.isNotEmpty;

    showValidation.value = password.isNotEmpty || confirmPassword.isNotEmpty;
  }

  resetPassword() async{
    isLoading.value = true;
    await  postMethod(resetPasswordURL,
        {
          "email": forgotPasswordLogic.emailController.text,
          "otp": verifyOTPLogic.otpCode,
          "new_password": confirmPasswordController.text
        },
        updatePasswordHandle);
    isLoading.value = false;
  }
  updatePasswordHandle(bool responseCheck, Map<String, dynamic> response) {
    if (responseCheck) {
      Get.to(()=> ResetPasswordSuccessView());
      showSnackBar(subTitle: "Password reset successfully");
      return;
    }
    if (response['message']!=null) {
      showErrorSnackBar(subTitle: '${response['message']}');
    }
  }
}
