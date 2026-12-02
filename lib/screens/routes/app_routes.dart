
import 'package:get/get.dart';

import 'package:travel_dna/screens/admin/dashboard.dart';
import 'package:travel_dna/screens/authentication/login.dart';
import 'package:travel_dna/screens/splash_screen.dart';
import 'package:travel_dna/screens/user/dashboard.dart';
import 'package:travel_dna/screens/tour_guide/dashboard.dart';

class AppRoutes {

  // ROUTE NAMES

  static const String splash = '/';
  static const String login = '/login';

  static const String adminDashboard = '/admindashboard';
  static const String userDashboard = '/userdashboard';
  static const String tourGuideDashboard = '/tourguidedashboard';

  // ALL APP ROUTES

  static final List<GetPage> routes = [

    GetPage(
      name: splash,
      page: () => SplashScreen(),
    ),

    GetPage(
      name: login,
      page: () => LoginScreen(),
    ),

    GetPage(
      name: adminDashboard,
      page: () => AdminDashboard(),
    ),

    GetPage(
      name: userDashboard,
      page: () => UserDashboard(),
    ),

    GetPage(
      name: tourGuideDashboard,
      page: () => TourGuideDashboard(),
    ),

  ];
}
