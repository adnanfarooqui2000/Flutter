import 'package:flutter/material.dart';
import 'package:netflex/common/utils.dart';
import 'package:netflex/models/upcomming_models.dart';
import 'package:netflex/services/api_services.dart';
import 'package:netflex/widgets/upcomming_movie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
late Future<UpCommingmovieModels> upcommingfuture;
ApiServices apiServices=ApiServices();
@override
  void initState() {
    super.initState();
    upcommingfuture=apiServices.getupCommingmoviemodels();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        title: Image.asset("assets/logo.png",
        height: 50,
        width: 120,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: InkWell(
              onTap:(){},
              child: const Icon(Icons.search,color: Colors.white,size: 30,)
              ),
          ),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Container(
                height: 30,
                width: 30,
                color: Colors.blue,
              ),
            ),
            const SizedBox(
              width: 20,
            )
        ],
      ),

      body: SingleChildScrollView(
        
        child: Column(
          children: [
           const SizedBox(
              height: 220,
            ),
           UpcommingMovie(future: upcommingfuture, headLineText: "Up Comming Movies")
          ],
        ),
      ),
    );
  }
}