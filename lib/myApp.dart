import 'package:flutter_cripto/Pages/coin.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget { 
  const MyApp({super.key}); 

  @override
  Widget build(BuildContext context) { //Build: Widget contrutor responsável por contruir a pagina
    return MaterialApp(
      title: 'DBCoin', //Titulo presente da barra ou na Guia de um navegador
      debugShowCheckedModeBanner: false, //Remove selo de Debug
      theme: ThemeData(
        primaryColor: Colors.blue,
      ),
      home: CoinPage(), //Primeira página da tela (Chama 'CoinPage' presente em 'Coin.dart')
    );
  }
}