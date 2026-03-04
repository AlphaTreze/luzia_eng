import 'package:flutter/material.dart';

class InputPadraoSenha extends StatelessWidget {
  bool obscurePassword = true;
  final VoidCallback onPressed;
  InputPadraoSenha({super.key,
    required this.obscurePassword,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return                 TextField(
                  obscureText: obscurePassword,
                  style: const TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey.shade300,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: onPressed
                    ),
                  ),
                );
  }
}