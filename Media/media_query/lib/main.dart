import 'package:flutter/material.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size.width;
    var me = MediaQuery.of(context).size.height;
    // var v=MediaQuery.of(context).orientation;
    // var text=MediaQuery.of(context).textScaler;
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "This Is Media Query Class In Flutter",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          backgroundColor: Colors.deepOrangeAccent,
        ),
        body: SizedBox(
          width: media,
          height: me, 
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: media*0.25, 
                  height: me * 0.25, 
                  color: Colors.green, 
                  child: const Center(
                    child: Text(
                      "This Is a Flutter class",
                      style: TextStyle(fontSize: 20, color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  width: media*0.25,
                  height: me * 0.25,
                  color: Colors.brown,
                  child: const Center(
                    child: Text(
                      "This Is a Flutter class",
                        ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
