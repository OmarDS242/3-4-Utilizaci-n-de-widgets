import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

//import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;

  const CustomText({
    Key? key,
    required this.text,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.fontSize,
    this.fontWeight,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: style ?? TextStyle(
        fontSize: fontSize ?? 16.0,
        fontWeight: fontWeight ?? FontWeight.normal,
        color: color ?? Theme.of(context).textTheme.bodyLarge?.color,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widgets con Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets en Flutter con una clase CustomText'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Ejemplo de Container con Text
            Container(
              padding: const EdgeInsets.all(16.0),
              margin: const EdgeInsets.only(bottom: 20.0),
              decoration: BoxDecoration(
                color: Colors.blue[100],
                borderRadius: BorderRadius.circular(10.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              // Llamamos a nuestra clase CustomText
              child: const CustomText(text: "Widget Text dentro de un Container", fontSize: 24.0, fontWeight: FontWeight.bold,  color: Colors.black,)              
            ),            
            Container(
              color: Colors.orange,
              padding: const EdgeInsets.all(10.0),
              child: const CustomText(text: "Un widget tipo row con tres columnas", fontSize: 24.0, fontWeight: FontWeight.bold,  color: Colors.black,)
            ),
            // Ejemplo de Row
            Container(
              margin: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    color: Colors.red,
                    padding: const EdgeInsets.all(5.0),
                    child: const CustomText(text: "Columna 1", fontSize: 22, fontWeight: FontWeight.bold,)
                  ),
                  Container(
                    color: Colors.green,
                    padding: const EdgeInsets.all(5.0),
                    child: const CustomText(text: "Columna 2", fontSize: 22, fontWeight: FontWeight.bold,)
                  ),
                  Container(
                    color: Colors.yellow,
                    padding: const EdgeInsets.all(5.0),
                    child: const CustomText(text: "Columna 3", fontSize: 22, fontWeight: FontWeight.bold,)
                  ),
                ],
              ),
            ),
            
            // Ejemplo de Column anidada
            Container(
              margin: const EdgeInsets.only(bottom: 20.0),
              padding: const EdgeInsets.all(10.0),
              color: Colors.amber[100],
              child: Column(
                children: [
                  const Text('Columna Anidada'),
                  const SizedBox(height: 10),
                  Container(
                    color: Colors.purple[100],
                    padding: const EdgeInsets.all(8.0),
                    child: const Text('Elemento 1'),
                  ),
                  const SizedBox(height: 5),
                  Container(
                    color: Colors.purple[200],
                    padding: const EdgeInsets.all(8.0),
                    child: const Text('Elemento 2'),
                  ),
                ],
              ),
            ),
            
            // Ejemplo de Stack
            Container(
              height: 150,
              width: 300,
              margin: const EdgeInsets.only(bottom: 20.0),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.teal[200],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  Positioned(
                    top: 20,
                    left: 20,
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      color: Colors.white.withOpacity(0.7),
                      child: const CustomText(text: 'Elemento Superior', fontWeight: FontWeight.bold),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      child: const CustomText(text: 'Elemento Inferior', color: Colors.white, fontWeight: FontWeight.bold),
                      // child: const Text(
                      //   'Elemento Inferior',
                      //   style: TextStyle(color: Colors.white),
                      // ),
                    ),
                  ),
                  const Center(
                    child: Text(
                      'Stack',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Datos de la mataria, actividad, alumno y asesor
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Diseño de Aplicaciones Móviles',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '3.4. Utilización de widgets',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Alumno: Omar Díaz Sandoval',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color.fromARGB(255, 67, 32, 241),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Asesor: Rocio Belén Rubio Treviño',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color.fromARGB(255, 171, 54, 19),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}