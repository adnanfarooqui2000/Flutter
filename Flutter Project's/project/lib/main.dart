// import 'package:flutter/material.dart';
// void main(){
//   runApp(const MyApp());
// }
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title:const Text('Welcome to Flutter Classes',
//         textAlign: TextAlign.center,
//         style: TextStyle(color: Colors.black26,fontSize: 20,fontWeight: FontWeight.w500,),
//         ),backgroundColor: Colors.yellow,
//         ),
//         body: Row(
//           // mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Expanded(
//               flex: 2,
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.indigo,
//               ),
//             ),
//             Expanded(
//               flex: 3,
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.orange,
//               ),
//             ),
//             Expanded(
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.pinkAccent,
//               ),
//             ),
//             Expanded(
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.lightGreen,
//               ),
//             ),
//             Expanded(
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.black,
//               ),
//             ),
//             Expanded(
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.blueGrey,
//               ),
//             ),
//             Expanded(
//               child: Container(
//                 width: 100,
//                 height: 100,
//                 color: Colors.cyanAccent,
//               ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// void main(){
//   runApp(MyApp());
// }
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(
//           title:const Text('Size-Box')
//         ),
//         body: SizedBox(
//               width: 200,
//               child: TextFormField(
//                 decoration: InputDecoration(
//                   labelText: "Username",
//                   hintText: "Enter your username",
//                 ),
//               ),
//             ),
//           ),
//       );
//   }
// }
import 'package:flutter/material.dart';
void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    List stu=["aman","umar","adnan"];
    return MaterialApp(home: Scaffold(appBar: AppBar(title:const Text("welcme"),
    ),
    body: ListView.builder(
      itemCount: stu.length,
      itemBuilder: ( context,  index) {
        return Text(stu[index]);
      },
    ),
    ),
    );
  }
}