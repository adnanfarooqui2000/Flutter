import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var arrv = ['Alex', 'Baitul', 'Cale', 'Dames', 'Express', 'Frame','Grows'];
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Welcome',
            style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.normal,
                color: Colors.white),
          ),
          backgroundColor: Colors.black,
        ),
        body: ListView.separated(
          separatorBuilder: (context, index) {
            return const Divider(height: 10,color: Colors.black,thickness: 4,);
          },
          itemCount: arrv.length,
          itemBuilder: (BuildContext context, int index) {
            return SizedBox(
              height: 100,
              width: 100,
              child: Container(
                color: Colors.indigo,
                child: Text(
                  arrv[index],
                  style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w500,
                      color: Colors.white),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
