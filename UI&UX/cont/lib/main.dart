import 'package:flutter/material.dart';
void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:Scaffold(
        appBar: AppBar(
          title:const Text('This Is A Simple Container',style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,),
        ),
        body: Center(
          child: Container(width: 150,
          height: 120,
          color: Colors.blueGrey,
          child: const Text('Hello Container',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),),
        ),
      ),
    );
  }
}