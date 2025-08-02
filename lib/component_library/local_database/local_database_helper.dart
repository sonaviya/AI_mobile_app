// ignore_for_file: invalid_use_of_visible_for_testing_member

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalDataBase {
  Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  /// Init Shared Preference
  ///
  /// This will initialize the shared prefences for the app if is is already not initialized.

  void sharedPrefInit() async {
    final SharedPreferences prefs = await _prefs;
    try {
      /// Checks if shared preference exist
      prefs.getString("app-name");
    } catch (err) {
      /// setMockInitialValues initiates shared preference
      /// Adds app-name
      SharedPreferences.setMockInitialValues({});
      prefs.setString("app-name", "my-app");
    }
  }

  /// Put Int
  ///
  /// This will put an integer value against the provided key.

  dynamic putInt(key, val) async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    var _res = prefs.setInt("$key", val);

    return _res;
  }

  /// Put String
  ///
  /// This will put a string value against the provided key.

  dynamic putString(key, val) async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    var _res = prefs.setString("$key", val);
    return _res;
  }

  /// Put Map
  ///
  /// This will put a map against the provided key.

  dynamic putMap(String key, Map val) async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    var valString = jsonEncode(val);
    // var encryptedValue = CustomEncryption().encryptJson(valString);
    var res = prefs.setString(key, valString);
    return res;
  }

  /// Put List
  ///
  /// This will put a list against the provided key.

  dynamic putList(String key, List val, {bool? encode}) async {
    encode ??= true;
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;

    var valString = jsonEncode(val);

    var res = prefs.setString(key,valString);
    return res;
  }


  /// Get Map
  ///
  /// This will get a map against a specific key.

  Future<Map<String, dynamic>> getMap(String key) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? res = prefs.getString(key);

      if (res != null && res.isNotEmpty) {
        // Decode the string into a map if the value exists and is not empty
        return Map<String, dynamic>.from(jsonDecode(res));
      } else {
        // Return an empty map if no valid value exists
        return {};
      }
    } catch (e) {
      // Handle any exceptions and return an empty map
      print("Error getting map: $e");
      return {};
    }
  }


  /// Get List
  ///
  /// This will get a list against a specific key.


  Future<List<dynamic>> getList(String key, {bool? encode = true}) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? res = prefs.getString(key);
      List<dynamic> value = [];

      if (res != null && res.isNotEmpty) {
        // If encoding is enabled, decode the stored JSON string
        if (encode == true) {
          value = jsonDecode(res) as List<dynamic>;
        } else {
          // If encoding is disabled, treat it as a regular string
          value = [res];
        }
      }

      return value;
    } catch (e) {
      // Handle any exceptions and return an empty list
      print("Error getting list: $e");
      return [];
    }
  }



  Future<void> removeKey(String key) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
  /// Get Int
  ///
  /// This will get an Int against a specific key.

  dynamic getInt(key) async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    int? _res = prefs.getInt("$key") ?? 4321;
    return _res;
  }

  /// Get Boolean
  ///
  /// This will get a boolean value against a specific key.

  dynamic getBool(key) async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    bool? _res = prefs.getBool("$key") ?? false;
    return _res;
  }

  /// Save Token
  ///
  /// This will save the token in Shared Preferences.

  Future<bool> setToken(String value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setString('token', value);
  }

  /// Save Boolean
  ///
  /// This will save the boolean in Shared Preferences against the provided key.

  Future<bool> setBool(String key, bool value) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.setBool(key, value);
  }

  /// Get Token
  ///
  /// This will get token from Shared Preferences.

  Future<String?> getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? s = prefs.getString('token');
    return s;
  }

  /// Get String
  ///
  /// This will get a string from Shared Preferences against a specific key.

  dynamic getString(key) async {
    Future<SharedPreferences> _prefs = SharedPreferences.getInstance();
    final SharedPreferences prefs = await _prefs;
    String? _res = prefs.getString("$key")??"";
    return _res;
  }

  clearAllLocaleDb() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    // sharedPreferences.

    await sharedPreferences.clear();
  }
}
