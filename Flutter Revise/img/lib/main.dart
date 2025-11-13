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
        appBar: AppBar(
          title: const Text(
            'Good Morning Sunshine',
            style: TextStyle(
                fontSize: 30, fontWeight: FontWeight.w500, color: Colors.white),
          ),
          backgroundColor: Colors.black,
        ),
        body: Stack(
          children: [
            
            Center(
              child: Image.asset(
                'assets/images/download.jpg',
                width: 500,
                height:500, 
                fit: BoxFit.cover, 
              ),
            ),
            
            const  Positioned(
              bottom: 50, 
              left: 20, 
              right: 20,
              child:  Align(
                
                child: Text(
                  'Welcome to Turkey',
                  style: TextStyle(fontSize: 50, color: Colors.white),
                textDirection: TextDirection.ltr,
                  
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
