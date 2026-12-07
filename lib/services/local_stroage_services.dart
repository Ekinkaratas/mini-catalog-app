import "dart:convert";
import "dart:developer";

import "package:mini_catalog_app/models/user_model.dart";
import "package:shared_preferences/shared_preferences.dart";

class LocalStroageServices {
  String _key(String name) => "ls_user-$name";
  final String _currentUser = "ls_current_user";

  Future<bool> saveData(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();

    if (prefs.containsKey(_key(user.name))) return false;

    log("user-added: ${user.toJson()}");

    final text = jsonEncode(user.toJson());
    final isSaved = await prefs.setString(_key(user.name), text);

    if (isSaved) {
      log("user-added: ${user.toJson()}");
      await _setCurrentUser(user.name);
    } else {
      log("save failed");
    }
    return isSaved;
  }

  Future<UserModel?> getData(String name) async {
    final prefs = await SharedPreferences.getInstance();

    final text = prefs.getString(_key(name));
    if (text == null) return null;

    return UserModel.fromJson(jsonDecode(text));
  }

  Future<bool> deleteData(String name) async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.remove(_key(name));
  }

  Future<bool> login(String name, String password) async {
    final user = await getData(name);
    if ((user != null) && (user.password == password)) {
      await _setCurrentUser(user.name);
      log("$name logged in");
      return true;
    }

    log("$name failed to log in");
    return false;
  }

  Future<UserModel?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_currentUser);
    if (name == null) return null;
    return getData(name);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_currentUser);
  }

  Future<void> _setCurrentUser(String name) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_currentUser, name);
  }
}
