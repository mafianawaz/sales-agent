import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../services/post_service.dart';
import '../../../services/urls.dart';
import '../../../widgets/custom_snack_bar.dart';
import '../OTP/view.dart';

class ForgotPasswordLogic extends GetxController{

  TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  GlobalKey<FormState> get formKey => _formKey;

  RxBool isLoading = false.obs;

  void forgotPassword() {
    if (!(_formKey.currentState!.validate())) return;
    isLoading.value = true;
    postMethod(sendOTPURL, {
      "email": emailController.text.trim(),
    }, (bool responseCheck, Map<String, dynamic> response) {
      isLoading.value = false;
      if (responseCheck) {
        Get.to(()=> VerifyOTPView());
        return;
      }
      if (response['message'] != null) {
        showErrorSnackBar(subTitle: response['message']);
      }
    });
  }
}