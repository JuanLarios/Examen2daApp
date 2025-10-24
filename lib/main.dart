import 'package:flutter/material.dart';
import 'login_page.dart';
import 'usuario.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Usuario> usuarios = [];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistema de Login',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: LoginPage(usuarios: usuarios),
    );
  }
}
