import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  const MyTextfield({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child:const Row(
        children: [
          // Corrected the CircleAvatar widget instantiation
          CircleAvatar(
            radius: 30,  // You can adjust the radius as needed
            backgroundImage: AssetImage("assets/images/ani.jpg"),
          ),
          SizedBox(
            width: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                "Adnan Farooqui",
                style: TextStyle(
                  fontFamily: "Poppins",
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
               SizedBox(height: 3),
               Text(
                "Flutter Developer",
                style: TextStyle(fontFamily: "Poppins", color: Colors.white),
              ),
               SizedBox(height: 3),
               Text(
                "adnanfarooqui2000@gmail.com",
                style: TextStyle(fontFamily: "Poppins", color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
