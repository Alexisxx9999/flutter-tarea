import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          
          const SizedBox(height: 20),
          const Text(
            "Bienvenido a Mi app Demo",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "My name is Alexis Velez : thanks for visited me",
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
