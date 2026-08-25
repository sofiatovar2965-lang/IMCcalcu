import 'package:calculoimc/componentes/seleccionarnumeros.dart';
import 'package:calculoimc/componentes/selectoraltura.dart';
import 'package:calculoimc/componentes/selectorgenero.dart';
import 'package:calculoimc/core/colores.dart';
import 'package:calculoimc/pantallas/pantallasresultados.dart';
import 'package:flutter/material.dart';

class PantallaInicio extends StatefulWidget {
  const PantallaInicio({super.key});

  @override
  State<PantallaInicio> createState() => _PantallaInicioState();
}

class _PantallaInicioState extends State<PantallaInicio> {
  int seleccionarEdad = 20;
  int seleccionarPeso = 60;
  double seleccionarAltura = 150;
  

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [Expanded(child: SelectorDeGenero()),
        Expanded(
          child: SelectorAltura(
            seleccionarAltura: seleccionarAltura,
            onCambioAltura: (nuevaAltura){
              setState(() {
                seleccionarAltura: nuevaAltura;
              });
            }
          )),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
            Expanded(child: SelectorNumeros(titulo: "Peso",
            valor: seleccionarPeso,
            onIncrement: () {
              setState(() {
                seleccionarPeso++;
              });
            },
            onDecrement:(){
              setState(() {
                seleccionarPeso--;
              });
            }
            
            )),
            SizedBox(width: 16,),
            Expanded(child: SelectorNumeros(titulo: "Edad",
            valor: seleccionarEdad,
             onIncrement: () {
              setState(() {
                seleccionarEdad++;
              });
            },
              onDecrement:(){
              setState(() {
                seleccionarEdad--;
              });
            }
            ))
            ],
          ),
        ),
        Spacer(),


        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => IMCresultados(
                  altura: seleccionarAltura,
                  peso: seleccionarPeso,
                )),
              );
            },
            style: ButtonStyle(
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(
                  borderRadius :BorderRadiusGeometry.circular(8))
              ),
              backgroundColor: WidgetStateProperty.all(AppColors.primary)
            ),
             child: Text("Calcular", style: TextStyle(color: Colors.white, fontSize: 24)))),
        )
      ],
    );
  }
}