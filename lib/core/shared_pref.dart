import 'package:shared_preferences/shared_preferences.dart';

abstract class Prefrence
{


  static Future <void> saveValue(String key,bool  val)async {
  var share=await SharedPreferences.getInstance();
  share.setBool(key,val);}
  static Future <void> saveStringValue(String key,String  val)async {
  var share=await SharedPreferences.getInstance();
  share.setString(key,val);}
  static Future<dynamic> getValue(String key)async {
  var share=await SharedPreferences.getInstance();
  dynamic result= share.get(key);
  return result??false;
  }

}