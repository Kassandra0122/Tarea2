import 'package:flutter/material.dart';
import 'package:tarea2/widget/pagina2.dart';
import 'package:tarea2/widget/pagina3.dart';

class Pagina1 extends StatefulWidget {
  const Pagina1({super.key});

  @override
  State<StatefulWidget> createState() {
    return Clase();
  }
}

class Clase extends State<Pagina1> {
  final _llave = GlobalKey<FormState>();
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();

  void validar() {
    if (_llave.currentState?.validate() ?? false) {
      final numero1 = int.parse(num1.text);
      final numero2 = int.parse(num2.text);

      if (numero1 > numero2) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Pagina2(numero: numero1)),
        );
      } else if (numero2 > numero1) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Pagina3(numero: numero2)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Los números no deben ser iguales')),
        );
      }
    }
  }

  String? aplicarValidacion(String? valor) {
    if (valor == null || valor.isEmpty) {
      return 'Campo vacío';
    }
    final exp = RegExp(r'^[0-9]+$');
    if (!exp.hasMatch(valor)) {
      return 'Ingresa solo números';
    }
    if (num1.text == num2.text) {
      return 'Los números no deben ser iguales';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('NÚMEROS NO IGUALES'),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Form(
        key: _llave,
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Card(
                elevation: 15,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: num1,
                        decoration: InputDecoration(
                          labelText: 'Número 1',
                          border: OutlineInputBorder(),
                        ),
                        validator: aplicarValidacion,
                      ),
                      TextFormField(
                        controller: num2,
                        decoration: InputDecoration(
                          labelText: 'Número 2',
                          border: OutlineInputBorder(),
                        ),
                        validator: aplicarValidacion,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                color: Colors.purpleAccent,
                child: Padding(
                  padding: const EdgeInsets.only(top: 80, bottom: 80),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: validar,
                      child: Text('Aceptar'),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
