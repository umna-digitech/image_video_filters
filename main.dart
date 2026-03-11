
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












