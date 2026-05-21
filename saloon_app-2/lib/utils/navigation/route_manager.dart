import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:saloon_app/features/profile/controller/profile_controller.dart';

import '../../features/mens_service_screen/controller/home_controller.dart';
import '../../features/mens_service_screen/view/home_screen.dart';
import '../../features/profile/view/profile_view.dart';
import '../../features/splash/controller/splash_controller.dart';
import '../../features/splash/view/splash_screen.dart';
import '../../features/login/view/login_screen.dart';
import '../../features/login/view/otp_screen.dart';
import '../../features/mens_service_screen/view/salon_details_screen.dart';
import '../../features/mens_service_screen/view/stylist_select_screen.dart';
import '../../features/datetime/view/date_time_screen.dart';
import '../../features/booking/view/booking_summary_screen.dart';
import '../../features/payment/view/select_payment_screen.dart';
import '../../features/payment/view/receipt_screen.dart';
import '../../features/bookings/view/bookings_screen.dart';
import '../../features/bookings/controller/bookings_controller.dart';
import '../constants/app_strings/local_storage_key_strings.dart';
import '../services/app_state_service.dart';
import '../../features/mens_service_screen/haircut/controller/haircut_controller.dart';
import '../../features/mens_service_screen/haircut/view/haircut_screen.dart';
import '../../features/mens_service_screen/hairstyling/controller/hairstyling_controller.dart';
import '../../features/mens_service_screen/hairstyling/view/hairstyling_screen.dart';
import '../../features/mens_service_screen/hairspa/controller/hair_spa_controller.dart';
import '../../features/mens_service_screen/hairspa/view/hair_spa_screen.dart';
import '../../features/mens_service_screen/massage/controller/massage_controller.dart';
import '../../features/mens_service_screen/massage/view/massage_screen.dart';
import '../../features/female_service_screen/view/female_screen.dart';
import '../../features/female_service_screen/controller/female_controller.dart';
import '../../features/female_service_screen/haircut/view/female_haircut_screen.dart';
import '../../features/female_service_screen/haircut/controller/female_haircut_controller.dart';
import '../../features/female_service_screen/wax/view/female_wax_screen.dart';
import '../../features/female_service_screen/wax/controller/female_wax_controller.dart';
import '../../features/female_service_screen/massage/view/female_wellness_screen.dart';
import '../../features/female_service_screen/massage/controller/female_wellness_controller.dart';
import '../../features/female_service_screen/facial/view/female_facial_screen.dart';
import '../../features/female_service_screen/facial/controller/female_facial_controller.dart';
import '../../features/female_service_screen/nails/view/female_nails_screen.dart';
import '../../features/female_service_screen/nails/controller/female_nails_controller.dart';
import '../../features/gender_selection/view/gender_selection_screen.dart';
import '../../features/gender_selection/controller/gender_selection_controller.dart';
import '../../features/maps/view/map_screen.dart';
import '../../features/maps/controller/map_controller.dart';
import 'app_routes.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  late AppStateService appStateService;
  AppRouter(this.appStateService);
  late final GoRouter router = GoRouter(
    navigatorKey: LocalStorageKeyStrings.appNavKey,
    initialLocation: AppRoutes.splashScreen,
    debugLogDiagnostics: false,

    // routerNeglect: true,
    // refreshListenable: appStateService,
    // redirect: (ctx, state) {
    //   return null;
    // },
    routes: [
      GoRoute(
        path: AppRoutes.splashScreen,
        pageBuilder: (context, state) {
          Get.put(SplashController());
          return hcCustomTransitionPage(const SplashScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.homeScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => HomeController());
          return hcCustomTransitionPage(HomeScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.loginScreen,
        pageBuilder: (context, state) {
          return hcCustomTransitionPage(const LoginScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.otpScreen,
        pageBuilder: (context, state) {
          return hcCustomTransitionPage(const OtpScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.salonDetailsScreen,
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;
          return hcCustomTransitionPage(SalonDetailsScreen(salonData: data));
        },
      ),
      GoRoute(
        path: AppRoutes.stylistSelectScreen,
        pageBuilder: (context, state) {
          return hcCustomTransitionPage(const StylistSelectScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.dateTimeScreen,
        pageBuilder: (context, state) {
          return hcCustomTransitionPage(const DateTimeScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.bookingSummaryScreen,
        pageBuilder: (context, state) {
          return hcCustomTransitionPage(const BookingSummaryScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.selectPaymentScreen,
        pageBuilder: (context, state) {
          return hcCustomTransitionPage(const SelectPaymentScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.receiptScreen,
        pageBuilder: (context, state) {
          return hcCustomTransitionPage(const ReceiptScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.bookingsScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => BookingsController());
          return hcCustomTransitionPage(const BookingsScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.profileView,
        pageBuilder: (context, state) {
          Get.lazyPut(() => ProfileController());
          return hcCustomTransitionPage(const ProfileView());
        },
      ),
      GoRoute(
        path: AppRoutes.haircutScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => HaircutController());
          return hcCustomTransitionPage(const HaircutScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.hairstylingScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => HairstylingController());
          return hcCustomTransitionPage(const HairstylingScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.hairSpaScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => HairSpaController());
          return hcCustomTransitionPage(const HairSpaScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.massageScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => MassageController());
          return hcCustomTransitionPage(const MassageScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.femaleServiceScreen,
        pageBuilder: (context, state) {
          Get.put(FemaleController());
          return hcCustomTransitionPage(const FemaleScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.femaleHaircutScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => FemaleHaircutController());
          return hcCustomTransitionPage(const FemaleHaircutScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.femaleHairstylingScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => FemaleHairstylingController());
          return hcCustomTransitionPage(const FemaleHairstylingScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.femaleWellnessScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => FemaleWellnessController());
          return hcCustomTransitionPage(const FemaleWellnessScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.femaleFacialScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => FemaleFacialController());
          return hcCustomTransitionPage(const FemaleFacialScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.femaleNailsScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => FemaleNailsController());
          return hcCustomTransitionPage(const FemaleNailsScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.genderSelectionScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => GenderSelectionController());
          return hcCustomTransitionPage(const GenderSelectionScreen());
        },
      ),
      GoRoute(
        path: AppRoutes.mapScreen,
        pageBuilder: (context, state) {
          Get.lazyPut(() => SaloonMapController());
          return hcCustomTransitionPage(const MapScreen());
        },
      ),
    ],
  );
}



CustomTransitionPage<dynamic> hcCustomTransitionPage(Widget widget) {
  return CustomTransitionPage(
    child: widget,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
