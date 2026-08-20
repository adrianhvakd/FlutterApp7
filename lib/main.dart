import 'dart:math';

import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyWidget()));

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _EstadoMiWidget();
}

class _EstadoMiWidget extends State<MyWidget> {
  String tituloApp = "Unidad 3-StatefulWidget";
  int num1 = 4, num2 = 2, res = 6;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tituloApp)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text('$num1', style: TextStyle(color: Colors.deepOrange,fontSize: 30)),
              Text('+', style: TextStyle(color: Colors.blue,fontSize: 30)),
              Text('$num2', style: TextStyle(color: Colors.green,fontSize: 30)),
              const Text('=', style: TextStyle(color: Colors.green,fontSize: 30)),
              Text('$res', style: TextStyle(color: Colors.lightGreenAccent,fontSize: 30)),
            ],
          ),
          SizedBox(height: 10),
          ElevatedButton(
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(Colors.blue),
            ),
            onPressed: (){
              setState(() {
                var rand = Random();
                num1 = rand.nextInt(100);
                num2 = rand.nextInt(100);
                res = num1 + num2;
              });
            },
            child: Text("SUMAR", style: TextStyle(color: Colors.white),),
          )
        ],
      ),
    );
  }
}