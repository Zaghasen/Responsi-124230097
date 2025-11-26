import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/space_item.dart';

class PreferencesHelper {
  static const String _keyUsername = 'username';
  static const String _keyPassword = 'password';
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyFavorites = 'favorites';
  static const String _keyProfileImage = 'profileImage';
  static const String _keyNama = 'nama';
  static const String _keyNim = 'nim';
  static const String _keyKelas = 'kelas';
  static const String _keyRegisteredUsers = 'registeredUsers';

  // Registration methods
  Future<bool> saveRegistration(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();

    // Simpan ke list user yang terdaftar
    final users = prefs.getStringList(_keyRegisteredUsers) ?? [];
    final userData = '$username:$password';

    if (!users.contains(userData)) {
      users.add(userData);
      await prefs.setStringList(_keyRegisteredUsers, users);
    }

    return true;
  }

  // Login methods
  Future<bool> saveLogin(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUsername, username);
    await prefs.setString(_keyPassword, password);
    await prefs.setBool(_keyIsLoggedIn, true);
    return true;
  }

  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  Future<String?> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }

  Future<bool> checkLogin(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = prefs.getStringList(_keyRegisteredUsers) ?? [];
    final userData = '$username:$password';

    if (users.contains(userData)) {
      await saveLogin(username, password);
      return true;
    }

    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
  }

  // Profile methods
  Future<void> saveProfileImage(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyProfileImage, path);
  }

  Future<String?> getProfileImage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyProfileImage);
  }

  Future<void> saveNama(String nama) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyNama, nama);
  }

  Future<String?> getNama() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyNama);
  }

  Future<void> saveNim(String nim) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyNim, nim);
  }

  Future<String?> getNim() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyNim);
  }

  Future<void> saveKelas(String kelas) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyKelas, kelas);
  }

  Future<String?> getKelas() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyKelas);
  }

  Future<void> deleteProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyNama);
    await prefs.remove(_keyNim);
    await prefs.remove(_keyKelas);
  }

  // Methods favorites
  Future<List<SpaceItem>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favoritesJson = prefs.getStringList(_keyFavorites) ?? [];
    return favoritesJson
        .map((json) => SpaceItem.fromJson(jsonDecode(json)))
        .toList();
  }

  Future<void> addFavorite(SpaceItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();

    // Cek item apakah sudah ada di favorit
    if (!favorites.any((fav) => fav.id == item.id)) {
      favorites.add(item);
      final favoritesJson = favorites
          .map((item) => jsonEncode(item.toJson()))
          .toList();
      await prefs.setStringList(_keyFavorites, favoritesJson);
    }
  }

  Future<void> removeFavorite(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = await getFavorites();
    favorites.removeWhere((item) => item.id == id);

    final favoritesJson = favorites
        .map((item) => jsonEncode(item.toJson()))
        .toList();
    await prefs.setStringList(_keyFavorites, favoritesJson);
  }

  Future<bool> isFavorite(int id) async {
    final favorites = await getFavorites();
    return favorites.any((item) => item.id == id);
  }
}
