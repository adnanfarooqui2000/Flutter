import 'package:flutter/material.dart';
import 'package:media/responsive/dimension.dart';
class ResponsiveLoyout extends StatelessWidget {
  // ignore: non_constant_identifier_names
  const ResponsiveLoyout({super.key, required this.MobileBody, required this.DesktopBody});
  
  // ignore: non_constant_identifier_names
  final Widget MobileBody;
  // ignore: non_constant_identifier_names
  final Widget DesktopBody;
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints){
        if(constraints.maxWidth < mobilewidth){
          return MobileBody;

        }
        else{
          return DesktopBody;
        }
      }
    );
  }
}