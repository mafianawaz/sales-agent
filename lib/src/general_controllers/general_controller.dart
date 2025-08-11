import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../utils/app_keys.dart';

class GeneralController extends GetxController {
  final GetStorage box = GetStorage();

  /// ------------------------------- Internet-check
  bool internetChecker = true;
  void changeInternetCheckerState(bool value) {
    internetChecker = value;
    update();
  }

  /// ------------------------------- Loader-check
  bool loaderCheck = false;
  void changeLoaderCheck(bool value) {
    loaderCheck = value;
    update();
  }

  /// ------------------------------- Server-check
  bool serverCheck = true;
  void changeServerCheck(bool value) {
    serverCheck = value;
    update();
  }

  /// ------------------------------- App Direction Check
  bool isDirectionRTL(BuildContext context) {
    final TextDirection currentDirection = Directionality.of(context);
    return currentDirection == TextDirection.rtl;
  }

  /// ------------------------------- Token Handling

  void saveAuthTokens(String accessToken, String refreshToken) {
    box.write(AppKeys.authToken, accessToken);
    box.write(AppKeys.refreshToken, refreshToken);
  }

  String? get accessToken => box.read(AppKeys.authToken);
  String? get refreshToken => box.read(AppKeys.refreshToken);

  void clearAuthTokens() {
    box.remove(AppKeys.authToken);
    box.remove(AppKeys.refreshToken);
  }

  void printToken() {
    log('Access Token: ${accessToken ?? "No token found"}');
  }

  @override
  void onInit() {
    super.onInit();
  }
}
