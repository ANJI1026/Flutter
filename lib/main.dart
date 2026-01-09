import 'package:flutter/material.dart';
import 'package:flutter_project/login.dart';
import 'screens/map_screen.dart'; // ✅ Make sure this file exists

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: 'map', // ✅ Start directly on map screen
    routes: {
      'login': (context) => MyLogin(),
      'map': (context) => MapScreen(), // ✅ Use `const` if your widget allows
    },
  ));
}
