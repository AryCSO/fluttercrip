import 'package:flutter/material.dart';
import 'package:flutter_cripto/myApp.dart'; //importar biblioteca da classe 'MyApp'
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp());

  await Firebase.initializeApp();
  var collection =  FirebaseFirestore.instance.collection('Coin');
  collection.doc().set({
    'icone': 'lib/images/bitcoin.png',
    'nome': 'Bitcoin',
    'sigla': 'BTC',
    'preco': '163.603'
  });
}