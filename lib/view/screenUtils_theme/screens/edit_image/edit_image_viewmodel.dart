import 'dart:io';

import 'package:flutter/material.dart';
import 'package:my_reel/models/text_info.dart';
import 'package:my_reel/view/screenUtils_theme/screens/edit_image/edit_image_screen.dart';

abstract class EditImageViewmodel extends State<EditImageScreen> {
  TextEditingController textController = TextEditingController();
  TextEditingController creatorText = TextEditingController();
  int currentIndex = 0;

  setCurrentIndex(BuildContext context, int index) {
    setState(() {
      currentIndex = index;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected for styling', style: TextStyle(fontSize: 16)),
      ),
    );
  }

  changeTextColor(Color color) {
    setState(() {
      texts[currentIndex].color = color;
    });
  }

  removeText(BuildContext context) {
    setState(() {
      texts.removeAt(currentIndex);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Text Removed', style: TextStyle(fontSize: 16))),
    );
  }

  increaseFontSize() {
    setState(() {
      texts[currentIndex].fontSize += 2;
    });
  }

  decreaseFontSize() {
    setState(() {
      texts[currentIndex].fontSize -= 2;
    });
  }

  alignLeft() {
    setState(() {
      //   SizedBox(
      //   width: MediaQuery.of(context).size.width,
      //   child: Text(
      //     texts[currentIndex].text,
      //     textAlign: texts[currentIndex].textAlign,
      //   ),
      // );
      texts[currentIndex].textAlign = TextAlign.left;
    });
  }

  alignRight() {
    setState(() {
      texts[currentIndex].textAlign = TextAlign.right;
    });
  }

  alignCenter() {
    setState(() {
      texts[currentIndex].textAlign = TextAlign.center;
    });
  }

  // saveImageToGallery( String imageUrl, context)async{
  // try{
  //   String devicePathToSaveImage='/storage/emulated/0/DCIM/Camera';
  //   if(Platform.isAndroid){
  //     devicePathToSaveImage='/storage/emulated/0/DCIM/Camera';
  //   }else if(Platform.isIOS){
  //     devicePathToSaveImage='/storage/emulated/0/DCIM/Camera';
  //   }

  // }catch(error){
  //   print('Error: $error');
  // }
  // }

  ItalicText() {
    setState(() {
      if (texts[currentIndex].fontStyle == FontStyle.italic) {
        texts[currentIndex].fontStyle = FontStyle.normal;
      } else {
        texts[currentIndex].fontStyle = FontStyle.italic;
      }
    });
  }

  boldText() {
    setState(() {
      if (texts[currentIndex].fontWeight == FontWeight.normal) {
        texts[currentIndex].fontWeight = FontWeight.bold;
      } else {
        texts[currentIndex].fontWeight = FontWeight.normal;
      }
    });
  }

  addLine() {
    setState(() {
      if (texts[currentIndex].text.contains('\n')) {
        texts[currentIndex].text = texts[currentIndex].text.replaceAll(
          '\n',
          ' ',
        );
      } else {
        texts[currentIndex].text = texts[currentIndex].text.replaceAll(
          ' ',
          '\n',
        );
      }
    });
  }

  List<TextInfo> texts = [];
  addNewText(BuildContext context) {
    setState(() {
      texts.add(
        TextInfo(
          text: textController.text,
          left: 0,
          top: 0,
          fontSize: 14,
          fontWeight: FontWeight.normal,
          fontStyle: FontStyle.normal,
          color: Colors.black,
          textAlign: TextAlign.left,
        ),
      );
      Navigator.pop(context);
      // Logic to add new text to the image
    });
  }

  addNewDialog(context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add New Text'),
          content: TextField(controller: textController),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () => addNewText(context),
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }
}
