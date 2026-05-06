import 'package:app_cara_ou_coroa/Resultado.dart';
import 'package:flutter/material.dart';
import 'dart:math';

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {



  void _exibirResultado(){


    var itens = ["cara", "coroa"];
    var numero = Random().nextInt(itens.length);
    var resultado = itens[numero];


      Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Resultado(resultado)
          ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff61bd86),
       body:Container(
         child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.stretch,
           children: [
             Image.asset("imagens/logo.png"),
             GestureDetector(
               onTap: _exibirResultado,
               child: Image.asset("imagens/botao_jogar.png"),
             )
           ],
         ),
       ),
    );
  }
}
