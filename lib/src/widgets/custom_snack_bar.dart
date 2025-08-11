import 'package:flutter/material.dart';
import 'package:get/get.dart';


showSnackBar({
  String? title,
  required String subTitle,
}) {
  Get.snackbar(
    title??'Message',
    subTitle,
    backgroundColor: Colors.green.shade300,
    colorText:Colors.white,
  );
}

showErrorSnackBar({
  String? title,
  required String subTitle,
}) {
  Get.snackbar(
    title??'Message',
    subTitle,
    backgroundColor: Colors.red.shade300,
    colorText:Colors.white,
  );
}