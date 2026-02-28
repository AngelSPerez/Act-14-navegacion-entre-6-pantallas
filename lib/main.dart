import 'package:flutter/material.dart';
import 'pantallas/carga_pantalla.dart';
import 'pantallas/bienvenida_pantalla.dart';
import 'pantallas/registro_pantalla.dart';
import 'pantallas/lista_pantalla.dart';
import 'pantallas/detalle_pantalla.dart';
import 'pantallas/perfil_pantalla.dart';

void main() {
  runApp(const RecipeReciveApp());
}

class RecipeReciveApp extends StatelessWidget {
  const RecipeReciveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RecipeRecive',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/register': (context) => const RegisterScreen(),
        '/recipes': (context) => const RecipesListScreen(),
        '/recipe-detail': (context) => const RecipeDetailScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}
