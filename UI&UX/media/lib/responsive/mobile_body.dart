import 'package:flutter/material.dart';
class MobileBody extends StatelessWidget {
  const MobileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title:const Text('M O B I L E',textAlign: TextAlign.center,style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
      ),
      backgroundColor: Colors.amberAccent,
      body: const Column(
        children: [],
      ),
    );
  }
}