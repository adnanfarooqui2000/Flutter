import 'package:flutter/material.dart';
import 'package:ui_ux/list.dart';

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
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              textDirection: TextDirection.ltr,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Text("Hey ",
                    style:
                        TextStyle(fontSize: 30, fontWeight: FontWeight.w600)),
                const Text("Ruman",
                    style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                        color: Colors.green)),
                const Text(" Welcome back",
                    style:TextStyle(fontSize: 30, fontWeight: FontWeight.w600)),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: IconButton(
                    icon: const Icon(Icons.circle_outlined),
                    onPressed: () {
                      print('Circle button pressed!');
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        body: Column(
          children: [
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceEvenly, 
              children: [
                buildCircleAvatar(Icons.book, "Study"),
                buildCircleAvatar(Icons.medical_information_outlined, "Medic"),
                buildCircleAvatar(Icons.people, "Human"),
                buildCircleAvatar(Icons.linear_scale, "Other"),
              ],
            ),
           const Expanded(
              // Ensuring ListView has space to render
              child:  MyList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCircleAvatar(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.all(9.0),
      child: Column(
        children: [
          CircleAvatar(
            backgroundColor: Colors.lightGreen,
            child: Icon(icon, color: Colors.greenAccent),
          ),
          Text(label,
              style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.green)),
        ],
      ),
    );
  }
}
