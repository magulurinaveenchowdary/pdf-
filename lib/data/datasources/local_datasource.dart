import 'package:hive_flutter/hive_flutter.dart';
import 'package:smart_pdf/core/constants/hive_constants.dart';

class LocalDataSource {
  final Box _favoritesBox = Hive.box(HiveConstants.favoritesBox);
  final Box _recentsBox = Hive.box(HiveConstants.recentsBox);
  final Box _settingsBox = Hive.box(HiveConstants.settingsBox);

  // Favorites
  List<String> getFavorites() => _favoritesBox.values.cast<String>().toList();
  void addFavorite(String path) => _favoritesBox.add(path);
  void removeFavorite(String path) {
    final key = _favoritesBox.keys.firstWhere(
      (k) => _favoritesBox.get(k) == path,
      orElse: () => null,
    );
    if (key != null) _favoritesBox.delete(key);
  }

  // Recents
  List<String> getRecents() => _recentsBox.values.cast<String>().toList();
  void addRecent(String path) {
    // Keep only last 20
    if (_recentsBox.length >= 20) {
      _recentsBox.deleteAt(0);
    }
    // Remove if already exists and add to end
    final existingKey = _recentsBox.keys.firstWhere(
      (k) => _recentsBox.get(k) == path,
      orElse: () => null,
    );
    if (existingKey != null) _recentsBox.delete(existingKey);
    _recentsBox.add(path);
  }

  // Settings
  bool isDarkMode() => _settingsBox.get(HiveConstants.themeModeKey, defaultValue: false);
  void setDarkMode(bool value) => _settingsBox.put(HiveConstants.themeModeKey, value);
}
