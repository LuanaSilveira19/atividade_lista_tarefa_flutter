import 'package:flutter/material.dart';

class Editor extends StatelessWidget {
  final TextEditingController controlador;
  final String rotulo;
  final String hint;
  final IconData? icone;
  Editor(this.controlador, this.rotulo, this.hint, [this.icone]);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: controlador,
        style: const TextStyle(
          fontSize: 18.0,
          color: Color(0xFF4A2E2A), // texto principal
        ),
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xFFF3E7E3), // fundo do campo
          icon: icone != null
              ? Icon(
                  icone,
                  color: Color(0xFFA14F3D), // terracota
                )
              : null,

          labelText: rotulo,
          labelStyle: const TextStyle(color: Color(0xFFA14F3D)),
          hintText: hint,
          hintStyle: const TextStyle(color: Color(0xFF8C5A50)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD8B4A8), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFA14F3D), width: 2),
          ),
        ),
      ),
    );
  }
}
