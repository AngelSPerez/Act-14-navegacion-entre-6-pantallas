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
        '/': (context) => const Carga(),
        '/bienvenida': (context) => const Bienvenida(),
        '/registro': (context) => const Registro(),
        '/lista': (context) => const ListaPantalla(),
        '/detalle': (context) => const DetallePantalla(),
        '/perfil': (context) => const Perfil(),
      },
    );
  }
}
