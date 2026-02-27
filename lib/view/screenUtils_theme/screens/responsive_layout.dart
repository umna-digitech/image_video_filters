import 'package:flutter/material.dart';
class Responsive_Layout extends StatefulWidget {
  final Widget mobileBody;
  final Widget desktopBody;
  const Responsive_Layout({super.key, required this.mobileBody, required this.desktopBody});

  @override
  State<Responsive_Layout> createState() => _Responsive_LayoutState();
}

class _Responsive_LayoutState extends State<Responsive_Layout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: LayoutBuilder(builder: (context,constraints){
      if(constraints.maxWidth < 600){
        return widget.mobileBody;
      }else{
        return widget.desktopBody;
      }
    }),

    );
  }
}