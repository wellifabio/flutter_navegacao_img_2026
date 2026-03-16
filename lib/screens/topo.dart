import 'package:flutter/material.dart';

class Topo extends StatelessWidget {
  const Topo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Página topo"),),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Página anterior"),
            ),
          ),
        ],
      ),
    );;
  }
}