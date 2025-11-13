import 'package:flutter/material.dart';

class MyImage extends StatelessWidget {
  const MyImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset("assets/images/flutter.png",height: 100,), 
        const SizedBox(height: 20),
        const Text(
          "This Is Created By Adnan Farooqui",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontFamily:
                "Poppins", 
          ),
        ),
      ],
    );
  }
}
