import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:naija_impact/core/listeners/listeners.dart';
import 'package:naija_impact/core/theme/theme_state.dart';

class ThemeCubit extends HydratedCubit<ThemeState> {
  ThemeCubit()
      : super(const ThemeState(isDarkMode: false, useDeviceTheme: true)) {
    isDarkMode.value = state.isDarkMode;

    if (state.useDeviceTheme) {
      final brightness =
          SchedulerBinding.instance.platformDispatcher.platformBrightness;
      final isDark = brightness == Brightness.dark;
      emit(state.copyWith(isDarkMode: isDark));
      isDarkMode.value = isDark;
    }

    // Listen to system theme changes
    SchedulerBinding.instance.platformDispatcher.onPlatformBrightnessChanged =
        () {
      if (state.useDeviceTheme) {
        final isDark =
            SchedulerBinding.instance.platformDispatcher.platformBrightness ==
                Brightness.dark;
        emit(state.copyWith(isDarkMode: isDark));
        isDarkMode.value = isDark;
      }
    };
  }

  void toggleTheme() {
    if (state.useDeviceTheme) {
      return;
    }
    emit(state.copyWith(isDarkMode: !state.isDarkMode));
  }

  void setTheme({required bool isDark}) {
    emit(state.copyWith(isDarkMode: isDark, useDeviceTheme: false));
  }

  void setUseDeviceTheme({required bool useDevice}) {
    if (useDevice) {
      final brightness =
          SchedulerBinding.instance.platformDispatcher.platformBrightness;
      emit(
        state.copyWith(
          isDarkMode: brightness == Brightness.dark,
          useDeviceTheme: true,
        ),
      );
    } else {
      final brightness =
          SchedulerBinding.instance.platformDispatcher.platformBrightness;
      emit(
        state.copyWith(
          useDeviceTheme: false,
          isDarkMode: brightness == Brightness.dark,
        ),
      );
    }
  }

  @override
  void onChange(Change<ThemeState> change) {
    super.onChange(change);
    isDarkMode.value = change.nextState.isDarkMode;
  }

  @override
  ThemeState? fromJson(Map<String, dynamic> json) {
    return ThemeState.fromJson(json);
  }

  @override
  Map<String, dynamic>? toJson(ThemeState state) {
    return state.toJson();
  }
}
