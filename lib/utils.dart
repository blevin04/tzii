import 'package:flutter/material.dart';

// Helper for text fields
// Helper for text fields
Widget buildGlassTextField(
  TextEditingController controller,
  String hint,
  IconData icon, {
  bool isNumber = false,
}) {
  return TextField(
    controller: controller,
    style: TextStyle(color: Colors.white),
    keyboardType: isNumber ? TextInputType.number : TextInputType.text,
    decoration: InputDecoration(
      prefixIcon: Icon(icon, color: Colors.white54),
      filled: true,
      fillColor: Colors.black.withOpacity(0.2),
      labelText: hint,
      labelStyle: TextStyle(color: Colors.white70),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.white10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.white, width: 1),
      ),
    ),
  );
}
