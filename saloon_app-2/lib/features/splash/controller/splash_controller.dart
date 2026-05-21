import 'dart:async';
import 'package:get/get.dart';
import '../../../utils/constants/app_strings/local_storage_key_strings.dart';
import '../../../utils/navigation/app_routes.dart';
import 'package:go_router/go_router.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    Future.delayed(const Duration(seconds: 2), () {
      if (LocalStorageKeyStrings.appNavKey.currentContext != null) {
        LocalStorageKeyStrings.appNavKey.currentContext!.pushReplacement(
          AppRoutes.loginScreen,
        );
      }
    });
  }
}
