import 'package:flutter/material.dart';


class ThemeProvider extends ChangeNotifier{
  bool isDarkMode = true ;
  String dataToUpdate = "Hello World From Global State!";
}
void updateStringData({required String data}){
var dataToUpdate=data;
}