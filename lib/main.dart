import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneaka_sa/models/cart.dart';
import 'package:sneaka_sa/pages/home_page.dart';
import 'package:sneaka_sa/pages/intro_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Cart(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPage(),
      routes: {'/homepage': (context) => HomePage()},
    );
  }
}
