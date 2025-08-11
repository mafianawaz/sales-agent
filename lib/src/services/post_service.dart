import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart' as dio_instance;
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../general_controllers/general_controller.dart';
import '../utils/app_keys.dart';
import '../widgets/custom_snack_bar.dart';
import 'set_headers.dart';

enum MethodsTypes { post, put }

postMethod(String apiUrl, dynamic postData, Function executionMethod,
    {bool authHeader = false,
    dynamic queryParameters,
    String methodType = 'post'}
    // for performing functionalities
    ) async {
  dio_instance.Response response;
  dio_instance.Dio dio = dio_instance.Dio();

  dio.options.connectTimeout = const Duration(seconds:30 );
  dio.options.receiveTimeout = const Duration(seconds: 30);

  setAcceptHeader(dio);
  setContentHeader(dio);
  if (authHeader) {
    log(Get.find<GeneralController>().box.read(AppKeys.authToken));
    setCustomHeader(dio, 'Authorization',
        'Bearer ${Get.find<GeneralController>().box.read(AppKeys.authToken)}');
  }

  try {
    final result = await InternetAddress.lookup('google.com');
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      log('Internet Connected');
      Get.find<GeneralController>().changeLoaderCheck(true);
      try {
        log('apiUrl--->> $apiUrl');
        log('postData--->> $postData');
        response = methodType == MethodsTypes.put.name
            ? await dio.put(apiUrl,
                data: postData,
                queryParameters: queryParameters,
                options: Options(method: methodType))
            : await dio.post(apiUrl,
                data: postData,
                queryParameters: queryParameters,
                options: Options(method: methodType));
        log('StatusCode------>> ${response.statusCode}');
        log('Post Response $apiUrl------>> $response');
        Get.find<GeneralController>().changeLoaderCheck(false);
        if (response.statusCode! >= 200 && response.statusCode! <= 299) {
          executionMethod(true, response.data);
          return;
        }
        executionMethod(false, {'status': null});
      } on dio_instance.DioException catch (e) {
        log('Dio Error From Get $apiUrl -->> ${e.response?.statusCode}');

        Get.find<GeneralController>().changeLoaderCheck(false);
        if (e.response?.statusCode==null) {
          log('-Status Code-${e.response?.statusCode}');
          showErrorSnackBar(title: 'Error',subTitle:  'Slow Internet Connection!.Please Try again later');

          return;
        }
        if ((e.response?.statusCode??400)==401) {
          showErrorSnackBar(title: 'Error',subTitle:  'Session expired. Please log in again.');
          log('Dio Error From -->> $e');
          return;
        }
        if ((e.response?.statusCode??500)>500) {
          showErrorSnackBar(title: 'Error',subTitle:  'Server Error!.Please Try again later');
          log('Dio Error From -->> $e');
          return;
        }
        log('Dio Error From Post $apiUrl -->> ${e.response?.data}');
        executionMethod(false,e.response?.data);

      }
    }
  } on SocketException {
    Get.find<GeneralController>().changeLoaderCheck(false);
    log('Internet Not Connected');
    showErrorSnackBar(title: 'Error',subTitle:  'Internet Not Connected');
  }
}
