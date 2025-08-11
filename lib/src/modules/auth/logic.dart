import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sales_agent/src/widgets/custom_snack_bar.dart';
import '../../general_controllers/general_controller.dart';
import '../../services/post_service.dart';
import '../../services/urls.dart';
import '../../widgets/custom_nav_bar.dart';

class LoginLogic extends GetxController{

TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

GeneralController generalController = Get.find<GeneralController>();

final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
GlobalKey<FormState> get formKey => _formKey;

RxBool obscurePassword = true.obs;
var rememberMe = false.obs;

void rememberMeCheck(bool value) {
  rememberMe.value = value;
}

RxBool isLoading = false.obs;

void login() async {
  if (!(formKey.currentState!.validate())) return;
  isLoading.value = true;
  await postMethod(
    loginAgentURL,
    {
      "email": emailController.text.trim(),
      "password": passwordController.text.trim(),
    },
    userCreateHandle,
  );
  isLoading.value = false;
}


void userCreateHandle(bool responseCheck, Map<String, dynamic> response) {
  if (responseCheck) {
    final accessToken = response['access'];
    final refreshToken = response['refresh'];

    generalController.saveAuthTokens(accessToken, refreshToken);
    Get.to(() => CustomBottomNavBarView());
    return;
  }
  if (response['message'] != null) {
    showErrorSnackBar(subTitle: response['message']);
  }
}

}