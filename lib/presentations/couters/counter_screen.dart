import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => CounterScreenState();
}

class CounterScreenState extends State<CounterScreen> {
  int counter = 0;

  //establecemos diferentes metodos para cada accion
  void increment() {
    setState(() {
      counter += 1;
    });
  }

  void decrement() {
    setState(() {
      if (counter > 0) {
        counter -= 1;
      }
    });
  }

  void refresh() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Center(
              child: const Text(
            "Just a Counter",
            style: TextStyle(color: Colors.white),
          )),
         
          backgroundColor: const Color.fromARGB(255, 0, 150, 60),
        ),
        backgroundColor: Colors.white,
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            customFloataction(const Icon(Icons.plus_one, color: Colors.white,), increment ,Colors.green,),
            customFloataction(const Icon(Icons.exposure_minus_1_outlined, color: Colors.white,), decrement, Colors.red),
            customFloataction(const Icon(Icons.refresh, color: Colors.white,), refresh, Colors.amber),
           
          
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                counter.toString(),
                style:
                    const TextStyle(fontSize: 100, fontWeight: FontWeight.w400),
              ),
              counter < 2 ? Text("Clic") : Text("Clics"),
            ],
          ),
        ));
  }

// tipos de botones 1 = incrementar, 2 = descrementar, 3 = refresh
//recibir icon como parametro
//recibir funcion como parametro (la funcion incremente , decremento y refress separadas)
  Widget customFloataction(Widget IconButton,VoidCallback onPressedFuntion, Color BottonBackgroundColor) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: FloatingActionButton(
        shape: const StadiumBorder(), //forma redondeada
        enableFeedback: true, 
        onPressed: onPressedFuntion,
        backgroundColor: BottonBackgroundColor,
        child: IconButton,
      ),
    );
  }
}
