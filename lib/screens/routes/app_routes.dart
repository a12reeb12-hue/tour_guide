import 'package:get/get.dart';
import 'package:travel_dna/screens/admin/dashboard.dart';
import 'package:travel_dna/screens/authentication/login.dart';
import 'package:travel_dna/screens/tour_guide/dashboard.dart';
class AppRoutes {

  static const login = '/';
  static const dashboard = '/dashboard';

  static final pages = [

    GetPage(
      name: login,
      page: () => LoginScreen(),
      // middlewares: [AuthMiddleware()]
    ),
    GetPage(
      name: dashboard,
      page: () => TourGuideDashboard(),
      // middlewares: [AuthMiddleware()]
    ),
  ];

static String? get tour_guideDashboard => null;
}