import 'package:flutter/material.dart';

class Butumbunitu extends StatelessWidget {
  final Function()? onTap; 

  const Butumbunitu({super.key, required this.onTap, required ElevatedButton child});
  @override
  Widget build(BuildContext context){
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(25),
        margin: const EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 224, 131, 162),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Center(
          child: Text("Entrar",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}