import 'package:flutter/material.dart';

import 'meio.dart';

class Base extends StatelessWidget {
  const Base({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 180, 220, 180),
        title: Text(
          'Estudo de Navegação',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20.0,
        children: [
          Center(
            child: Image.asset('assets/usuario.png', width: 200, height: 200),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Meio()),
              ),
              child: Text("Próxima Página"),
            ),
          ),
        ],
      ),
    );
  }
}
