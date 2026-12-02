
import 'package:get/get.dart';
import 'package:travel_dna/screens/admin/dashboard.dart';
import 'package:travel_dna/screens/authentication/login.dart';
import 'package:travel_dna/screens/splash_screen.dart';
import 'package:travel_dna/screens/user/dashboard.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login= '/login';
  static const String dashboard = '/dashboard';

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
      name: dashboard,
      page: () => AdminDashboard(),
    ),
   // GetPage(
      //name: user,
      //page: () => UserDashboard(),
    //),
   // GetPage(
     // name: tourguide,
      //page: () => TourGuideDashboard(),
    //),
  ];

static String? get tour_guideDashboard => null;
}
