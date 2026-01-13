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
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: '🖩 Calculadora de Valery'),
    );
  }
}
//hola

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _ctrlDisplay = TextEditingController(text: "");
  double aux1 = 0;
  double aux2 = 0;
  String operacion = "";


  void addNumber(String numero) {
    setState(() {
      _ctrlDisplay.text = "${_ctrlDisplay.text}$numero";
    });
  }

  
  void setAux1(String sim) {
    if (_ctrlDisplay.text.isNotEmpty) {
      aux1 = double.parse(_ctrlDisplay.text);
    }
    operacion = sim;
    _ctrlDisplay.text = ""; 
  }


  void calcular() {
    if (_ctrlDisplay.text.isNotEmpty) {
      aux2 = double.parse(_ctrlDisplay.text);
    }
    double resultado = 0;
    if (operacion == "+") {
      resultado = aux1 + aux2;
    } else if (operacion == "-") {
      resultado = aux1 - aux2;
    } else if (operacion == "X") {
      resultado = aux1 * aux2;
    } else if (operacion == "÷") {
      if (aux2 != 0) {
        resultado = aux1 / aux2;
      } else {
        _ctrlDisplay.text = "Error"; 
        return;
      }
    }
    _ctrlDisplay.text = "${resultado}"; 
    aux1 = 0; 
    aux2 = 0; 
    operacion = ""; 
  }

 
  void clear() {
    setState(() {
      _ctrlDisplay.text = "";
      aux1 = 0;
      aux2 = 0;
      operacion = "";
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
            TextField(
              controller: _ctrlDisplay,
              decoration: InputDecoration(labelText: ''),
              readOnly: true,  
              style: TextStyle(fontSize: 36),
            ),
            Text(""),
            Text("BIENVENIDO :D"),
            Row(
              children: [
                BtnDark(simbolo: "C", onClick: (sim) {
                  clear(); 
                }),
                BtnDark(simbolo: "AC", onClick: (sim) {
                  clear(); 
                }),
                BtnDark(simbolo: "%", onClick: (sim) {

                }),
                BtnSign(
                  hola: "÷",
                  onClick: () {
                    setAux1("÷");
                  },
                ),
              ],
            ),
            Row(
              children: [
                BtnLight(
                  numero: "7",
                  onClick: addNumber,
                ),
                BtnLight(
                  numero: "8",
                  onClick: addNumber,
                ),
                BtnLight(
                  numero: "9",
                  onClick: addNumber,
                ),
                BtnSign(
                  hola: "X",
                  onClick: () {
                    setAux1("X");
                  },
                ),
              ],
            ),
            Row(
              children: [
                BtnLight(
                  numero: "4",
                  onClick: addNumber,
                ),
                BtnLight(
                  numero: "5",
                  onClick: addNumber,
                ),
                BtnLight(
                  numero: "6",
                  onClick: addNumber,
                ),
                BtnSign(
                  hola: "-",
                  onClick: () {
                    setAux1("-");
                  },
                ),
              ],
            ),
            Row(
              children: [
                BtnLight(
                  numero: "1",
                  onClick: addNumber,
                ),
                BtnLight(
                  numero: "2",
                  onClick: addNumber,
                ),
                BtnLight(
                  numero: "3",
                  onClick: addNumber,
                ),
                BtnSign(
                  hola: "+",
                  onClick: () {
                    setAux1("+");
                  },
                ),
              ],
            ),
            Row(
              children: [
                BtnLight(
                  numero: "±",
                  onClick: (String numero) {
                  },
                ),
                BtnLight(
                  numero: "0",
                  onClick: addNumber,
                ),
                BtnLight(
                  numero: ".",
                  onClick: addNumber,
                ),
                BtnSign(
                  hola: "=",
                  onClick: calcular,
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}