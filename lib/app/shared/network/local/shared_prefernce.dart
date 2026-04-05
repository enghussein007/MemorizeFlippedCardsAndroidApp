import 'package:shared_preferences/shared_preferences.dart';

class CachHelper {
  static  SharedPreferences? userLogin;
  static  SharedPreferences? checkBox ;

  static init() async {
     userLogin = await SharedPreferences.getInstance();
     checkBox= await SharedPreferences.getInstance();
  }

  // static Future<bool> putBool({
  //   required String key,
  //   required bool value}) async {
  //   return await checkBox!.setBool(key, value);
  // }

  // static getBool({
  //    required String key}) {
  //   return checkBox!.getBool(key);
  // }
}
