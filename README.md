# Navegacao

Projeto simples com três telas e pilha de navegação e utilização de imagens interna
![Pilha](./assets/info/pilha.png)

## Passo a passo de como iniciar um novo projeto com navegação de telas
CTRL + Shift + P -> Flutter: new Project, Empty ..., Escolha a pasta, de um nome
- Crie a seguinte estura de arquivos
```
lib
    main.dart
    screens
        base.dart
        meio.dart
        topo.dart
```
- Para que possamos utilizar imagens internas no App, precisamos criar a pasta **assets** na raiz do projeto e apontar para ela no arquivo pubspec.yaml, acrescente o código a seguir no final do arquivo.

```yaml
  assets:
    - assets/
```
Ficará semelhante ao código a seguir.
```yaml
name: navegacao
description: "A new Flutter project."
publish_to: 'none'
version: 0.1.0+1

environment:
  sdk: ^3.11.0

dependencies:
  flutter:
    sdk: flutter

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0

flutter:
  uses-material-design: true
  assets:
    - assets/
```
Edite os arquivos a seguir conforme os códigos respectivos:
- main.dart
```dart
import 'package:flutter/material.dart';

import 'screens/base.dart';

void main(){
  runApp(MaterialApp(title:'Estudo de navegacao', home: Base()));
}
```
- screens/base.dart
```dart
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
```
- screens/meio.dart
```dart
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

```
- screens/topo.dart
```dart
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
```
### Resultado
![Screenshot](./assets/info/screenshot.png)

## Passo a passo para testar este códico
- 1 Clone este repositório.
- 2 Abra com VsCode, instale as dependências e execute o lib/main.dart
```bash
flutter pub get
flutter run
```
