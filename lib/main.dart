
import 'package:clean_arachiture/features/details_screen/presenation/ui/details_view.dart';
import 'package:clean_arachiture/features/home_screen/presentation_layer/ui/home_view.dart';
import 'package:clean_arachiture/features/upgrade_screen/persentaion/ui/upgrade.dart';
import 'package:flutter/material.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // UpgradePlanPage(),
      //DetailsView(),
      //HomeView(),
      initialRoute: HomeView.id, 
      routes: {
        DetailsView.id: (context) =>  DetailsView(),
        UpgradePlanPage.id: (context) =>  UpgradePlanPage(),
        HomeView.id: (context) => HomeView(),
      }
    );
  }
}

