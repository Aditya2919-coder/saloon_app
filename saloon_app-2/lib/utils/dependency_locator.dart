import 'package:get_it/get_it.dart';

import 'networks/app_interceptor.dart';
import 'networks/end_point.dart';
import 'networks/network_service.dart';

GetIt getIt = GetIt.instance;
void initDependencyLocator() {
  if (!getIt.isRegistered<AppInterceptor>()) {
    getIt.registerLazySingleton<AppInterceptor>(() => AppInterceptor(EndPoint.appBaseUrl));
  }
  if (!getIt.isRegistered<NetworkService>()) {
    getIt.registerLazySingleton<NetworkService>(() => NetworkService());
  }
}
