import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CrudManager {
  static const String _userKey = 'userData';
  static const String _userEmail = 'userEmail';
  static const String _onboardStage = 'onboardStage';
  static const String _userStreet = 'userStreet';
  static const String _userCountry = 'userCountry';
  static const String _locationAllowed = 'locationAllowed';
  static const String _termsSaved = "termsSaved";
  static const String _langKey = "selected_language";

// Save user data as JSON string
  static Future<void> saveUser(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(user);
    await prefs.setString(_userKey, jsonString);
  }

  static Future<void> saveEmail(String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userEmail, email);
  }

  static Future<void> saveLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, language);
  }

  static Future<void> saveUserAddress(String street,String country) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userStreet, street);
    await prefs.setString(_userCountry, country);
  }

  static Future<void> saveStage(int stg) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_onboardStage, stg);
  }
  static Future<void> saveTerms(String terms) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_termsSaved, terms);
  }
  static Future<void> saveLocationAllowed(bool stg) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_locationAllowed, stg);
  }

  /// Fetch user data
  static Future<Map<String, dynamic>?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString(_userKey);
    if (jsonString != null) {
      debugPrint('userValue: ${jsonDecode(jsonString)}');
      return jsonDecode(jsonString);
    }
    return null;
  }

  static Future<Map<String, String?>> getUserAddress() async {
    final prefs = await SharedPreferences.getInstance();
    final street = prefs.getString(_userStreet);
    final country = prefs.getString(_userCountry);
    return {
      'street': street,
      'country': country,
    };
  }

  static Future<String?> getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString(_userEmail);
    if (jsonString != null) {
      return jsonString;
    }
    return null;
  }

  static Future<String?> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString(_langKey);
    if (jsonString != null) {
      return jsonString;
    }
    return null;
  }

  static Future<String?> getTerms() async {
    final prefs = await SharedPreferences.getInstance();
    String? jsonString = prefs.getString(_termsSaved);
    if (jsonString != null) {
      return jsonString;
    }
    return null;
  }

  static Future<int?> getStage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_onboardStage);
  }

  static Future<bool?> getLocationAllowed() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_locationAllowed);
  }

  /// Update specific field in user data
  static Future<void> updateUserField(String key, dynamic value) async {
    Map<String, dynamic>? user = await getUser();
    if (user != null) {
      user[key] = value;
      await saveUser(user);
    }
  }


  /// Delete user data completely
  static Future<void> deleteUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  /// Check if user data exists
  static Future<bool> hasUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_userKey);
  }


  static String maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;
    final username = parts[0];
    final domain = parts[1];

    final visible = username.length > 2 ? username.substring(0, 2) : username;
    return '$visible****@$domain';
  }

  static String maskPhone(String phoneNumber) {
    if (phoneNumber.length < 4) return phoneNumber;
    final visibleDigits = phoneNumber.substring(phoneNumber.length - 4);
    final maskedPart = '*' * (phoneNumber.length - 4);
    return '$maskedPart$visibleDigits';
  }

// Clear the saved data
  static Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userEmail);
    await prefs.remove(_onboardStage);
    await prefs.remove(_onboardStage);
    await prefs.remove(_termsSaved);
    await CrudManager.deleteUser();
  }

  static Future<void> clearStage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_onboardStage);
  }



  /// Saves the location permission status to local storage
  /// [granted] - Boolean indicating whether permission was granted
  static Future<void> saveLocationPermissionStatus(bool granted) async {
    try {
      // Using shared_preferences package as an example
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('locationPermission', granted);

      // Or if using your CrudManager:
      // await CrudManager.saveData(key: 'locationPermission', value: granted);
    } catch (e) {
      debugPrint('Error saving location permission status: $e');
      // Optionally rethrow if you want to handle the error upstream
      // throw Exception('Failed to save permission status');
    }
  }

  /// Retrieves the saved location permission status from local storage
  /// Returns false if no status was saved previously
  static Future<bool> getLocationPermissionStatus() async {
    try {
      // Using shared_preferences package as an example
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('locationPermission') ?? false;

      // Or if using your CrudManager:
      // return await CrudManager.getData<bool>('locationPermission') ?? false;
    } catch (e) {
      debugPrint('Error retrieving location permission status: $e');
      return false; // Default to false if there's an error
    }
  }


}

//save a user
/*await CrudManager.saveUser({
  'name': 'Jahir Abbas',
  'email': 'jahir@example.com',
  'role': 'developer',
});*/

//Fetch user
/*final user = await CrudManager.getUser();
if (user != null) {
  print(user['name']); // Jahir Abbas
}
*/

//Update a field
//await CrudManager.updateUserField('email', 'newmail@example.com');

//Delete Crud User
//await CrudManager.deleteUser();

