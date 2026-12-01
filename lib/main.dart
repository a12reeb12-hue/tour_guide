import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:travel_dna/screens/routes/app_routes.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      initialRoute:AppRoutes.tour_guideDashboard,
      getPages:AppRoutes.pages ,
    );
  }
}