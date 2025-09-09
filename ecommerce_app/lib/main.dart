import 'package:ecommerce_app/splash_screen.dart';
import 'package:ecommerce_app/views/screens/auth_screens/signup_screen/sign_in_screen/sign_up.dart';
import 'package:ecommerce_app/views/screens/details_scren.dart';
import 'package:ecommerce_app/views/screens/favourite_screen.dart';
import 'package:ecommerce_app/views/screens/home_screen/home_screen.dart';
import 'package:ecommerce_app/views/screens/onboarding_screen/onboard_screen.dart';
import 'package:ecommerce_app/views/screens/product_screen.dart';
import 'package:ecommerce_app/views/screens/profile_screen.dart';
import 'package:ecommerce_app/views/screens/settings_screen.dart';
import 'package:ecommerce_app/views/screens/shopping_screen.dart';
import 'package:ecommerce_app/views/widgets/nav_bar.dart';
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
      title: 'E-Commerce App',

    
  
      home:    SplashScreen ()   ,
                );
  }
}
