import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/buttons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yupanqui Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Calculadora de Valery'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: [
            Text("1"),
            Text("1"),
            Row(
              children: [
                BtnDark(simbolo: "C"),
                BtnDark(simbolo: "AC"),
                BtnDark(simbolo: "%"),
                BtnSign(hola: "÷"),
              ],
            ),
            Row(
              children: [
                BtnLight(numero: "7", onClick: (String numero){
                  print("Main: $numero");
                  },),
                BtnLight(numero: "8", onClick: (String numero){
                  print("Main: $numero");
                  },),
                BtnLight(numero: "9", onClick: (String numero){
                  print("Main: $numero");
                  },),
                BtnSign(hola: "X"),
              ],
            ),
            Row(
              children: [
                BtnLight(numero: "4", onClick: (String numero){print("Main: $numero");},),
                BtnLight(numero: "5", onClick: (String numero){print("Main: $numero");},),
                BtnLight(numero: "6", onClick: (String numero){print("Main: $numero");},),
                BtnSign(hola: "-"),
              ],
            ),
            Row(
              children: [
                BtnLight(numero: "1", onClick: (String numero){print("Main: $numero");},),
                BtnLight(numero: "2", onClick: (String numero){print("Main: $numero");},),
                BtnLight(numero: "3", onClick: (String numero){print("Main: $numero");},),
                BtnSign(hola: "+"),
              ],
            ),
            Row(
              children: [
                BtnLight(numero: "±", onClick: (String numero){print("Main: $numero");},),
                BtnLight(numero: "0", onClick: (String numero){print("Main: $numero");},),
                BtnLight(numero: ".", onClick: (String numero){print("Main: $numero");},),
                BtnSign(hola: "="),
              ],
            ),
            
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
