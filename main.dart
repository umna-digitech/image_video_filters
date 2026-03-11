// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get_navigation/src/root/get_material_app.dart';
// import 'package:my_reel/view/screenUtils_theme/screens/desktop_screen.dart';
// import 'package:my_reel/view/screenUtils_theme/screens/mobile_screen.dart';
// import 'package:my_reel/view/screenUtils_theme/screens/responsive_layout.dart';
// import 'package:my_reel/view/screenUtils_theme/theme.dart';
// import 'package:my_reel/view/video_filters/video_player.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return ScreenUtilInit(
//       //designSize: const Size(360, 690),
//       child: GetMaterialApp(debugShowCheckedModeBanner: false,
//       theme: AppTheme.lightTheme,
//       darkTheme: AppTheme.darkTheme,
//        home:
//        VideoPlayerFilters()
//        //Responsive_Layout(mobileBody: MobileScreen(), desktopBody: DesktopScreen())
//        //ScreenUtilsAndTheme()
//        //ReelVideoItem(videoUrl:)),
//       ),
//     );
//   }
// }



// import 'dart:async';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:tapioca_v2/tapioca_v2.dart';
// import 'package:video_player/video_player.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   bool isLoading = false;
//   int processPercentage = 0;

//   static const EventChannel _channel =
//       EventChannel('video_editor_progress');

//   StreamSubscription? _streamSubscription;

//   Filters selectedFilter = Filters.pink;

//   @override
//   void initState() {
//     super.initState();
//     _enableEventReceiver();
//   }

//   @override
//   void dispose() {
//     _streamSubscription?.cancel();
//     super.dispose();
//   }

//   void _enableEventReceiver() {
//     _streamSubscription =
//         _channel.receiveBroadcastStream().listen((dynamic event) {
//       setState(() {
//         processPercentage = (event.toDouble() * 100).round();
//       });
//     });
//   }

//   Future<void> _pickAndEditVideo() async {
//     final picker = ImagePicker();
//     final XFile? video =
//         await picker.pickVideo(source: ImageSource.gallery);

//     if (video == null) return;

//     setState(() {
//       isLoading = true;
//     });

//     final tempDir = await getTemporaryDirectory();
//     final outputPath =
//         '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}_result.mp4';

//     try {
//       final tapiocaBalls = [
//         TapiocaBall.filter(selectedFilter, 0.3),
//       ];

//       final cup = Cup(Content(video.path), tapiocaBalls);

//       await cup.suckUp(outputPath);

//       // await GallerySaver.saveVideo(outputPath);

//       final result = await ImageGallerySaverPlus.saveFile(
//   outputPath,
//   isReturnPathOfIOS: true,
// );

// print("Saved result: $result");

//       if (!mounted) return;

//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (_) => VideoScreen(outputPath),
//         ),
//       );
//     } catch (e) {
//       print("Error: $e");
//     }

//     setState(() {
//       isLoading = false;
//       processPercentage = 0;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: const Text("Video Filter & Save")),
//         body: Center(
//           child: isLoading
//               ? Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const CircularProgressIndicator(),
//                     const SizedBox(height: 10),
//                     Text("$processPercentage%"),
//                   ],
//                 )
//               : Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     DropdownButton<Filters>(
//   value: selectedFilter,
//   items: [
//     DropdownMenuItem<Filters>(
//       value: Filters.pink,
//       child: Text("Pink"),
//     ),
//     DropdownMenuItem<Filters>(
//       value: Filters.blue,
//       child: Text("Sepia"),
//     ),
//     DropdownMenuItem<Filters>(
//       value: Filters.pink,
//       child: Text("Vintage"),
//     ),
//     DropdownMenuItem<Filters>(
//       value: Filters.white,
//       child: Text("Black & White"),
//     ),
//   ],
//   onChanged: (Filters? value) {
//     if (value == null) return;
//     setState(() {
//       selectedFilter = value;
//     });
//   },
// ),
//                     // DropdownButton<Filters>(
//                     //   value: selectedFilter,
//                     //   items: [
//                     //     const DropdownMenuItem(
//                     //         value: Filters.pink,
//                     //         child: Text("Pink")),
//                     //     DropdownMenuItem(
//                     //         value: Filters.sepia,
//                     //         child: const Text("Sepia")),
//                     //     DropdownMenuItem(
//                     //         value: Filters.vintage,
//                     //         child: const Text("Vintage")),
//                     //     DropdownMenuItem(
//                     //         value: Filters.grey,
//                     //         child: const Text("Black & White")),
//                     //   ],
//                     //   onChanged: (value) {
//                     //     setState(() {
//                     //       selectedFilter = value!;
//                     //     });
//                     //   },
//                     // ),
//                     const SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: _pickAndEditVideo,
//                       child: const Text("Pick Video & Apply Filter"),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }

// class VideoScreen extends StatefulWidget {
//   final String path;

//   const VideoScreen(this.path, {super.key});

//   @override
//   State<VideoScreen> createState() => _VideoScreenState();
// }

// class _VideoScreenState extends State<VideoScreen> {
//   late VideoPlayerController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.file(File(widget.path))
//       ..initialize().then((_) {
//         setState(() {});
//       });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: Center(
//         child: _controller.value.isInitialized
//             ? AspectRatio(
//                 aspectRatio: _controller.value.aspectRatio,
//                 child: VideoPlayer(_controller),
//               )
//             : const CircularProgressIndicator(),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             _controller.value.isPlaying
//                 ? _controller.pause()
//                 : _controller.play();
//           });
//         },
//         child: Icon(
//           _controller.value.isPlaying
//               ? Icons.pause
//               : Icons.play_arrow,
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
// }


















// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:tapioca_v2/tapioca_v2.dart';
// import 'package:permission_handler/permission_handler.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: VideoFilterSaver(),
//     );
//   }
// }

// class VideoFilterSaver extends StatefulWidget {
//   @override
//   _VideoFilterSaverState createState() => _VideoFilterSaverState();
// }

// class _VideoFilterSaverState extends State<VideoFilterSaver> {
//   String? _videoPath;
//   bool _processing = false;

//   final picker = ImagePicker();

//   // Example Filters
//   final Map<String, Color> filters = {
//     "Red Tint": Colors.red,
//     "Green Tint": Colors.green,
//     "Blue Tint": Colors.blue,
//     "Yellow Tint": Colors.yellow,
//   };

//   Color selectedFilter = Colors.red;

//   Future<void> _pickVideo() async {
//     final picked = await picker.pickVideo(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() => _videoPath = picked.path);
//     }
//   }

//   Future<void> _applyFilterAndSave() async {
//     if (_videoPath == null) return;

//     setState(() => _processing = true);

//     // request storage permission
//     await Permission.storage.request();

//     final directory = await Directory.systemTemp.createTemp();

//     final fileName = "filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";
//     final outputPath = "${directory.path}/$fileName";

//     // create tapioca effects
//     final effect = TapiocaFilter(
//       blendMode: BlendMode.color,
//       color: selectedFilter,
//     );

//     // apply filter
//     final tapiocaBalls = [effect];

//     await TapiocaManager.processVideo(
//       inputVideo: _videoPath!,
//       pathVideoOutput: outputPath,
//       tapiocaBalls: tapiocaBalls,
//     );

//     // save to gallery
//     await GallerySaver.saveVideo(outputPath);

//     setState(() => _processing = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Filtered video saved to gallery!")),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Video Filter Saver")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: _pickVideo,
//               child: Text("Select Video"),
//             ),
//             SizedBox(height: 20),
//             if (_videoPath != null)
//               Column(
//                 children: [
//                   Text("Selected Filter:"),
//                   SizedBox(height: 10),
//                   Wrap(
//                     spacing: 8,
//                     children: filters.entries.map((e) {
//                       return ChoiceChip(
//                         label: Text(e.key),
//                         selectedColor: e.value.withOpacity(0.5),
//                         selected: selectedFilter == e.value,
//                         onSelected: (_) {
//                           setState(() => selectedFilter = e.value);
//                         },
//                       );
//                     }).toList(),
//                   ),
//                   SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: _processing ? null : _applyFilterAndSave,
//                     child: _processing
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text("Apply Filter & Save"),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// },

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: VideoFilterSaver(),
//     );
//   }
// }

// class VideoFilterSaver extends StatefulWidget {
//   @override
//   _VideoFilterSaverState createState() => _VideoFilterSaverState();
// }

// class _VideoFilterSaverState extends State<VideoFilterSaver> {
//   String? _videoPath;
//   bool _processing = false;

//   final picker = ImagePicker();

//   // Example Filters
//   final Map<String, Color> filters = {
//     "Red Tint": Colors.red,
//     "Green Tint": Colors.green,
//     "Blue Tint": Colors.blue,
//     "Yellow Tint": Colors.yellow,
//   };

//   Color selectedFilter = Colors.red;

//   Future<void> _pickVideo() async {
//     final picked = await picker.pickVideo(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() => _videoPath = picked.path);
//     }
//   }

//   Future<void> _applyFilterAndSave() async {
//     if (_videoPath == null) return;

//     setState(() => _processing = true);

//     // request storage permission
//     await Permission.storage.request();

//     final directory = await Directory.systemTemp.createTemp();

//     final fileName = "filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";
//     final outputPath = "${directory.path}/$fileName";

//     // create tapioca effects
//     final effect = TapiocaFilter(
//       blendMode: BlendMode.color,
//       color: selectedFilter,
//     );

//     // apply filter
//     final tapiocaBalls = [effect];

//     await TapiocaManager.processVideo(
//       inputVideo: _videoPath!,
//       pathVideoOutput: outputPath,
//       tapiocaBalls: tapiocaBalls,
//     );

//     // save to gallery
//     await GallerySaver.saveVideo(outputPath);

//     setState(() => _processing = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Filtered video saved to gallery!")),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Video Filter Saver")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: _pickVideo,
//               child: Text("Select Video"),
//             ),
//             SizedBox(height: 20),
//             if (_videoPath != null)
//               Column(
//                 children: [
//                   Text("Selected Filter:"),
//                   SizedBox(height: 10),
//                   Wrap(
//                     spacing: 8,
//                     children: filters.entries.map((e) {
//                       return ChoiceChip(
//                         label: Text(e.key),
//                         selectedColor: e.value.withOpacity(0.5),
//                         selected: selectedFilter == e.value,
//                         onSelected: (_) {
//                           setState(() => selectedFilter = e.value);
//                         },
//                       );
//                     }).toList(),
//                   ),
//                   SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed: _processing ? null : _applyFilterAndSave,
//                     child: _processing
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text("Apply Filter & Save"),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }







// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:tapioca_v2/tapioca_v2.dart';
// import 'package:permission_handler/permission_handler.dart';

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: VideoFilterPage(),
//     );
//   }
// }

// class VideoFilterPage extends StatefulWidget {
//   @override
//   _VideoFilterPageState createState() => _VideoFilterPageState();
// }

// class _VideoFilterPageState extends State<VideoFilterPage> {
//   String? _videoPath;
//   bool _processing = false;
//   final picker = ImagePicker();

//   // Map user-friendly filter names to tapioca Filters
//   final Map<String, Filters> filters = {
//     "Pink": Filters.pink,
//     "Blue": Filters.blue,
//     "Cool": Filters.white,
//     "Warm": Filters.blue,
//   };

//   Filters selectedFilter = Filters.pink;

//   Future<void> _pickVideo() async {
//     final picked = await picker.pickVideo(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() => _videoPath = picked.path);
//     }
//   }

//   Future<void> _applyFilterAndSave() async {
//     if (_videoPath == null) return;

//     setState(() => _processing = true);

//     await Permission.storage.request();

//     final directory = await Directory.systemTemp.createTemp();
//     final outputPath =
//         "${directory.path}/filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";

//     // Create TapiocaBall for selected filter
//     final tapiocaBalls = [TapiocaBall.filter(selectedFilter)];

//     // Create a Cup (video + effects)
//     final cup = Cup(Content(_videoPath!), tapiocaBalls);

//     await cup.suckUp(outputPath); // Apply filter

//     // Save to gallery
//     await GallerySaver.saveVideo(outputPath);

//     setState(() => _processing = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("Filtered video saved to gallery!")),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Tapioca Video Filter")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: _pickVideo,
//               child: Text("Select Video"),
//             ),
//             SizedBox(height: 20),
//             if (_videoPath != null)
//               Column(
//                 children: [
//                   Text("Select Filter:"),
//                   SizedBox(height: 10),
//                   Wrap(
//                     spacing: 8,
//                     children: filters.entries.map((e) {
//                       return ChoiceChip(
//                         label: Text(e.key),
//                         selected: selectedFilter == e.value,
//                         onSelected: (_) {
//                           setState(() => selectedFilter = e.value);
//                         },
//                       );
//                     }).toList(),
//                   ),
//                   SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed:
//                         _processing ? null : _applyFilterAndSave,
//                     child: _processing
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text("Apply Filter & Save"),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }














































// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:tapioca_v2/tapioca_v2.dart';
// import 'package:permission_handler/permission_handler.dart';
// // For Gallery Saver Plus
// import 'package:gallery_saver_plus/gallery_saver.dart';
// void main() => runApp( MyApp());

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: VideoFilterPage(),
//     );
//   }
// }

// class VideoFilterPage extends StatefulWidget {
//   @override
//   _VideoFilterPageState createState() => _VideoFilterPageState();
// }

// class _VideoFilterPageState extends State<VideoFilterPage> {
//   String? _videoPath;
//   bool _processing = false;
//   final picker = ImagePicker();

//   // Correct map of user-friendly names to Tapioca Filters
//   final Map<String, Filters> filters = {
//     "Pink": Filters.pink,
//     "Blue": Filters.blue,
//     "Cool": Filters.pink,
//     "Warm": Filters.blue,
//   };

//   Filters selectedFilter = Filters.pink;

//   Future<void> _pickVideo() async {
//     final picked = await picker.pickVideo(source: ImageSource.gallery);
//     if (picked != null) {
//       setState(() => _videoPath = picked.path);
//     }
//   }

//   Future<void> _applyFilterAndSave() async {
//     if (_videoPath == null) return;

//     setState(() => _processing = true);

//     await Permission.storage.request();

//     final directory = await Directory.systemTemp.createTemp();
//     final outputPath =
//         "${directory.path}/filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";

//     // Apply selected filter
//     final tapiocaBalls = [TapiocaBall.filter(selectedFilter, 0.2)];

//     final cup = Cup(Content(_videoPath!), tapiocaBalls);

//     await cup.suckUp(outputPath);

//     // ✅ Save video using GallerySaverPlus
//     //final bool? success = await GallerySaver.saveVideo(outputPath);
   

// // ...

// final bool? success = await GallerySaver.saveVideo(outputPath);

// if (success == true) {
//   print("Video saved successfully!");
// } else {
//   print("Failed to save video.");
// }

//     setState(() => _processing = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           success == true
//               ? "Filtered video saved to gallery!"
//               : "Failed to save video.",
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Tapioca Video Filter")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: _pickVideo,
//               child: Text("Select Video"),
//             ),
//             SizedBox(height: 20),
//             if (_videoPath != null)
//               Column(
//                 children: [
//                   Text("Select Filter:"),
//                   SizedBox(height: 10),
//                   Wrap(
//                     spacing: 8,
//                     children: filters.entries.map((e) {
//                       return ChoiceChip(
//                         label: Text(e.key),
//                         selected: selectedFilter == e.value,
//                         onSelected: (_) {
//                           setState(() => selectedFilter = e.value);
//                         },
//                       );
//                     }).toList(),
//                   ),
//                   SizedBox(height: 20),
//                   ElevatedButton(
//                     onPressed:
//                         _processing ? null : _applyFilterAndSave,
//                     child: _processing
//                         ? CircularProgressIndicator(color: Colors.white)
//                         : Text("Apply Filter & Save"),
//                   ),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }











// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:tapioca_v2/tapioca_v2.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
// import 'package:video_player/video_player.dart';

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: VideoFilterPage(),
//     );
//   }
// }

// class VideoFilterPage extends StatefulWidget {
//   @override
//   _VideoFilterPageState createState() => _VideoFilterPageState();
// }

// class _VideoFilterPageState extends State<VideoFilterPage> {
//   String? _videoPath;
//   bool _processing = false;
//   final picker = ImagePicker();
//   VideoPlayerController? _controller;

//   // Available filters
//  final Map<String, Filters> filters = {
//   "Pink": Filters.pink,
//   "Blue": Filters.blue,
//   "White": Filters.white,
// };

//   Filters selectedFilter = Filters.pink;

//   Future<void> _pickVideo() async {
//     final picked = await picker.pickVideo(source: ImageSource.gallery);

//     if (picked != null) {
//       _controller?.dispose();

//       _controller = VideoPlayerController.file(File(picked.path))
//         ..initialize().then((_) {
//           setState(() {});
//           _controller!.play();
//         });

//       setState(() {
//         _videoPath = picked.path;
//       });
//     }
//   }

// Future<void> _applyFilterAndSave() async {
//   if (_videoPath == null) return;

//   setState(() => _processing = true);

//   try {
//     final tempDir = await getTemporaryDirectory();
//     final tempOutput =
//         "${tempDir.path}/filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";

//     final tapiocaBalls = [
//       TapiocaBall.filter(selectedFilter, 1.0),
//     ];

//     final cup = Cup(Content(_videoPath!), tapiocaBalls);

//     await cup.suckUp(tempOutput);

//     // ✅ Use GallerySaver (correct way)
//     final bool? success =
//         await GallerySaver.saveVideo(tempOutput, albumName: "MyReelsApp");

//     setState(() => _processing = false);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           success == true
//               ? "Video saved successfully ✅"
//               : "Failed to save video ❌",
//         ),
//       ),
//     );
//   } catch (e) {
//     setState(() => _processing = false);
//     print("Save Error: $e");
//   }
// }

// //   Future<void> _applyFilterAndSave() async {
// //     if (_videoPath == null) return;

// //     setState(() => _processing = true);

// //    // await Permission.storage.request();
// //    if (Platform.isAndroid) {
// //   if (await Permission.videos.request().isDenied) {
// //     await Permission.videos.request();
// //   }
// // }

// //     final directory = await Directory.systemTemp.createTemp();
// //     final outputPath =
// //         "${directory.path}/filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";

// //     final tapiocaBalls = [
// //       TapiocaBall.filter(selectedFilter, 0.8),
// //     ];

// //     final cup = Cup(Content(_videoPath!), tapiocaBalls);

// //     await cup.suckUp(outputPath);

// //     final bool? success = await GallerySaver.saveVideo(outputPath);

// //     setState(() => _processing = false);

// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Text(
// //           success == true
// //               ? "Filtered video saved to gallery!"
// //               : "Failed to save video.",
// //         ),
// //       ),
// //     );
// //   }

// // Future<void> _applyFilterAndSave() async {
// //   if (_videoPath == null) return;

// //   setState(() => _processing = true);

// //   // ✅ Android 13+ permission fix
// //   if (Platform.isAndroid) {
// //     await Permission.videos.request();
// //   }

// //   final directory = await Directory.systemTemp.createTemp();
// //   final outputPath =
// //       "${directory.path}/filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";

// //   final tapiocaBalls = [
// //     TapiocaBall.filter(selectedFilter, 1.0),
// //   ];

// //   final cup = Cup(Content(_videoPath!), tapiocaBalls);

// //   await cup.suckUp(outputPath);

// //   // 🔥 Important: Provide filePath explicitly
// //   final bool? success =
// //       await GallerySaver.saveVideo(outputPath, albumName: "MyReelsApp");

// //   setState(() => _processing = false);

// //   ScaffoldMessenger.of(context).showSnackBar(
// //     SnackBar(
// //       content: Text(
// //         success == true
// //             ? "Filtered video saved to gallery!"
// //             : "Failed to save video.",
// //       ),
// //     ),
// //   );
// // }

//   @override
//   void dispose() {
//     _controller?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Tapioca Video Filter")),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: _pickVideo,
//               child: Text("Select Video"),
//             ),

//             SizedBox(height: 20),

//             // 🔥 VIDEO PREVIEW
//             if (_controller != null &&
//                 _controller!.value.isInitialized)
//               Column(
//                 children: [
//                   AspectRatio(
//                     aspectRatio: _controller!.value.aspectRatio,
//                     child: VideoPlayer(_controller!),
//                   ),
//                   SizedBox(height: 10),
//                   ElevatedButton(
//                     onPressed: () {
//                       setState(() {
//                         _controller!.value.isPlaying
//                             ? _controller!.pause()
//                             : _controller!.play();
//                       });
//                     },
//                     child: Icon(
//                       _controller!.value.isPlaying
//                           ? Icons.pause
//                           : Icons.play_arrow,
//                     ),
//                   ),
//                 ],
//               ),

//             SizedBox(height: 20),

//             if (_videoPath != null) ...[
//               Text(
//                 "Select Filter:",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 10),

//               Wrap(
//                 spacing: 8,
//                 children: filters.entries.map((e) {
//                   return ChoiceChip(
//                     label: Text(e.key),
//                     selected: selectedFilter == e.value,
//                     onSelected: (_) {
//                       setState(() => selectedFilter = e.value);
//                     },
//                   );
//                 }).toList(),
//               ),

//               SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: _processing ? null : _applyFilterAndSave,
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                 ),
//                 child: _processing
//                     ? SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 2,
//                         ),
//                       )
//                     : Text("Apply Filter & Save"),
//               ),
//             ]
//           ],
//         ),
//       ),
//     );
//   }
// }




// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:tapioca_v2/tapioca_v2.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:gallery_saver_plus/gallery_saver.dart';
// import 'package:video_player/video_player.dart';

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: VideoFilterPage(),
//     );
//   }
// }

// class VideoFilterPage extends StatefulWidget {
//   @override
//   _VideoFilterPageState createState() => _VideoFilterPageState();
// }

// class _VideoFilterPageState extends State<VideoFilterPage> {
//   String? _videoPath;
//   bool _processing = false;
//   final picker = ImagePicker();
//   VideoPlayerController? _controller;

//   // Only available tapioca filters
//   final Map<String, Filters> filters = {
//     "Pink": Filters.pink,
//     "Blue": Filters.blue,
//     "White": Filters.white,
//   };

//   Filters selectedFilter = Filters.pink;

//   // Pick video from gallery
//   Future<void> _pickVideo() async {
//     final picked = await picker.pickVideo(source: ImageSource.gallery);

//     if (picked != null) {
//       _controller?.dispose();
//       _controller = VideoPlayerController.file(File(picked.path))
//         ..initialize().then((_) {
//           setState(() {});
//           _controller!.play();
//         });

//       setState(() {
//         _videoPath = picked.path;
//       });
//     }
//   }

//   // Apply tapioca filter & save to gallery
//   Future<void> _applyFilterAndSave() async {
//     if (_videoPath == null) return;

//     setState(() => _processing = true);

//     // Request permissions
//     if (Platform.isAndroid) {
//       await Permission.videos.request();
//       await Permission.storage.request();
//     }

//     try {
//       // Create temporary output path
//       final tempDir = await Directory.systemTemp.createTemp();
//       final tempOutput =
//           "${tempDir.path}/filtered_${DateTime.now().millisecondsSinceEpoch}.mp4";

//       // Create TapiocaBall with selected filter (intensity 1.0)
//       final tapiocaBalls = [TapiocaBall.filter(selectedFilter, 1.0)];

//       final cup = Cup(Content(_videoPath!), tapiocaBalls);

//       // Apply filter
//       await cup.suckUp(tempOutput);

//       // Save video to gallery
//       final bool? success =
//           await GallerySaver.saveVideo(tempOutput, albumName: "MyReelsApp");

//       setState(() => _processing = false);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             success == true
//                 ? "Video saved successfully ✅"
//                 : "Failed to save video ❌",
//           ),
//         ),
//       );
//     } catch (e) {
//       setState(() => _processing = false);
//       print("Error applying filter: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("Error processing video ❌"),
//         ),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     _controller?.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Tapioca Video Filters")),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             ElevatedButton(
//               onPressed: _pickVideo,
//               child: Text("Select Video"),
//             ),
//             SizedBox(height: 20),
//             // Video preview
//             if (_controller != null && _controller!.value.isInitialized)
//               Column(
//                 children: [
//                   AspectRatio(
//                     aspectRatio: _controller!.value.aspectRatio,
//                     child: VideoPlayer(_controller!),
//                   ),
//                   SizedBox(height: 10),
//                   ElevatedButton(
//                     onPressed: () {
//                       setState(() {
//                         _controller!.value.isPlaying
//                             ? _controller!.pause()
//                             : _controller!.play();
//                       });
//                     },
//                     child: Icon(
//                       _controller!.value.isPlaying
//                           ? Icons.pause
//                           : Icons.play_arrow,
//                     ),
//                   ),
//                 ],
//               ),
//             SizedBox(height: 20),
//             // Filter selection & apply
//             if (_videoPath != null) ...[
//               Text(
//                 "Select Filter:",
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 10),
//               Wrap(
//                 spacing: 8,
//                 children: filters.entries.map((e) {
//                   return ChoiceChip(
//                     label: Text(e.key),
//                     selected: selectedFilter == e.value,
//                     onSelected: (_) {
//                       setState(() => selectedFilter = e.value);
//                     },
//                   );
//                 }).toList(),
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: _processing ? null : _applyFilterAndSave,
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
//                 ),
//                 child: _processing
//                     ? SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 2,
//                         ),
//                       )
//                     : Text("Apply Filter & Save"),
//               ),
//             ]
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Video Color Filter Demo',
      theme: ThemeData.dark(useMaterial3: true),
      home: const VideoFilterScreen(),
    );
  }
}

class VideoFilterScreen extends StatefulWidget {
  const VideoFilterScreen({super.key});

  @override
  State<VideoFilterScreen> createState() => _VideoFilterScreenState();
}

class _VideoFilterScreenState extends State<VideoFilterScreen> {
  VideoPlayerController? _controller;
  File? _videoFile;

  // Current filter
  ColorFilter _currentFilter = const ColorFilter.mode(
    Colors.transparent,
    BlendMode.srcOver,
  );

  final List<Map<String, dynamic>> _filters = [
    {'name': 'None', 'filter': const ColorFilter.mode(Colors.transparent, BlendMode.srcOver)},
    {'name': 'Grayscale', 'filter': const ColorFilter.mode(Colors.grey, BlendMode.saturation)},
    {'name': 'Sepia', 'filter': const ColorFilter.matrix(<double>[
      0.393, 0.769, 0.189, 0, 0,
      0.349, 0.686, 0.168, 0, 0,
      0.272, 0.534, 0.131, 0, 0,
      0,     0,     0,     1, 0,
    ])},
    {'name': 'Red Tint', 'filter': const ColorFilter.mode(Colors.redAccent, BlendMode.color)},
    {'name': 'Blue Tint', 'filter': const ColorFilter.mode(Colors.blueAccent, BlendMode.color)},
    {'name': 'Green Tint', 'filter': const ColorFilter.mode(Colors.greenAccent, BlendMode.color)},
    {'name': 'Warm', 'filter': const ColorFilter.mode(Color(0xFFFFD700), BlendMode.softLight)},
    {'name': 'Cool', 'filter': const ColorFilter.mode(Color(0xFF87CEEB), BlendMode.softLight)},
  ];

  Future<void> _pickVideo() async {
    final picker = ImagePicker();
    final picked = await picker.pickVideo(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      _videoFile = File(picked.path);
      _currentFilter = const ColorFilter.mode(Colors.transparent, BlendMode.srcOver);
    });

    await _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    if (_videoFile == null) return;

    _controller?.dispose();
    _controller = VideoPlayerController.file(_videoFile!);

    await _controller!.initialize();
    await _controller!.setLooping(true);
    await _controller!.play();

    setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Color Filter'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _videoFile == null
                  ? const Text('No video selected.\nTap the button below.')
                  : _controller == null || !_controller!.value.isInitialized
                      ? const CircularProgressIndicator()
                      : AspectRatio(
  aspectRatio: _controller!.value.aspectRatio,
  child: ClipRect(  // optional but good practice
    child: ColorFiltered(
      colorFilter: _currentFilter,
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ColoredBox(color: Colors.black),  // ← or Colors.grey[900] etc.
          VideoPlayer(_controller!),
        ],
      ),
    ),
  ),
),
            ),
          ),

          if (_videoFile != null) ...[
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(12),
              child: Text('Select Color Filter', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _filters.length,
                itemBuilder: (context, index) {
                  final f = _filters[index];
                  final isSelected = _currentFilter == f['filter'];

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: FilterChip(
                      label: Text(f['name']),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() {
                          _currentFilter = f['filter'];
                        });
                      },
                      backgroundColor: isSelected ? Colors.blue : null,
                      selectedColor: Colors.blue[700],
                    ),
                  );
                },
              ),
            ),
          ],

          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton.icon(
              onPressed: _pickVideo,
              icon: const Icon(Icons.video_library),
              label: const Text('Pick Video from Gallery'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(54),
              ),
            ),
          ),
        ],
      ),
    );
  }
}











