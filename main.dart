import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Teste(),
  ));
}

class Teste extends StatefulWidget {
  @override
  State<Teste> createState() => _TesteState();
}

class _TesteState extends State<Teste> {
  int numero = Random().nextInt(5) + 1;
  String texto = 'Escolha um número';

  void verificar(int x) {
    setState(() {
      if (x == numero) {
        texto = 'Acertou!';
      } else {
        texto = 'Errou!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(texto),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextButton(
                  onPressed: () => verificar(1),
                  child: Text('1'),
                ),
                TextButton(
                  onPressed: () => verificar(2),
                  child: Text('2'),
                ),
                TextButton(
                  onPressed: () => verificar(3),
                  child: Text('3'),
                ),
                TextButton(
                  onPressed: () => verificar(4),
                  child: Text('4'),
                ),
                TextButton(
                  onPressed: () => verificar(5),
                  child: Text('5'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
