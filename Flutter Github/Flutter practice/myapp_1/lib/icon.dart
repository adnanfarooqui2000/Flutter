import 'package:flutter/material.dart';

class MyIcon extends StatelessWidget {
  const MyIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
                margin: const EdgeInsets.all(12),
                height: 300,
                width: 300,
                color: Colors.red,
                child: const Center(
                  child: Icon(Icons.home, size: 40),
                ),
              );
  }
}