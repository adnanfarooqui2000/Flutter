import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title:const Text('Welcome To Circular Avatar',textAlign: TextAlign.center,style: TextStyle(fontSize: 30,fontWeight: FontWeight.w600,color: Colors.white),
        ),
        backgroundColor: Colors.black,),
        body: CircleAvatar(         
          backgroundImage: AssetImage("assets/images/d.png"),
        ),
      ),
    );
  }
}