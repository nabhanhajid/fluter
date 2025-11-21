import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider with ChangeNotifier {
  String? _name;
  String? _email;

  String? get name => _name;
  String? get email => _email;
  bool get isLoggedIn => _email != null;

  Future<void> login(String name, String email) async {
    _name = name;
    _email = email;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loggedIn', true);
    await prefs.setString('userName', name);
    await prefs.setString('userEmail', email);
    notifyListeners();
  }

  Future<void> logout() async {
    _name = null;
    _email = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loggedIn', false);
    await prefs.remove('userName');
    await prefs.remove('userEmail');
    notifyListeners();
  }

  Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final logged = prefs.getBool('loggedIn') ?? false;
    if (logged) {
      _name = prefs.getString('userName');
      _email = prefs.getString('userEmail');
    }
    notifyListeners();
  }
}
