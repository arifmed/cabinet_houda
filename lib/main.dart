import 'package:docteurhouda/features/auth/presentation/login_screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Docteur CHAFIQ HOUDA',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),

      debugShowCheckedModeBanner: false,
      home: const LoginScreen(),
    );
  }
}
