import 'package:flutter/material.dart';
// ignore: unused_import, implementation_imports
import 'package:flutter/src/widgets/placeholder.dart';
// ignore: unnecessary_import, implementation_imports
import 'package:flutter/src/widgets/framework.dart';

class ThemeSwitcher extends StatefulWidget {
  const ThemeSwitcher({super.key});

  @override
  State<ThemeSwitcher> createState() => _ThemeSwitcherState();
}

class _ThemeSwitcherState extends State<ThemeSwitcher> {
  bool isChecked = false ;
  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Theme Mode",style: TextStyle(fontWeight: FontWeight.bold),),
         Row(

          children: [
             Switch(value: isChecked, onChanged: (value){
              isChecked = value ;
              setState(() {});
             }),
            const SizedBox(width: 20,),
               Text(isChecked ? "Dark Mode" : "Light Mode")
          ],
         )
        ],
      ),
    );
  }
}
