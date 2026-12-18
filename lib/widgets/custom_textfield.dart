import 'package:flutter/material.dart';

Widget texto({required String label, required TextEditingController controller, required IconData icon}) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(),
          prefixIcon: Icon(icon)
        ),
      ),
    );
  }