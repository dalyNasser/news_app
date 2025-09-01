import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/theme_controller/theme_state.dart';
import 'package:news_app/core/shared_pref.dart';

class ThemeCubit extends Cubit<ThemeState>{
  ThemeMode _currentTheme =ThemeMode.light;
  ThemeMode get currentTheme =>_currentTheme;



  ThemeCubit():super(LightState());
  changeThemeMode(ThemeMode themeMode){
    if(_currentTheme==themeMode){return;}
    else {
      _currentTheme=themeMode;
    }

    Prefrence.saveValue('isDark', isDark()?true:false);
    emit(ChangeThemeMode());

  }
  bool isDark()=>_currentTheme==ThemeMode.dark;


}