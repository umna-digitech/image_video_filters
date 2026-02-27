import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_reel/view/screenUtils_theme/screens/edit_image/edit_image_screen.dart';

class EditImageHome extends StatefulWidget {
   EditImageHome({super.key, required this.selectedImage});

final String selectedImage;

  @override
  State<EditImageHome> createState() => _EditImageHomeState();
}

class _EditImageHomeState extends State<EditImageHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Edit Image'),),
     
      body: Center(child: IconButton(onPressed: ()async{
         XFile? file =await ImagePicker().pickImage(source: ImageSource.gallery);
         if(file!=null){
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => EditImageScreen(
      selectedImage: file.path,
    ),
  ),
);}
      }, icon: Icon(Icons.upload_file)),)
    //   Center(
    //     child: Image.file(File(widget.selectedImage)),
    // ),        floatingActionButton:  AddNewText
);
    
  }
  // Widget get AddNewText=>FloatingActionButton(onPressed: (){},
  // backgroundColor: Colors.blue,
  // tooltip: 'Add New Task',
  // child:Icon(Icons.edit,color: Colors.white,
  
 // ));
  

  
}


Widget AddNewText(){
  return FloatingActionButton(onPressed: (){
  },child: Text('Add New Text',style: TextStyle(color: Colors.white),),backgroundColor: Colors.blue,tooltip: 'Add New Text',);
}