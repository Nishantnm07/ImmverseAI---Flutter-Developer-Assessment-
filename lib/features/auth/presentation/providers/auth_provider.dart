import 'package:flutter/foundation.dart';
import '../../../../core/database/hive_service.dart';

class AuthProvider extends ChangeNotifier {
  bool initialized = false;
  bool isLoggedIn = false;

  Future<void> loadSession() async {
    isLoggedIn = HiveService.session.get('loggedIn', defaultValue: false) as bool;
    initialized = true;
    notifyListeners();
  }

  Future<void> login(String email) async {
    await HiveService.session.put('loggedIn', true);
    await HiveService.session.put('email', email);
    isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await HiveService.session.put('loggedIn', false);
    isLoggedIn = false;
    notifyListeners();
  }
}
