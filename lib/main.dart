import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:go_router/go_router.dart';
import 'firebase_options.dart';
import 'pages/home.dart';
import 'pages/signin.dart';
import 'pages/plans.dart';
import 'pages/user_home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

final _router = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomePage()),
    GoRoute(path: '/signin', builder: (context, state) => const SignInPage()),
    GoRoute(path: '/plans', builder: (context, state) => const PlansPage()),
    GoRoute(
      path: '/user_home',
      builder: (context, state) => const UserHomePage(),
    ),
  ],
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'KleverCode',
      routerConfig: _router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF003459)),
        scaffoldBackgroundColor: const Color.fromARGB(255, 252, 177, 78),
        cardTheme: CardThemeData(
          color: const Color.fromARGB(255, 21, 21, 23),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
        ),
        listTileTheme: const ListTileThemeData(
          textColor: Color.fromARGB(255, 8, 169, 250),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 210, 131, 244),
            foregroundColor: const Color.fromARGB(255, 12, 11, 11),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: const Color(0xFF003459),
          titleTextStyle: const TextStyle(
            color: Color.fromARGB(255, 174, 2, 2),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          contentTextStyle: const TextStyle(
            color: Color.fromARGB(255, 218, 32, 251),
            fontSize: 16,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
        ),
        textTheme: GoogleFonts.interTextTheme(
          const TextTheme(
            bodyLarge: TextStyle(
              color: Color.fromARGB(255, 92, 214, 6),
              fontSize: 18,
            ),
            bodyMedium: TextStyle(
              color: Color.fromARGB(255, 241, 7, 7),
              fontSize: 16,
            ),
            bodySmall: TextStyle(color: Colors.white, fontSize: 14),
            headlineMedium: TextStyle(color: Colors.white),
            titleLarge: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 43, 5, 5),
            ),
            titleMedium: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            titleSmall: TextStyle(fontSize: 24, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
