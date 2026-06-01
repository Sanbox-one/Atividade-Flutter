import 'package:flutter/material.dart';
import 'screens/splash.dart';
import 'screens/login.dart';
import 'screens/home.dart';
import 'screens/noqueto.dart';
import 'screens/transfer.dart';
import 'screens/queto.dart';
import 'screens/inqueto.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const SplashScreen(), 
  '/login': (context) => LoginScreen(),
  '/home': (context) => const HomeScreen(),
  '/home/transfer': (context) => const Transfer(),
  '/home/quetos': (context) => const QuetoMain(),
  '/home/quetos/USD': (context) => const QueijoScreen(),
  '/home/quetos/EUR': (context) => const QueijoScreen2(),
  // '/settings': (context) => const SettingsScreen(),
  // Adicione outras rotas aqui conforme necessário
}; 