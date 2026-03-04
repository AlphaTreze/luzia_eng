import 'dart:async';
import 'package:flutter/material.dart';
import 'package:luzia_eng/utils/cores.dart';
import 'login_tela.dart';

class SplashTela extends StatefulWidget {
  const SplashTela({super.key});

  @override
  State<SplashTela> createState() => _SplashTelaState();
}

class _SplashTelaState extends State<SplashTela> {

  @override
  void initState() {
    super.initState();

    // ⏱ tempo da splash (lembrar de alterar o tempo)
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
      backgroundColor: Cores.CINZA_FUNDO,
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
                color: Cores.BEGE_LOADING,
              ),
            ),
          ],
        ),
      ),
    );
  }
}