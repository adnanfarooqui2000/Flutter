import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    Cont();
  ));
}
class Cont extends StatelessWidget {
  const Cont({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('') ,
      ),
      body: Container(),
    );
  }
}
