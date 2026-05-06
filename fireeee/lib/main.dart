import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Importante!
import 'messagesFirestore.dart'; 

void main() async {
  // Estas duas linhas são obrigatórias:
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); 
  
  runApp(MaterialApp(
    home: MensagensFirestore("SeuNome", "NomeAmigo"),
  ));
}