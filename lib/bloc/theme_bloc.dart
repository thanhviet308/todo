import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:minimal_messengerr/bloc/theme_event.dart';
import 'package:minimal_messengerr/bloc/theme_state.dart';
import 'package:minimal_messengerr/theme/dark_mode.dart';
import 'package:minimal_messengerr/theme/light_mode.dart';
import 'package:minimal_messengerr/theme/theme_manager.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc()
    : super(ThemeInitState(ThemeManager.themeapply(ThemeManager.readTheme()))) {
    on<ThemeDarkedMode>((event, emit) {
      if (ThemeManager.readTheme() == true) {
        emit(ThemeInitState(darkMode));
      } else {
        emit(ThemeInitState(lightMode));
      }
    });
  }
}
