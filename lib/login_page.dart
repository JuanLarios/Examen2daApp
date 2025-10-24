import 'package:flutter/material.dart';
import 'register_page.dart';
import 'welcome_page.dart';
import 'usuario.dart';

class LoginPage extends StatefulWidget {
  final List<Usuario> usuarios;
  const LoginPage({super.key, required this.usuarios});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController userCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();

  void login() {
    if (userCtrl.text.isEmpty || passCtrl.text.isEmpty) {
      _showMsg('Por favor, completa todos los campos');
      return;
    }

    final usuarioEncontrado = widget.usuarios.firstWhere(
      (u) => u.login == userCtrl.text && u.password == passCtrl.text,
      orElse: () => Usuario(login: '', password: '', nombre: '', correo: ''),
    );

    if (usuarioEncontrado.login.isNotEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => WelcomePage(usuario: usuarioEncontrado),
        ),
      );
    } else {
      _showMsg('Usuario o contraseña incorrectos');
    }
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    const morado = Color(0xFF7E57C2);

    return Scaffold(
      backgroundColor: const Color(0xFFF9F6FB),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person, size: 70, color: morado),
            const SizedBox(height: 8),
            const Text(
              'Mi Blog · Login',
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: morado),
            ),
            const SizedBox(height: 16),
            _input(userCtrl, 'Usuario', false),
            const SizedBox(height: 10),
            _input(passCtrl, 'Contraseña', true),
            const SizedBox(height: 18),

            // 🔹 Botón de iniciar sesión más pequeño
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton.icon(
                onPressed: login,
                icon: const Icon(Icons.login, size: 18),
                label: const Text('Iniciar sesión'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: morado,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // 🔹 Botón para registrarse más pequeño
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => RegisterPage(usuarios: widget.usuarios),
                    ),
                  );
                },
                icon: const Icon(Icons.person_add, size: 18),
                label: const Text('Registrarse'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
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
