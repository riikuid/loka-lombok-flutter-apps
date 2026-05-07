import 'package:flutter/material.dart';
import 'package:loka_lombok/core/styles/theme.dart';

import 'core/routes/routes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Loka Lombok',
      theme: lightThemeData,
      themeMode: ThemeMode.light,
      routerConfig: routes,
      debugShowCheckedModeBanner: false,
    );
  }
}
