import 'package:flutter/material.dart';

class DesktopScreen extends StatefulWidget {
  const DesktopScreen({super.key});

  @override
  State<DesktopScreen> createState() => _DesktopScreenState();
}

class _DesktopScreenState extends State<DesktopScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(backgroundColor: Colors.blue,title: Text('Desktop Screen'),),
    body: Row(
      children: [

        Expanded(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(height: 200,color: Colors.amber,),
            ),
            
            Expanded(
              child: ListView.builder(
                itemCount: 5,
                itemBuilder: (context,index){
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(height: 70,color: Colors.amber,),
                );
              }),
            )
          ],),
          
        ),        Container(width: 200,color: Colors.amber,),

      ],
    ),);
  }
}