import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/weather.dart';

class DateTimeInfo extends StatelessWidget {
  final Weather? weather;
  const DateTimeInfo({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    DateTime? now = weather?.date;
    if (now == null) return const SizedBox.shrink();

    return Column(
      children: [
        Text(DateFormat("h:mm a").format(now),
            style: const TextStyle(fontSize: 35)),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(DateFormat("EEEE").format(now),
                style: const TextStyle(fontWeight: FontWeight.w800)),
            Text(" ${DateFormat("d/M/y").format(now)}",
                style: const TextStyle(fontWeight: FontWeight.w400)),
          ],
        ),
      ],
    );
  }
}
