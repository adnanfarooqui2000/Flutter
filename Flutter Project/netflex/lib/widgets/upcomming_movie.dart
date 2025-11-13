import 'package:flutter/material.dart';
import 'package:netflex/common/utils.dart';
import 'package:netflex/models/upcomming_models.dart';

class UpcommingMovie extends StatelessWidget {
  final Future<UpCommingmovieModels> future;
  final String headLineText;

  const UpcommingMovie(
      {super.key, required this.future, required this.headLineText});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: future,
      builder: (context, snapshot) {
        // Handle loading state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // Handle error state
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        var data = snapshot.data?.results ?? [];

        return SingleChildScrollView(
          child: Column(
            children: [
              Text(
                headLineText,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: data.length,
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child:
                          Image.network('$imageUrl${data[index].posterPath}'),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
