import 'package:flutter/material.dart';
import 'usuario.dart';

class RegisterPage extends StatefulWidget {
  final List<Usuario> usuarios;
  const RegisterPage({super.key, required this.usuarios});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final loginCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final nombreCtrl = TextEditingController();
  final correoCtrl = TextEditingController();

  void registrar() {
    if (loginCtrl.text.isEmpty ||
        passCtrl.text.isEmpty ||
        nombreCtrl.text.isEmpty ||
        correoCtrl.text.isEmpty) {
      _showMsg('Todos los campos son obligatorios');
      return;
    }

    widget.usuarios.add(Usuario(
      login: loginCtrl.text,
      password: passCtrl.text,
      nombre: nombreCtrl.text,
      correo: correoCtrl.text,
    ));

    _showMsg('Usuario registrado correctamente');
    Navigator.pop(context);
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    const morado = Color(0xFF7E57C2);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FB),
      appBar: AppBar(
        backgroundColor: morado,
        title: const Text('Registro de Usuario'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_add, size: 70, color: morado),
            const SizedBox(height: 12),
            _input(loginCtrl, 'Login', false),
            const SizedBox(height: 8),
            _input(passCtrl, 'Password', true),
            const SizedBox(height: 8),
            _input(nombreCtrl, 'Nombre completo', false),
            const SizedBox(height: 8),
            _input(correoCtrl, 'Correo electrónico', false),
            const SizedBox(height: 16),

            // 🔹 Botones más pequeños
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton.icon(
                onPressed: registrar,
                icon: const Icon(Icons.check_circle_outline, size: 18),
                label: const Text('Agregar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: morado,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.cancel_outlined, size: 18),
                label: const Text('Cancelar'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade600,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(TextEditingController controller, String label, bool isPassword) {
    const morado = Color(0xFF7E57C2);
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: morado),
        contentPadding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: morado, width: 2),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
