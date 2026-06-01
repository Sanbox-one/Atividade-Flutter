import 'package:flutter/material.dart';
// Esse arquivo é pra testar o TextField, mas eu não sei se ele funciona, porque isso queimou meu celular :D
// DECIdir criar um arquivo componentes... Porque achei legal me confundir ainda mais!

class MeumalditinhoTextField extends StatelessWidget{
  final controller; // controla nada
  final String hintText; // atacou meu rim
  final bool obscureText; // "bite me!" - Gustavo lima
  const MeumalditinhoTextField({super.key,
    required this.controller,
    required this.hintText,
    required this.obscureText,
  });

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.5),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          hintText: hintText,
        ),
      ),
    );
  }
}