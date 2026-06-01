import 'package:flutter/material.dart';
import 'routes.dart';


void main() async{
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
// This widget is the root of your application. ONe MOre ONe is Electric Boogaloo :D
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primaryColor: const Color(0xFFF48FB1), // FOgo rosa, porque é o que tem a ver com ratos :D
        scaffoldBackgroundColor: Colors.grey[300], // cinza 

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF48FB1),
          centerTitle: false,
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[400], // Botões cinza escuro/médio
            foregroundColor: Colors.white,
          ),
        ),
      ),

      debugShowCheckedModeBanner: false,
      initialRoute: '/', // noooooooooooo! LA poleccia nooooooo! -_-' (O inicial na tela de splash)
      routes: appRoutes, // as rotas do app, definidas em routes.dart... Não sei se o app funciona, pois meu celular queimou.
    );
  }
}

// Me arrempendo de ter feito só essa bomba, mas não tem o que fazer

