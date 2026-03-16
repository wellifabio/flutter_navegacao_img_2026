import 'package:flutter/material.dart';

import 'base.dart';
import 'topo.dart';

class Meio extends StatelessWidget {
  const Meio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Página do meio")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 20.0,
        children: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => Base()),
              ),
              child: Text("Página anterior"),
            ),
          ),
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Topo()),
              ),
              child: Text("Próxima Página"),  
            ),
          ),
        ],
      ),
    );
  }
}
