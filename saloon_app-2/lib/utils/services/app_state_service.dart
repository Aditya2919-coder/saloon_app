import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../constants/app_strings/local_storage_key_strings.dart';

class AppStateService extends GetxController {
  bool isLoggedIn = false;
  String? userId;
  String? clientId;
  String? tripId;
  String? roleId;
  bool isGroupActive = false;

  @override
  void onInit() {
    fetchFromLocalStorage();
    Future.wait([]);
    super.onInit();
  }

  fetchFromLocalStorage() {
    isLoggedIn = GetStorage().read(LocalStorageKeyStrings.isLogin) ?? false;
    // isGroupActive =
    //     GetStorage().read(LocalStorageKeyStrings.isGroupActive) ?? false;
    // userId = GetStorage().read(LocalStorageKeyStrings.loggedInUserId);
    // clientId = GetStorage().read(LocalStorageKeyStrings.clientId);
    // tripId = GetStorage().read(LocalStorageKeyStrings.activeTripId);
    // roleId = GetStorage().read(LocalStorageKeyStrings.roleId);
    update();
  }

  clearLogin() async {
    GetStorage().erase();
    isLoggedIn = false;
    userId = null;
    // await GetStorage().erase();
    // Get.find<AppStateService>().clearLogin();
    // LocalStorageKeyStrings.appNavKey.currentContext?.go(AppRoutes.loginScreen);
    update();
  }

  static AppStateService to() {
    if (!Get.isRegistered<AppStateService>()) {
      Get.put(AppStateService());
    }
    return Get.find<AppStateService>();
  }
}
