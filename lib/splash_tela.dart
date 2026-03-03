import 'dart:async';
import 'package:flutter/material.dart';
import 'login_tela.dart';

class SplashTela extends StatefulWidget {
  const SplashTela({super.key});

  @override
  State<SplashTela> createState() => _SplashTelaState();
}

class _SplashTelaState extends State<SplashTela> {

  // 🎨 CORES DO PADRÃO
  static const Color corFundo = Color(0xFF1B1B2B);
  static const Color corDourado = Color(0xFFD4AF37);

  @override
  void initState() {
    super.initState();

    // ⏱ tempo da splash
    Timer(const Duration(seconds: 5), () {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginTela(),
        ),
      );

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: corFundo,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset(
              'assets/logo.png',
              width: 220,
            ),

            const SizedBox(height: 80),

            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: corDourado,
              ),
            ),
          ],
        ),
      ),
    );
  }
}