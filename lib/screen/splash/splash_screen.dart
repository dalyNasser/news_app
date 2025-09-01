import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/theme_controller/theme_cubit.dart';
import 'package:news_app/controller/theme_controller/theme_state.dart';
import 'package:news_app/core/app_asset.dart';
import 'package:news_app/core/app_route.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 4),() => Navigator.pushReplacementNamed(context,AppRoute.home),);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ThemeCubit,ThemeState>(
       builder: (context, state) {
         return Column(
           mainAxisSize: MainAxisSize.max,
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.stretch,
           children: [
             Image.asset(
               color: context.read<ThemeCubit>().isDark()
                   ? Colors.white
                   : Colors.black,
               AppAssets.mainLogo,
               width: 107,
               height: 184,
             ),
           ],
         );
       },
      ),
    );
  }
}
