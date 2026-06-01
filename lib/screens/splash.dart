import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState(); // acho que fiz algo de errado... https://dart.dev/tools/linter-rules/use_build_context_synchronously

    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return; // hum interessantu hehe
       Navigator.pushReplacementNamed(context, '/login'); // Navega para a tela de login após alguns segundos
      // Navigator.pushReplacementNamed(context, '/home'); // Navega para a tela de home após gugu segundos // test pra v'e se tava funcionando mesmo °u°
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("RatterBank", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold))), // Acho engraçado que o nome do banco é RatterBank. Banco de ratos, talvez eu não tenha sido tão criativo assim, mas gostei do nome :D
    );
  }
}