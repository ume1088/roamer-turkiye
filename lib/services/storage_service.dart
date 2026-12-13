import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// All local data (users, login session, favourites) is saved here
/// using SharedPreferences.
///
/// NOTE: passwords are stored as plain text ONLY because this is a
/// learning project. A real app would use a backend such as Firebase Auth.
class StorageService {
  static const String _usersKey = 'users';
  static const String _currentKey = 'current_user';

  // ---------- helpers ----------

  static Map<String, dynamic> _readUsers(SharedPreferences prefs) {
    final raw = prefs.getString(_usersKey);
    if (raw == null) return {};
    return Map<String, dynamic>.from(jsonDecode(raw) as Map);
  }

  static Future<void> _writeUsers(
    SharedPreferences prefs,
    Map<String, dynamic> users,
  ) async {
    await prefs.setString(_usersKey, jsonEncode(users));
  }

  // ---------- sign up / login ----------

  /// Returns null on success, or an error message.
  static Future<String?> register({
    required String username,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _readUsers(prefs);
    final key = email.trim().toLowerCase();

    if (users.containsKey(key)) {
      return 'This email is already registered. Please log in.';
    }

    users[key] = {
      'username': username.trim(),
      'email': key,
      'password': password,
      'country': '',
    };
    await _writeUsers(prefs, users);
    await prefs.setString(_currentKey, key);
    return null;
  }

  /// Returns null on success, or an error message.
  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final users = _readUsers(prefs);
    final key = email.trim().toLowerCase();

    if (!users.containsKey(key)) {
      return 'No account found for this email. Please sign up.';
    }
    final user = users[key] as Map;
    if (user['password'] != password) {
      return 'Incorrect password. Please try again.';
    }

    await prefs.setString(_currentKey, key);
    return null;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentKey);
  }

  /// The logged-in user's data, or null if nobody is logged in.
  static Future<Map<String, dynamic>?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(_currentKey);
    if (key == null) return null;
    final user = _readUsers(prefs)[key];
    if (user == null) return null;
    return Map<String, dynamic>.from(user as Map);
  }

  static Future<void> updateProfile({
    required String username,
    required String country,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(_currentKey);
    if (key == null) return;
    final users = _readUsers(prefs);
    final user = Map<String, dynamic>.from(users[key] as Map);
    user['username'] = username.trim();
    user['country'] = country.trim();
    users[key] = user;
    await _writeUsers(prefs, users);
  }

  // ---------- favourites (saved per user) ----------

  static Future<List<String>> getFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(_currentKey);
    if (key == null) return [];
    return prefs.getStringList('favourites_$key') ?? [];
  }

  /// Adds or removes a destination. Returns true if it is now a favourite.
  static Future<bool> toggleFavourite(String destinationId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(_currentKey);
    if (key == null) return false;
    final list = prefs.getStringList('favourites_$key') ?? [];
    final nowFavourite = !list.contains(destinationId);
    if (nowFavourite) {
      list.add(destinationId);
    } else {
      list.remove(destinationId);
    }
    await prefs.setStringList('favourites_$key', list);
    return nowFavourite;
  }

  // ---------- notifications ----------

  static Future<bool> getNotificationsEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('notifications_enabled') ?? false;
  }

  static Future<void> setNotificationsEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('notifications_enabled', value);
  }

  /// Reminders are saved per user as a JSON list:
  /// {id, title, time (ISO text)}
  static Future<List<Map<String, dynamic>>> getReminders() async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(_currentKey);
    if (key == null) return [];
    final raw = prefs.getString('reminders_$key');
    if (raw == null) return [];
    return (jsonDecode(raw) as List)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
  }

  static Future<void> saveReminders(List<Map<String, dynamic>> reminders) async {
    final prefs = await SharedPreferences.getInstance();
    final key = prefs.getString(_currentKey);
    if (key == null) return;
    await prefs.setString('reminders_$key', jsonEncode(reminders));
  }

  // ---------- evidence helper ----------

  /// Everything saved in SharedPreferences (key -> value).
  /// Used by the "Saved Data" screen to prove data is stored locally.
  static Future<Map<String, Object>> getAllRaw() async {
    final prefs = await SharedPreferences.getInstance();
    final result = <String, Object>{};
    for (final key in prefs.getKeys()) {
      final value = prefs.get(key);
      if (value != null) result[key] = value;
    }
    return result;
  }
}
