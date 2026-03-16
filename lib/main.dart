import 'package:app_saldo_mais/modules/auth/presentatios/pages/initial_page.dart';
import 'package:app_saldo_mais/modules/auth/presentatios/pages/login_page.dart';
import 'package:app_saldo_mais/modules/auth/presentatios/pages/registration_page.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primaryColor: Colors.green),
      initialRoute: '/initial',
      routes: {
        '/initial': (_) => const InitialPage(),
        '/login': (_) => const LoginPage(),
        '/register': (_) => const RegistrationPage(),
      },
    );
  }
}
