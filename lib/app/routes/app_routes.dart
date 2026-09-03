import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/home/presentation/screens/home_page.dart';
import 'package:jwellery_shop/main.dart';

class AppRoutes {
  static const String home = "/home";
  static const String login = '/login';

  static Route<dynamic> genrateRoutes(RouteSettings settings){
    switch(settings.name){
      case home:
       return MaterialPageRoute(builder: (_){
        return const HomePage();
       });
      case login:
        return MaterialPageRoute(builder: (_)=> const HomePage());
      default:
       return MaterialPageRoute(builder: (_)=> const MyApp());


    }

  }
}
