import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

abstract class AppString{
  static late AppLocalizations _localizations;

  // Initialize with context (call this once at app startup)
  static void init(BuildContext context) {
    _localizations = AppLocalizations.of(context)!;
  }
  static  String get  home=>_localizations.home;
  static  String get  general=>_localizations.general;
  static  String get  business=>_localizations.business;
  static  String get entertinment=>_localizations.entertainment;
  static  String get  health=>_localizations.health;
  static  String get science=>_localizations.science;
  static  String get sport=>_localizations.sport;
  static  String get technology=>_localizations.technology;
  static  String get view=>_localizations.view;
  static  String get news_app=>_localizations.news_app;
  static  String get go_home=>_localizations.go_home;
  static  String get theme=>_localizations.theme;
  static  String get language=>_localizations.language;
  static  String get greet=>_localizations.greet;
  static  String get viewFullArtical=>_localizations.fullArtical;
  static  String get search=>_localizations.search;

}