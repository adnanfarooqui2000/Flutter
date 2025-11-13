import 'package:flutter/material.dart';

void main(){
  runApp(Circle());
}
class Circle extends StatelessWidget {
  const Circle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container( child: 
      CircleAvatar(child: const Text(''))
    );
  }
}