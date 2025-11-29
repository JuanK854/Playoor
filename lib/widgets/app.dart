import 'package:flutter/material.dart';
import 'package:playoor/widgets/player.dart';
import 'package:playoor/widgets/splash_screen.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Spookify",
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff21176e),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xff1616ac),
          surface: Color(0xff1e1e2c),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xff21176e),
          elevation: 0,
          centerTitle: true,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontFamily: "DMSerif",
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const Player(),
      },
    );
  }
}
