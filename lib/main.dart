import 'package:flutter/material.dart';
import 'package:lista_tarefas/screens/lista_tarefa.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    MaterialApp(
      home: ListaTarefa(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF9F3F1),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color(0xFFC6BDE5),
          brightness: Brightness.light,
        ),
        textTheme: TextTheme(
          displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(
            fontSize: 30,
            fontFamily: GoogleFonts.lato().fontFamily,
            fontStyle: FontStyle.italic,
          ),
        ),
      ),
    ),
  );
}
