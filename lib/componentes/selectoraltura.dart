import 'package:calculoimc/core/colores.dart';
import 'package:flutter/material.dart';


class SelectorAltura extends StatefulWidget {

  final double seleccionarAltura;
  final Function(double) onCambioAltura;
  const SelectorAltura({super.key, required this.seleccionarAltura, required this.onCambioAltura});


  @override
  State<SelectorAltura> createState() => _SelectorAlturaState();
}

class _SelectorAlturaState extends State<SelectorAltura> {
  double altura =170;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 16,
        right: 16
      ),
      child: Container(
         decoration: BoxDecoration(
          color:AppColors.fondoComponentes,
          borderRadius: BorderRadius.circular(20)
          ),
        child: Column(
          children: [
            //titulo
            Text("Altura", style: TextStyle(color: Colors.white, fontSize: 24),),
            Text("${widget.seleccionarAltura.toStringAsFixed(0)} Cm", style: TextStyle(color: Colors.white,
             fontSize: 20, fontWeight: FontWeight.bold),),
            Slider(value:widget.seleccionarAltura , onChanged: (nuevaAltura){
              setState(() {
                widget.onCambioAltura(nuevaAltura);
              });
            },
            min:150,
            max:220,
            divisions:70,
            label: "$altura",
            activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}