import 'package:flutter/cupertino.dart';
import 'package:news_app/screen/home/home_screen.dart';
import 'package:news_app/screen/search/search_screen.dart';
import 'package:news_app/screen/splash/splash_screen.dart';

abstract class AppRoute{
  static const String splash='/splashScreen';
  static const String home='/homeScreen';
  static const String search='/searchScreen';
  static Map <String,WidgetBuilder>routeList= {
    splash: (context) =>const  SplashScreen(),
    home :(context) =>const  HomeScreen(),
    search:(context) =>const  SearchScreen(),
  };



}