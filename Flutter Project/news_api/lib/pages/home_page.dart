import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_api/const.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final Dio dio = Dio();
  @override
  @override
  void initState() {
    super.initState();
    _getNews();
  }
  Widget build(BuildContext context) {
    return Scaffold(

    );
  }
  Future<void> _getNews() async{
    // ignore: unnecessary_brace_in_string_interps
    final response =await dio.get('https://newsapi.org/v2/top-headlines?country=us&apiKey=${News_Api_keys}');
    // ignore: avoid_print
    print('$response');
  }
}