import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: Cont();
  ));
}
class Cont extends StatelessWidget {
  const Cont({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:const Text('') ,
      ),
      body: Container(),
    );
  }
}
