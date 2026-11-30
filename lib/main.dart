import 'package:flutter/material.dart';
import 'package:southsea_cinema/constants.dart';
import 'package:southsea_cinema/theme_controller.dart';
import 'package:southsea_cinema/views/basket_screen.dart';
import 'package:southsea_cinema/views/menu_screen.dart';
import 'package:southsea_cinema/views/settings_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ThemeController.instance.load();
  runApp(const SouthseaCinemaApp());
}

ThemeData buildDarkTheme() {
  return ThemeData.dark().copyWith(
    scaffoldBackgroundColor: cinemaBackground,
    colorScheme: ColorScheme.fromSeed(
      seedColor: cinemaBrand,
      brightness: Brightness.dark,
      primary: cinemaBrand,
      surface: cinemaSurface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: cinemaSurface,
      iconTheme: IconThemeData(color: cinemaBrand),
      titleTextStyle: cinemaHeaderStyle,
      elevation: 0,
    ),
  );
}

ThemeData buildLightTheme() {
  return ThemeData.light().copyWith(
    scaffoldBackgroundColor: const Color(0xFFF2F4F7),
    colorScheme: ColorScheme.fromSeed(
      seedColor: cinemaBrand,
      brightness: Brightness.light,
      primary: cinemaBrand,
      surface: Colors.white,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      iconTheme: const IconThemeData(color: cinemaBrand),
      titleTextStyle: cinemaHeaderStyle.copyWith(color: Colors.black),
      elevation: 0,
    ),
  );
}

class SouthseaCinemaApp extends StatelessWidget {
  const SouthseaCinemaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance.themeMode,
      builder: (context, mode, child) {
        return MaterialApp(
          title: 'Southsea cinema and arts centre',
          debugShowCheckedModeBanner: false,
          theme: buildLightTheme(),
          darkTheme: buildDarkTheme(),
          themeMode: mode,
          home: const MenuScreen(),
          routes: {
            '/home': (context) => const MenuScreen(),
            '/basket': (context) => const BasketScreen(),
            '/settings': (context) => const SettingsScreen(),
          },
        );
      },
    );
  }
}