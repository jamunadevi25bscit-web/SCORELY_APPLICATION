import 'package:material_ui/material_ui.dart';

import '../../../core/services/storage_service.dart';

/// Holds app-wide preferences such as the active [ThemeMode].
class AppStateProvider extends ChangeNotifier {
  AppStateProvider(this._storage) : _themeMode = _storage.getThemeMode();

  final StorageService _storage;
  ThemeMode _themeMode;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage.setThemeMode(mode);
  }

  Future<void> toggleTheme() async {
    final nextMode = _themeMode == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await setThemeMode(nextMode);
  }
}
