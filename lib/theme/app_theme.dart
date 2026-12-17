import 'package:flutter/material.dart';
import 'package:mail/data/storage.dart';

const Color kTeal = Color(0xff50C2C9);

/// Light or dark, as chosen with the menu's Dark mode switch. Follows the
/// device setting until the visitor picks one.
final ValueNotifier<ThemeMode> themeMode = ValueNotifier<ThemeMode>(ThemeMode.system);

/// Restores the visitor's choice from the last visit. Called once in main().
void loadThemeMode() {
  final String? saved = storage.getString(kThemeModeKey);
  if (saved == 'dark') themeMode.value = ThemeMode.dark;
  if (saved == 'light') themeMode.value = ThemeMode.light;
}

void setDarkMode(bool dark) {
  themeMode.value = dark ? ThemeMode.dark : ThemeMode.light;
  storage.setString(kThemeModeKey, dark ? 'dark' : 'light');
}

/// Color roles used across the app:
/// * surface: page background
/// * surfaceContainerLowest: cards and panels (white in light mode)
/// * surfaceContainerHigh: text fields and other filled boxes
/// * onSurface / onSurfaceVariant: main and secondary text
/// * outline / outlineVariant: borders and dividers
ThemeData buildAppTheme(Brightness brightness) {
  final bool dark = brightness == Brightness.dark;
  final ColorScheme scheme = ColorScheme.fromSeed(seedColor: kTeal, brightness: brightness).copyWith(
    primary: kTeal,
    onPrimary: Colors.white,
    surface: dark ? const Color(0xff121417) : const Color(0xffFEF7FF),
    onSurface: dark ? const Color(0xffE7E9EC) : const Color(0xff1D1B20),
    onSurfaceVariant: dark ? const Color(0xffA3AAB4) : const Color(0xff585D6A),
    surfaceContainerLowest: dark ? const Color(0xff1D2125) : Colors.white,
    surfaceContainerHigh: dark ? const Color(0xff2A2F35) : const Color(0xffF4F5F7),
    outline: dark ? const Color(0xff6B727B) : Colors.grey,
    outlineVariant: dark ? const Color(0xff30353B) : const Color(0xffE3E3E3),
  );
  return ThemeData(
    brightness: brightness,
    colorScheme: scheme,
    primaryColor: kTeal,
    scaffoldBackgroundColor: scheme.surface,
    canvasColor: dark ? scheme.surface : const Color(0xffE5E5E5),
    fontFamily: 'poppins',
  );
}

/// Soft shadow under cards. Black in dark mode, where a grey glow looks odd.
List<BoxShadow> cardShadow(BuildContext context) {
  if (Theme.of(context).brightness == Brightness.dark) {
    return [BoxShadow(color: Colors.black.withValues(alpha: 0.4), blurRadius: 8, offset: const Offset(4, 6))];
  }
  return [BoxShadow(color: Colors.grey.withValues(alpha: 0.2), spreadRadius: 0.8, blurRadius: 5, offset: const Offset(8, 8))];
}
