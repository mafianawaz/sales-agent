import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart' as dio_instance;
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../general_controllers/general_controller.dart';
import '../utils/app_keys.dart';
import '../widgets/custom_snack_bar.dart';
import 'set_headers.dart';

getMethod(String apiUrl, dynamic queryData, Function executionMethod,
    {bool authHeader = false}) async {
  dio_instance.Response response;
  dio_instance.Dio dio = dio_instance.Dio();
  dio.options.connectTimeout = const Duration(seconds: 30);
  dio.options.receiveTimeout = const Duration(seconds: 30);

  setAcceptHeader(dio);
  setContentHeader(dio);
  if (authHeader) {
    setCustomHeader(dio, 'Authorization',
        'Bearer ${Get.find<GeneralController>().box.read(AppKeys.authToken)}');
  }
  try {
    final result = await InternetAddress.lookup('google.com');
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      log('Internet Connected');
      Get.find<GeneralController>().changeLoaderCheck(true);
      try {
        log('Data------>> $queryData');
        response = await dio.get(apiUrl, queryParameters: queryData);
        log('StatusCode------>> ${response.statusCode}');
        log('Response $apiUrl------>> ${json.encode(response.data)}');
        Get.find<GeneralController>().changeLoaderCheck(false);

        if (response.statusCode! >= 200 && response.statusCode! <= 299) {
          executionMethod(true, response.data);
          return;
        }

        executionMethod(false, {'errors': null});
      } on DioException catch (e) {
        Get.find<GeneralController>().changeLoaderCheck(false);
        if (e.response?.statusCode == null) {
          showErrorSnackBar(title: 'Error',subTitle:  'Slow Internet Connection!.Please Try again later');
          return;
        }
        if ((e.response?.statusCode ?? 500) >= 500) {
          showErrorSnackBar(title: 'Error',subTitle:  'Server Error! Please Try again later');
          log('Dio Error From -->> $e');
          return;
        }
        if (dio_instance.DioExceptionType.cancel == e.type) {
          showErrorSnackBar(title: 'Error',subTitle:  'SocketException.Please Try again later');
        }

        log('Dio Error From Get $apiUrl -->> $e');
        executionMethod(false, e.response?.data);
      }
    }
  } on SocketException catch (_) {
    Get.find<GeneralController>().changeLoaderCheck(false);
    showErrorSnackBar(title: 'Error',subTitle:  'Internet Not Connected');
    log('Internet Not Connected');
  }
}
