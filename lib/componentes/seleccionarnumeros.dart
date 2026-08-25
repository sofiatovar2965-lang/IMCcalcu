import 'package:calculoimc/core/colores.dart';
import 'package:flutter/material.dart';

class SelectorNumeros extends StatefulWidget {
  final String titulo;
  final int valor;
  final Function()onIncrement;
  final Function()onDecrement;
  
  const SelectorNumeros({super.key,
  required this.titulo,
  required this.valor,
  required this.onIncrement, 
  required this.onDecrement,
  });

  @override
  State<SelectorNumeros> createState() => _SelectorNumerosState();
}

class _SelectorNumerosState extends State<SelectorNumeros> {
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color:AppColors.fondoComponentes,
          borderRadius: BorderRadius.circular(20)
          ),

      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Text(widget.titulo, style: TextStyle(color: Colors.white, fontSize: 24),),
            Text(widget.valor.toString(), style: TextStyle(color: Colors.white, fontSize: 20),),
            Text(""),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: null,
                  onPressed: (){
                  widget.onDecrement();
                },
                shape: CircleBorder(),
                backgroundColor: AppColors.primary,
                child: Icon(Icons.remove, color: Colors.white),
                ),
                
                SizedBox(width: 16,),

                FloatingActionButton(
                  heroTag: null,
                  onPressed: (){
                  widget.onIncrement();
                },
                shape: CircleBorder(),
                backgroundColor: AppColors.primary,
                child: Icon(Icons.add, color: Colors.white),
                )
              ],
            ),
          ],
        ),
      ),
    );

  }
}