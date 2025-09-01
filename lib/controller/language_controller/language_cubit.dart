import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/controller/language_controller/language_state.dart';
import 'package:news_app/core/shared_pref.dart';

class LanguageCubit extends Cubit<LanguageState>{
  LanguageCubit() :super (InitialLanguage());
  String _currentLanguage='en';
  String get currentLanguage=>_currentLanguage;
  changeLanguage(String newLanguage){
    if(_currentLanguage==newLanguage) {
      return ;
    } else {
      _currentLanguage=newLanguage;
    }
    Prefrence.saveStringValue('language', _currentLanguage=='en'?'en':'ar');

    emit(ChangeLanguage());
  }
}