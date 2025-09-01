import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/language_controller/language_cubit.dart';
import 'package:news_app/controller/language_controller/language_state.dart';
import 'package:news_app/controller/theme_controller/theme_cubit.dart';
import 'package:news_app/controller/theme_controller/theme_state.dart';
import 'package:news_app/core/app_route.dart';
import 'package:news_app/core/app_string.dart';
import 'package:news_app/core/app_theme.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_app/core/shared_pref.dart';

void main(){runApp(const NewsApp());}
class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (context) => LanguageCubit(),
      child: BlocBuilder<LanguageCubit,LanguageState>(

          builder: (BuildContext context, state) {
            Prefrence.getValue('language').then((val){context.read<LanguageCubit>().changeLanguage(val);});

            return  BlocProvider(
            create: (BuildContext context) =>ThemeCubit(),
            child: BlocBuilder<ThemeCubit,ThemeState>(

                builder: (context, state) {
                  Prefrence.getValue('isDark').then((val){context.read<ThemeCubit>().changeThemeMode(val?ThemeMode.dark:ThemeMode.light);});

                  return   MaterialApp(
                    themeMode: context.read<ThemeCubit>().currentTheme,
                    darkTheme: ThemeManager().darkTheme,
                    theme: ThemeManager().lightTheme,
                    routes: AppRoute.routeList,
                    initialRoute: AppRoute.splash,
                    onGenerateTitle: (context) {
                      AppString.init(context); // Initialize here
                      return AppLocalizations.of(context)!.home;
                    },
                    debugShowCheckedModeBanner: false,
                     locale:Locale(context.read<LanguageCubit>().currentLanguage) ,
                    localizationsDelegates: AppLocalizations.localizationsDelegates,
                    supportedLocales: AppLocalizations.supportedLocales

                );
              },

            ),
          );
        },

      ),
    );
  }
}
