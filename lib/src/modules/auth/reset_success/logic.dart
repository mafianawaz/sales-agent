import 'package:get/get.dart';
import 'package:sales_agent/src/general_controllers/general_controller.dart';
import 'package:sales_agent/src/modules/auth/reset_password/logic.dart';
import 'package:sales_agent/src/widgets/custom_nav_bar.dart';
import '../../../services/post_service.dart';
import '../../../services/urls.dart';
import '../../../widgets/custom_snack_bar.dart';

class ResetPasswordSuccessLogic extends GetxController{

ResetPasswordLogic resetPasswordLogic = Get.find<ResetPasswordLogic>();
GeneralController generalController = Get.find<GeneralController>();

RxBool isLoading = false.obs;


void loginAfterReset() async{
  isLoading.value = true;
  await postMethod(loginAgentURL, {
    "email": resetPasswordLogic.forgotPasswordLogic.emailController.text.trim(),
    "password": resetPasswordLogic.confirmPasswordController.text
  },userCreateHandle);
  isLoading.value = false;
}

void userCreateHandle(bool responseCheck, Map<String, dynamic> response) {
  if (responseCheck) {
    final accessToken = response['access'];
    final refreshToken = response['refresh'];

    generalController.saveAuthTokens(accessToken, refreshToken);

    Get.offAll(() => CustomBottomNavBarView());
    return;
  }
  if (response['message'] != null) {
    showErrorSnackBar(subTitle: response['message']);
  }
}
}