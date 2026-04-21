import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static Future<void> setCount(int count) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('count', count);
  }

  static Future<int> getCount() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.get('count');
    if (value is double) return value.toInt();
    return (value as int?) ?? 0;
  }
}
