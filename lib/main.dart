import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'feature/auth/login/login.dart';
import 'feature/auth/signup/signin.dart';
import 'feature/themechange/homepage.dart';
import 'feature/themechange/themeprovider.dart';
import 'splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeProvider(),
        ),
      ],
      child: Builder(
        builder: (context) {
          final themeProvider = Provider.of<ThemeProvider>(context);

          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',

            themeMode: themeProvider.themeMode,

            theme: ThemeData(
              brightness: Brightness.light,
              primarySwatch: Colors.blue,
            ),

            darkTheme: ThemeData(
              brightness: Brightness.dark,
            ),

            routerConfig: _router,
          );
        },
      ),
    );
  }
}

/// ----------------------
/// GO ROUTER CONFIG
/// ----------------------

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: "/",
      builder: (context, state) => const Splashscreen(),
    ),
    GoRoute(
      path: "/login",
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: "/signup",
      builder: (context, state) => const SignUpScreen(),
    ),
    GoRoute(
      path: "/home",
      builder: (context, state) => const Homepage(),
    ),
  ],
);
