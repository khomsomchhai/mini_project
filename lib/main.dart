import 'package:flutter/material.dart';
import 'package:navigation_example/routes/app_routes.dart';
import 'package:navigation_example/screens/details/checkout_screen.dart';
import 'package:navigation_example/screens/details/detail_screen.dart';
import 'package:navigation_example/screens/homescreen/homescreen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {  
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homescreen(),
      initialRoute: AppRoutes.homescreen,
      routes: {
        AppRoutes.homescreen: (context) => Homescreen(),
        AppRoutes.detailScreen: (context) => DetailScreen(),
        AppRoutes.checkoutScreen: (context) => CheckoutScreen()
      }
    );
  }
}
