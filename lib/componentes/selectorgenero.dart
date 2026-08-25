import 'package:calculoimc/core/colores.dart';
import 'package:calculoimc/core/estilostexto.dart';
import 'package:flutter/material.dart';

class SelectorDeGenero extends StatefulWidget {
  const SelectorDeGenero({super.key});

  @override
  State<SelectorDeGenero> createState() => _SelectorDeGeneroState();
}

class _SelectorDeGeneroState extends State<SelectorDeGenero> {
  String? selectorGenero;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //hombre
        Expanded(
          child: GestureDetector(
             onTap: (){
              setState(() {
                selectorGenero ="Hombre";
              });
            },
            child: Padding(
            
              padding: const EdgeInsets.only(
                top:16,
                bottom: 16,
                left: 16,
                right: 8
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: selectorGenero =="Hombre"
                  ?AppColors.fondoComponenteSelecionado
                  :AppColors.fondoComponentes,
                  borderRadius: BorderRadius.circular(20)
                ),
              
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Image.asset("assets/images/male.png", height: 100,),
                      Text("Hombre", style: Estilostexto.colortexto),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        //mujer

        Expanded(
          child: GestureDetector(
            onTap: (){
              setState(() {
                selectorGenero ="Mujer";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                top:16,
                bottom: 16,
                left: 8,
                right: 16
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: selectorGenero =="Mujer"
                  ?AppColors.fondoComponenteSelecionado
                  :AppColors.fondoComponentes,
                  borderRadius: BorderRadius.circular(20)
                ),
              
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Image.asset("assets/images/female.png", height: 100,),
                      Text("Mujer", style: Estilostexto.colortexto),
                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}