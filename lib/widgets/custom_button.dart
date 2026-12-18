import 'package:flutter/material.dart';

 Widget botao({required String texto, required VoidCallback onPressed, required Color cor}) {
    return Padding(
        padding: const EdgeInsets.all(5),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: cor,
            padding: const EdgeInsets.all(5),
          ),
          onPressed: onPressed,
          child: Text(texto,style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255))),
        ),
    );
  }