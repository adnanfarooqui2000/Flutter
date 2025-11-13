import 'package:flutter/material.dart';

class MyBody extends StatelessWidget {
  const MyBody({super.key});

  @override
  Widget build(BuildContext context) {
    var arr=[];
    return MaterialApp(
      home: Scaffold(
        body: ListView.builder(
          itemCount: arr.length,
          itemBuilder: (BuildContext context, int index) {
            return const Row(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [],
            );
          },
        ),
      ),
    );
  }
}