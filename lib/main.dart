import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'favorites_provider.dart';
import 'login.dart';

// глобалды dark mode айнымалысы
ValueNotifier<bool> isDarkMode = ValueNotifier(false);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => FavoritesProvider(),
      child: ValueListenableBuilder(
        valueListenable: isDarkMode,
        builder: (context, bool darkMode, _) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'KorkemQazaq',
            theme: ThemeData(
              brightness: darkMode ? Brightness.dark : Brightness.light,
              primaryColor: Colors.yellow[700],
              scaffoldBackgroundColor: darkMode
                  ? Colors.grey[900]
                  : const Color(0xFF00AEEF),
            ),
            home: const LoginScreen(),
          );
        },
      ),
    );
  }
}
