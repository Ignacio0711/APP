# APP
## Resolucion del trabajo de Opciones

### Clase Colores
```dart
import 'package:flutter/material.dart';

class Colores {
  static const Color rojo = Color.fromARGB(255, 250, 3, 3);
  static const Color azul = Color(0xFF044EA3);
  static const Color verde = Color.fromARGB(255, 17, 196, 1);
  static const Color blanco = Color(0xFFFFFFFF);
  static const Color gris = Color.fromARGB(255, 94, 92, 92);
}
```

### Clase Container
```dart
import 'package:flutter/material.dart';

class Figuras {
  static Widget rectangulo(
    double ancho,
    double alto,
    Color color,
    String text,
  ) {
    return Center(
      child: Container(
        height: ancho,
        width: alto,
        color: color,
        margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        alignment: Alignment.center,
        child: Text(text),
      ),
    );
  }
}

```

### Clase Main
```dart
import 'package:app_opciones/colores.dart';
import 'package:app_opciones/container.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: Index());
  }
}

class Index extends StatelessWidget {
  const Index({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Center(child: Text("Trivia Base")),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Figuras.rectangulo(200,400,Colores.blanco,
            "¿Cual es el oceano mas grande del mundo?",
            ),
            Figuras.rectangulo(100,400,Colores.azul,
              "Oceano Pacifico          >",
            ),
            Figuras.rectangulo(100,400,Colores.rojo,
              "Oceano Atlantico         >",
            ),
            Figuras.rectangulo(100,400,Colores.verde,
              "Oceano Indico            >",
            ),
          ],
        ),
      ),
    );
  }
}
```