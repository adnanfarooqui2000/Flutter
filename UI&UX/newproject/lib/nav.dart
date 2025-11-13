import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Row(
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Hey',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Ruman',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'Welcome back',
                  style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                ),
              ),
        
            Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Row(
                    children: [
                      Icon(Icons.circle_outlined),
                      Icon(Icons.circle_outlined)
                    ],
                  ),
                ),  
                Align(
                  alignment: Alignment.topRight,
                  child: Row(
                    children: [
                      Icon(Icons.circle_outlined),
                      Icon(Icons.circle_outlined)
                    ],
                  ),
                ),              
              ],
            ),
            ],
          ),
        ),
      ),
    );
  }
}