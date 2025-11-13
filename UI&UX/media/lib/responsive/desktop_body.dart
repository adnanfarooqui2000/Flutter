import 'package:flutter/material.dart';
class DesktopBody extends StatelessWidget {
  const DesktopBody({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      
      appBar: AppBar(title: const Text('D E S K T O P',textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),
      backgroundColor: Colors.greenAccent,),
      backgroundColor:Colors.green,
      );
  }
}