import 'package:flutter/material.dart';
//import 'package:luzia_eng/login_tela.dart';
import 'package:luzia_eng/splash_tela.dart';
//import 'package:luzia_eng/regimento_tela.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  debugShowCheckedModeBanner: false,
  home: const SplashTela(),
    );
  }
}
