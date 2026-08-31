import 'package:flutter/material.dart';

void main() {
  runApp(const MiAppAsincrona());
}

class MiAppAsincrona extends StatefulWidget {
  const MiAppAsincrona({super.key});

  @override
  State<MiAppAsincrona> createState() => _MiAppAsincronaState();
}

class _MiAppAsincronaState extends State<MiAppAsincrona> {
  int a = 2;
  int b = 4;
  int c = 6;
  int result = 0;
  String _mensaje = "Presioná el botón para pedir una frase";
  bool _cargando = false;

  Future<void> _obtenerFraseDelServidor() async {
    setState(() {
      _cargando = true; // spinner de carga
    });

    await Future.delayed(const Duration(seconds: 3));

    setState(() {
      _mensaje =
          "¡La única forma de aprender un nuevo lenguaje de programación es escribir programas en él! 🚀";
      _cargando = false; // Ocultamos el spinner
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Ejemplo Asincrónico Simple')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 2. LA UI REACCIONA SEGÚN EL ESTADO
                if (_cargando)
                  const CircularProgressIndicator()
                else
                  Text(
                    _mensaje,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                const SizedBox(height: 30),

                // Botón para disparar la función asíncrona
                ElevatedButton(
                  onPressed: _cargando ? null : _obtenerFraseDelServidor,
                  child: const Text('Obtener Frase (espera 3s)'),
                ),
                Row(
                  children: [
                    Text(
                      'Numeros a multiplicar : $a y $c',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.deepOrange,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Resultado: $result',
                      style: const TextStyle(fontSize: 24),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          result = a * c;
                        });
                      },
                      child: Container(
                        height: 100,
                        width: 200,
                        color: Colors.pink,
                        child: const Center(
                          child: Text(
                            'Calcular Multipicacion',
                            style: TextStyle(color: Colors.white, fontSize: 20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
