import 'package:flutter/material.dart';

class WeatherInput extends StatelessWidget {
  final Function(String) onSearch;
  final TextEditingController _cityController = TextEditingController();

  WeatherInput({super.key, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.50,
        child: TextField(
          controller: _cityController,
          decoration: InputDecoration(
            hintText: "Enter city name",
            filled: true,
            fillColor: Colors.white, // Optional: background color
            contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30), // Rounded border
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Colors.black, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            suffixIcon: IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                onSearch(_cityController.text);
              },
            ),
          ),
        ),
      ),
    );
  }
}
