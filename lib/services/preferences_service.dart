import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const String _uriKey = 'ws_server_uri';
  static const String _sensitivityKey = 'mouse_sensitivity';

  Future<String> loadUri() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_uriKey) ?? '';
  }

  Future<void> saveUri(String uri) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_uriKey, uri);
  }

  Future<int> loadSensitivity() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_sensitivityKey) ?? 2;
  }

  Future<void> saveSensitivity(int sensitivity) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_sensitivityKey, sensitivity);
  }
}
