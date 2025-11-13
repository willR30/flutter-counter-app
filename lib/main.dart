import 'package:flutter/material.dart';
import 'package:primer_app/presentations/couters/counter_screen.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.green, //se establece una paleta de colores a travez de uno principa;
        useMaterial3: true, //se habilita el material 3 por defecto la nueva versin de flutter ya lo incluye
      ) ,
      home: const  CounterScreen(),
    );
  }

}