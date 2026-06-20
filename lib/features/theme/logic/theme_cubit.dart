import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/db/local_storage.dart';
import '../../../core/utils/constants.dart';
import 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final LocalStorage _localStorage;

  ThemeCubit({required LocalStorage localStorage})
      : _localStorage = localStorage,
        super(const ThemeState());

  void loadTheme() {
    final isDark = _localStorage.read<bool>(StorageKeys.isDarkMode) ?? false;
    emit(ThemeState(isDarkMode: isDark));
  }

  Future<void> toggleTheme() async {
    final newValue = !state.isDarkMode;
    await _localStorage.write(StorageKeys.isDarkMode, newValue);
    emit(ThemeState(isDarkMode: newValue));
  }
}
