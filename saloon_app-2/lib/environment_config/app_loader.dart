import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../utils/constants/app_colors.dart';
import '../utils/dependency_locator.dart';
import '../utils/navigation/route_manager.dart';
import '../utils/services/app_state_service.dart';
import 'environment_config.dart';

class AppLoader {
  Future<void> loadApp(String path) async {
    WidgetsFlutterBinding.ensureInitialized();
    try {
      print('Loading app config from $path...');
      await dotEnv.load(fileName: path);
      print('Initializing GetStorage...');
      await GetStorage.init();
      
      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        print('FLUTTER ERROR: ${details.exception}');
      };

      print('Running pre-initialization tasks...');
      await _preInit();
      print('App loaded successfully. Running application...');
      runApp(const MyApp());
    } catch (e, stackTrace) {
      print('CRITICAL ERROR LOADING APP: $e');
      print(stackTrace);
      runApp(MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.red, size: 48),
                  const SizedBox(height: 16),
                  const Text('Failed to start application', 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(e.toString(), textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.grey)),
                ],
              ),
            ),
          ),
        ),
      ));
    }
  }
}

Future<void> _preInit() async {
  initDependencyLocator();

  Get.put(AppStateService(), permanent: true);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppColors.transparent,
  ));

  await getIt.allReady();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late AppRouter appRouter;

  @override
  void initState() {
    super.initState();
    try {
      final appStateService = Get.isRegistered<AppStateService>() 
          ? Get.find<AppStateService>() 
          : AppStateService();
      appRouter = AppRouter(appStateService);
    } catch (e) {
      print('APP ROUTER INIT ERROR: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.0)),
          child: child!,
        );
      },
      theme: ThemeData(
        colorScheme:
            ColorScheme.fromSeed(seedColor: AppColors.primaryBlueColor),
        useMaterial3: true,
        splashColor: AppColors.transparent,
        highlightColor: AppColors.transparent,
        bottomNavigationBarTheme:
            const BottomNavigationBarThemeData(elevation: 8.0),
        bottomSheetTheme: const BottomSheetThemeData(
          surfaceTintColor: AppColors.whiteColor,
          backgroundColor: AppColors.whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(26.0),
            ),
          ),
        ),
      ),
      routerDelegate: appRouter.router.routerDelegate,
      routeInformationParser: appRouter.router.routeInformationParser,
      routeInformationProvider: appRouter.router.routeInformationProvider,
    );
  }
}