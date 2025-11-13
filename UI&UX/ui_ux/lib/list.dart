import 'package:flutter/material.dart';

class MyList extends StatelessWidget {
  const MyList({super.key});

  @override
  Widget build(BuildContext context) {
    var arr = [1, 2, 3, 4];
    return Scaffold(
      appBar: AppBar(
        title: const Text("My List"),
      ),
      body: ListView.separated(
        itemCount: arr.length,
        separatorBuilder: (context, index) {
          return const Divider(); // This creates the separator (divider line) between the list items
        },
        itemBuilder: (BuildContext context, int index) {
          return const ListTile(
            leading: CircleAvatar(
              radius: 100,
              child: Image(image: AssetImage("assets/images/beg.jpg")),
            ),
            title: Text(
              "Feed The Orphans",
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          );
        },
      ),
    );
  }
}

// void main() {
//   runApp(const MaterialApp(home: MyList()));
// }
