import 'package:calculoimc/core/colores.dart';
import 'package:flutter/material.dart';

class IMCresultados  extends StatelessWidget {
  final double altura;
  final int peso;
  const IMCresultados ({super.key, required this.altura, required this.peso});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.fondoComponentes,
      appBar: barra(),  
      body: cuerpito(context),
    );
  }

  Padding cuerpito(BuildContext context) {
    double alturaFinal = altura / 100;
    double IMCresultados = peso / (alturaFinal * alturaFinal);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
      children: [
        Text("Tus resultados" , style: TextStyle(fontSize: 26, color: Colors.white),),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(
               top: 32,
              bottom: 32,
              left: 16,
              right: 16,
            ),
            child: Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.fondoComponenteSelecionado,
                borderRadius: BorderRadius.circular(20)
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(getTitulo(IMCresultados), style: TextStyle( fontSize: 34,fontWeight: FontWeight.w600, color: getColorbyEstado(IMCresultados),)),
                  Text(IMCresultados.toStringAsFixed(2),style: TextStyle( fontSize: 54, color: Colors.white, fontWeight: FontWeight.w600)),
                  Text(getDescripcion(IMCresultados), style: TextStyle( fontSize: 24, color: Colors.white,fontWeight: FontWeight.w600,))
                ],
              )
            ),
          ),
        ),

        SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
          onPressed:() {},
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            backgroundColor: WidgetStatePropertyAll(AppColors.primary),
          ),
          child: Text('regresar',  style: TextStyle(fontSize: 20, color: Colors.white)),),
        )
      ],
      ),
    );
  }

  AppBar barra() { return AppBar(
  title: Text("Resultados IMC"),
  backgroundColor: AppColors.primary,
  foregroundColor: AppColors.fondo 
  );
}

  Color? getColorbyEstado(double IMCresultados) {
   return switch (IMCresultados){
      < 18.4 => Colors.blue,
      < 24.9 => Colors.green,
      < 29.9 => Colors.orange,
      _ => Colors.red,
    };
  }

  String getTitulo(double IMCresultados) {
    return switch (IMCresultados){
      < 18.4 => "Bajo peso",
      < 24.9 => "Normal",
      < 29.9 => "Sobre peso",
      _ => "Obeso",
    };
  }

  String getDescripcion(double IMCresultados) {
      return switch (IMCresultados){
      < 18.4 => "Tienes un peso inferior al nomal",
      < 24.9 => "Tienes un peso normal",
      < 29.9 => "Tienes sobre peso",
      _ => "Tienes obesidad"
      };
  }
}

