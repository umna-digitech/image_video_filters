import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';

class CroppedImageScreen extends StatefulWidget {
  final CroppedFile image;
  const CroppedImageScreen({super.key, required this.image});

  @override
  State<CroppedImageScreen> createState() => _CroppedImageScreenState();
}

class _CroppedImageScreenState extends State<CroppedImageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cropped Image'),
      ),
      body: Center(child: Padding(padding: EdgeInsets.all(5),
       child: Image.file(File(widget.image.path)),))
    );
  }
}