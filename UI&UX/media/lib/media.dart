import 'package:flutter/material.dart';
import 'package:media/responsive/responsive_loyout.dart';
import 'package:media/responsive/desktop_body.dart';
import 'package:media/responsive/mobile_body.dart';
class Media extends StatefulWidget {
  const Media({super.key});

  @override
  State<Media> createState() => _MediaState();
}

class _MediaState extends State<Media> {
  @override
  Widget build(BuildContext context) {
    // final currentwidth=MediaQuery.of(context).size.width;
    return const Scaffold(
      // backgroundColor:
      // currentwidth<600?Colors.blueGrey:Colors.green,
      // body: Center(
      //   child: Text(currentwidth.toString()),
      // )
      body: ResponsiveLoyout(
        MobileBody: MobileBody(),
        DesktopBody: DesktopBody(),
        )
    );
  }
}