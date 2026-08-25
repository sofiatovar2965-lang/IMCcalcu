import 'core/colores.dart';
import 'pantallas/pantallainicio.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: AppColors.fondo,
        appBar: AppBar(
          backgroundColor: AppColors.primary ,
          foregroundColor: AppColors.accent ,
          title: Text("Calculo IMC"),
        ),
        body: PantallaInicio(),
        
      ),
    );
  }
}