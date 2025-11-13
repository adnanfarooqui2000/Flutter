import 'package:flutter/material.dart';
// ignore: must_be_immutable
class AddButton extends StatelessWidget {

    void Function() addFunction;
   AddButton({super.key,required this.addFunction});

  @override
  Widget build(BuildContext context) {  
    return   Expanded(
                flex: 1,
                child: ElevatedButton(
                  onPressed: (){},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[400],
                    minimumSize: const Size(double.infinity, 0),
                  ),
                  child: const Text("Add Money"),
                ),
              );
  }
}