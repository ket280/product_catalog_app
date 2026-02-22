import 'package:flutter/material.dart';
import '../main.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const MainScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset("lib/assets/images/background.jpg", fit: BoxFit.cover)),
          Container(color: Color.fromARGB(128, 0, 0, 0), // 128 = opacité (~0.5)

),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFFD4AF37), width: 3)),
                      child: const CircleAvatar(radius: 60, backgroundImage: AssetImage("lib/assets/images/logo.png")),
                    ),
                    const SizedBox(height: 20),
                    const Text("LUXE CATALOG", style: TextStyle(color: Color(0xFFD4AF37), fontSize: 28, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 40),
                    TextFormField(
                      controller: _emailController,
                      decoration: const InputDecoration(labelText: "Email", filled: true, fillColor: Colors.white10),
                      validator: (v) => (v == null || !v.contains('@gmail.com')) ? "Email invalide" : null,
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      obscureText: true,
                      decoration: const InputDecoration(labelText: "Mot de passe", filled: true, fillColor: Color.fromARGB(26, 255, 255, 255)),
                      validator: (v) => (v == null || v.length < 6) ? "Mot de passe trop court" : null,
                    ),
                    const SizedBox(height: 40),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD4AF37), minimumSize: const Size(double.infinity, 50)),
                      onPressed: _login,
                      child: const Text("Se connecter", style: TextStyle(color: Colors.black)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}