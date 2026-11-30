import 'package:flutter/material.dart';
import 'package:southsea_cinema/theme_controller.dart';
import 'package:southsea_cinema/widgets/nav_drawer.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const NavDrawer(),
      appBar: AppBar(
        title: const Text('My Settings'),
      ),
      body: ValueListenableBuilder<ThemeMode>(
        valueListenable: ThemeController.instance.themeMode,
        builder: (context, mode, child) {
          return ListView(
            children: [
              SwitchListTile(
                title: const Text('Dark mode'),
                value: mode == ThemeMode.dark,
                onChanged: (bool value) {
                  ThemeController.instance.setDarkMode(value);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}