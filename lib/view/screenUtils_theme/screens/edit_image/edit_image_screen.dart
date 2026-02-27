import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_reel/view/screenUtils_theme/screens/edit_image/cropped_image.dart';
import 'package:my_reel/view/screenUtils_theme/screens/edit_image/edit_image_viewmodel.dart';
import 'package:my_reel/view/screenUtils_theme/screens/edit_image/image_text.dart';

class EditImageScreen extends StatefulWidget {
  final String selectedImage;
  
  const EditImageScreen({super.key, required this.selectedImage});

  @override
  State<EditImageScreen> createState() => _EditImageScreenState();
}

class _EditImageScreenState extends EditImageViewmodel {
  late String imagePath;

  @override
  void initState() {
    super.initState();
    imagePath = widget.selectedImage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  cropImage();
                },
                tooltip: 'Crop Image',
                icon: Icon(Icons.crop, color: Colors.black),
              ),
              IconButton(
                onPressed: () {
                  increaseFontSize();
                },
                tooltip: 'Increase Font Size',
                icon: Icon(Icons.add, color: Colors.black, size: 33),
              ),
              IconButton(
                onPressed: () {
                  decreaseFontSize();
                },
                tooltip: 'Decrease Font Size',
                icon: Icon(Icons.remove, color: Colors.black),
              ),

              IconButton(
                onPressed: () {
                  alignLeft();
                },
                tooltip: 'Align left',
                icon: Icon(Icons.format_align_left, color: Colors.black),
              ),

              IconButton(
                onPressed: () {
                  alignCenter();
                },
                tooltip: 'Align Center',
                icon: Icon(Icons.format_align_center, color: Colors.black),
              ),

              IconButton(
                onPressed: () {
                  alignRight();
                },
                tooltip: 'Align Right',
                icon: Icon(Icons.format_align_right, color: Colors.black),
              ),

              IconButton(
                onPressed: () {
                  boldText();
                },
                tooltip: 'Bold',
                icon: Icon(Icons.format_bold, color: Colors.black),
              ),

              IconButton(
                onPressed: () {
                  ItalicText();
                },
                tooltip: 'italic',
                icon: Icon(Icons.format_italic, color: Colors.black),
              ),

              IconButton(
                onPressed: () {
                  addLine();
                },
                tooltip: 'Add New Line',
                icon: Icon(Icons.space_bar, color: Colors.black),
              ),

              GestureDetector(
                onTap: () => changeTextColor(Colors.black),
                child: CircleAvatar(backgroundColor: Colors.black, radius: 10),
              ),
              SizedBox(width: 5),
              GestureDetector(
                onTap: () => changeTextColor(Colors.lightGreenAccent),
                child: CircleAvatar(
                  backgroundColor: Colors.lightGreenAccent,
                  radius: 10,
                ),
              ),
              SizedBox(width: 5),
              GestureDetector(
                onTap: () => changeTextColor(Colors.red),
                child: CircleAvatar(backgroundColor: Colors.red, radius: 10),
              ),
              SizedBox(width: 5),
              GestureDetector(
                onTap: () => changeTextColor(Colors.orange),
                child: CircleAvatar(backgroundColor: Colors.orange, radius: 10),
              ),
              SizedBox(width: 5),
            ],
          ),
        ),

        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            //selectedImage,
            Center(
          child: ColorFiltered(
            colorFilter: const ColorFilter.matrix([
              0.2126, 0.7152, 0.0722, 0, 0,
              0.2126, 0.7152, 0.0722, 0, 0,
              0.2126, 0.7152, 0.0722, 0, 0,
              0,      0,      0,      1, 0,
            ]),
            child: Image.file(
          File(imagePath),
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
          ),
        ),
      
            for (int i = 0; i < texts.length; i++)
              Positioned(
                left: texts[i].left,
                top: texts[i].top,
                child: GestureDetector(
                  onLongPress: () {
                    setState(() {
                      currentIndex = i;
                      removeText(context);
                    });
                  },
                  onTap: () => setCurrentIndex(context, i),
                  child: Draggable(
                    feedback: ImageText(textInfo: texts[i]),
                    child: ImageText(textInfo: texts[i]),
                    onDragEnd: (drag) {
                      final renderBox = context.findRenderObject() as RenderBox;
                      Offset off = renderBox.globalToLocal(drag.offset);
                      setState(() {
                        texts[i].left = off.dx;
                        texts[i].top = off.dy;
                      });
                    },
                  ),
                ),
              ),
            creatorText.text.isNotEmpty
                ? Positioned(
                    left: 0,
                    bottom: 0,
                    child: Text(
                      creatorText.text,
                      style: TextStyle(color: Colors.white),
                    ),
                  )
                : SizedBox.shrink(),
          ],
        ),
      ),


//  body: SafeArea(
//         child: Image.file(
//           File(imagePath),
//           fit: BoxFit.cover,
//           width: double.infinity,
//           height: double.infinity,
//         ),
//       ),
    


      floatingActionButton: AddNewText,
    );
  }

  Widget get selectedImage => Image.file(
    File(widget.selectedImage),
    fit: BoxFit.cover,
    width: double.infinity,
    height: double.infinity,
    errorBuilder: (context, error, stackTrace) {
      print("Image load error: $error");
      return Center(child: Text("Failed to load image"));
    },
  );

  Widget get AddNewText => FloatingActionButton(
    onPressed: () => addNewDialog(context),
    backgroundColor: Colors.blue,
    tooltip: 'Add New Task',
    child: Icon(Icons.edit, color: Colors.black),
  );

 void cropImage() async {
    final result = await ImageCropper().cropImage(
      sourcePath: imagePath,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.blue,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: false,
        ),
      ],
    );

    if (result != null) {
      setState(() {
        imagePath = result.path;
      });
    }
  }
  //   selectedImage: widget.selectedImage,aspectRatioPresets: [
  //     CropAspectRatioPreset.ratio3x2,
  //     CropAspectRatioPreset.ratio4x3,
  //     CropAspectRatioPreset.ratio16x9,
  //   ]);
  // if (result != null) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => CroppedImageScreen(image: result),
  //     ),
  //   );
  // }
}
