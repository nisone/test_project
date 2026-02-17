import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// );
abstract final class AppTheme {
  // The FlexColorScheme defined light mode ThemeData.
  static ThemeData light = FlexThemeData.light(
    // Using FlexColorScheme built-in FlexScheme enum based colors
    scheme: FlexScheme.green,
    colorScheme: lightColorScheme,
    fontFamily: 'Satoshi',
    blendLevel: 1,
    // Component theme configurations for light mode.
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      // scaffoldBackgroundBaseColor: FlexScaffoldBaseColor.surfaceContainer,
      tintedDisabledControls: true,
      useM2StyleDividerInM3: true,
      inputDecoratorIsFilled: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      alignedDropdown: true,
      navigationRailUseIndicator: true,
    ),
    // Direct ThemeData properties.
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
  );

  // The FlexColorScheme defined dark mode ThemeData.
  static ThemeData dark = FlexThemeData.dark(
    // Using FlexColorScheme built-in FlexScheme enum based colors.
    scheme: FlexScheme.green,
    colorScheme: darkColorScheme,
    fontFamily: 'Satoshi',
    // Component theme configurations for dark mode.
    subThemesData: const FlexSubThemesData(
      interactionEffects: true,
      tintedDisabledControls: true,
      blendOnColors: true,
      useM2StyleDividerInM3: true,
      inputDecoratorIsFilled: true,
      inputDecoratorBorderType: FlexInputBorderType.outline,
      alignedDropdown: true,
      navigationRailUseIndicator: true,
    ),
    // Direct ThemeData properties.
    visualDensity: FlexColorScheme.comfortablePlatformDensity,
    cupertinoOverrideTheme: const CupertinoThemeData(applyThemeToAll: true),
  );
}

/// Light [ColorScheme] made with FlexColorScheme v8.4.0.
/// Requires Flutter 3.22.0 or later.
const ColorScheme lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF2E7D32),
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFFA5D6A7),
  onPrimaryContainer: Color(0xFF000000),
  primaryFixed: Color(0xFFCEE7CF),
  primaryFixedDim: Color(0xFFA5CEA7),
  onPrimaryFixed: Color(0xFF0E260F),
  onPrimaryFixedVariant: Color(0xFF133314),
  secondary: Color(0xFF00695C),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFF7DCEC4),
  onSecondaryContainer: Color(0xFF000000),
  secondaryFixed: Color(0xFFBFE8E3),
  secondaryFixedDim: Color(0xFF8CD2C9),
  onSecondaryFixed: Color(0xFF000605),
  onSecondaryFixedVariant: Color(0xFF001814),
  tertiary: Color(0xFF004D40),
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFF59B1A1),
  onTertiaryContainer: Color(0xFF000000),
  tertiaryFixed: Color(0xFFBFE2DC),
  tertiaryFixedDim: Color(0xFF8CC9BF),
  onTertiaryFixed: Color(0xFF000000),
  onTertiaryFixedVariant: Color(0xFF000403),
  error: Color(0xFFFF383C),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFF1D9D9),
  onErrorContainer: Color(0xFF000000),
  surface: Color(0xFFFCFCFC),
  onSurface: Color(0xFF111111),
  surfaceDim: Color(0xFFE0E0E0),
  surfaceBright: Color(0xFFFDFDFD),
  surfaceContainerLowest: Color(0xFFFFFFFF),
  surfaceContainerLow: Color(0xFFF8F8F8),
  surfaceContainer: Color(0xFFF3F3F3),
  surfaceContainerHigh: Color(0xFFEDEDED),
  surfaceContainerHighest: Color(0xFFE7E7E7),
  onSurfaceVariant: Color(0xFF393939),
  outline: Color(0xFF919191),
  outlineVariant: Color(0xFFD1D1D1),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFF2A2A2A),
  onInverseSurface: Color(0xFFF1F1F1),
  inversePrimary: Color(0xFFBCEEBF),
  surfaceTint: Color(0xFF2E7D32),
);

/// Dark [ColorScheme] made with FlexColorScheme v8.4.0.
/// Requires Flutter 3.22.0 or later.
const ColorScheme darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFFA5D6A7),
  onPrimary: Color(0xFF000000),
  primaryContainer: Color(0xFF1B5E20),
  onPrimaryContainer: Color(0xFFFFFFFF),
  primaryFixed: Color(0xFFCEE7CF),
  primaryFixedDim: Color(0xFFA5CEA7),
  onPrimaryFixed: Color(0xFF0E260F),
  onPrimaryFixedVariant: Color(0xFF133314),
  secondary: Color(0xFF80CBC4),
  onSecondary: Color(0xFF000000),
  secondaryContainer: Color(0xFF00695C),
  onSecondaryContainer: Color(0xFFFFFFFF),
  secondaryFixed: Color(0xFFBFE8E3),
  secondaryFixedDim: Color(0xFF8CD2C9),
  onSecondaryFixed: Color(0xFF000605),
  onSecondaryFixedVariant: Color(0xFF001814),
  tertiary: Color(0xFF4DB6AC),
  onTertiary: Color(0xFF000000),
  tertiaryContainer: Color(0xFF05514A),
  onTertiaryContainer: Color(0xFFFFFFFF),
  tertiaryFixed: Color(0xFFBFE2DC),
  tertiaryFixedDim: Color(0xFF8CC9BF),
  onTertiaryFixed: Color(0xFF000000),
  onTertiaryFixedVariant: Color(0xFF000403),
  error: Color(0xFFCF6679),
  onError: Color(0xFF000000),
  errorContainer: Color(0xFFB1384E),
  onErrorContainer: Color(0xFFFFFFFF),
  surface: Color(0xFF080808),
  onSurface: Color(0xFFF1F1F1),
  surfaceDim: Color(0xFF060606),
  surfaceBright: Color(0xFF2C2C2C),
  surfaceContainerLowest: Color(0xFF010101),
  surfaceContainerLow: Color(0xFF0E0E0E),
  surfaceContainer: Color(0xFF151515),
  surfaceContainerHigh: Color(0xFF1D1D1D),
  surfaceContainerHighest: Color(0xFF282828),
  onSurfaceVariant: Color(0xFFCACACA),
  outline: Color(0xFF777777),
  outlineVariant: Color(0xFF414141),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFFE8E8E8),
  onInverseSurface: Color(0xFF2A2A2A),
  inversePrimary: Color(0xFF4C604D),
  surfaceTint: Color(0xFFA5D6A7),
);
