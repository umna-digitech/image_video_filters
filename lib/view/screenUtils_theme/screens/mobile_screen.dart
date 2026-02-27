import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_reel/view/screenUtils_theme/screens/edit_image/edit_image_home.dart';
import 'package:my_reel/view/screenUtils_theme/screens/edit_image/edit_image_screen.dart';

class MobileScreen extends StatefulWidget {
  const MobileScreen({super.key});

  @override
  State<MobileScreen> createState() => _MobileScreenState();
}

class _MobileScreenState extends State<MobileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('Mobile Screen'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGFuZGF8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&w=500&q=60',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                height: 200,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
                  child: Container(
                    child: Center(
                      child: Image.network(
                        'https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGFuZGF8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&w=500&q=60',
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    height: 70,
                    child:
                        //ImageFiltered(imageFilter: ImageFilter.matrix(Matrix4.rotationZ(0.2).storage),child: Image.network('https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGFuZGF8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&w=500&q=60'),)
                        //         ImageFiltered(imageFilter: ImageFilter.matrix(
                        //            Float64List.fromList([
                        //   1, 0, 0, 0,
                        //   0, 1, 0, 0,
                        //   0, 0, 1, 0,
                        //   0, 0, 0, 1,
                        // ]),
                        //         ),child: Image.network('https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGFuZGF8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&w=500&q=60'),)
                        ImageFiltered(
                          imageFilter: ImageFilter.blur(
                            sigmaX: 2.0,
                            sigmaY: 2.0,
                          ),
                          child: Image.network(
                            'https://images.unsplash.com/photo-1506744038136-46273834b3fb?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGFuZGF8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&w=500&q=60',
                          ),
                        ),
                  ),
                );
              },
            ),
          ),
          // IconButton(onPressed: ()async{
          //        XFile? file =await ImagePicker().pickImage(source: ImageSource.gallery);
          //        if(file!=null){
          //         print(file.path);
          //         Navigator.push(context, MaterialPageRoute(builder: (context)=>EditImageScreen(selectedImage: file.path,)));}
          // }, icon: Icon(Icons.upload_file)),
       IconButton(
  icon: const Icon(Icons.upload_file),
  onPressed: () async {
    try {
      final picker = ImagePicker();
      final XFile? file =
          await picker.pickImage(source: ImageSource.gallery);

      if (!mounted) return;

      if (file != null) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                EditImageScreen(selectedImage: file.path),
          ),
        );
      }
    } catch (e) {
      debugPrint("Image pick error: $e");
    }
  },
),
        ],
      ),
    );
  }
}


