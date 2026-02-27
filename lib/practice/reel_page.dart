import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_reel/practice/reel_controller.dart';
import 'package:video_player/video_player.dart';
import '../../models/reel_model.dart';

class PracticeReelPage extends StatefulWidget {
  const PracticeReelPage({super.key});

  @override
  State<PracticeReelPage> createState() => _PracticeReelPageState();
}

class _PracticeReelPageState extends State<PracticeReelPage> {
  final MyReelController controller = Get.put(MyReelController());
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Obx(() {
        if (controller.reel.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return PageView.builder(
          scrollDirection: Axis.vertical,
          controller: _pageController,
          itemCount: controller.reel.length,
          onPageChanged: (index) {
            controller.onPageChanged(index);
          },
          itemBuilder: (context, index) {
            return ReelPlayerItem(
              reel: controller.reel[index],
              index: index,
              controller: controller,
            );
          },
        );
      }),
    );
  }
}



class ReelPlayerItem extends StatefulWidget {
  final ReelModel reel;
  final int index;
  final MyReelController controller;

  const ReelPlayerItem({
    super.key,
    required this.reel,
    required this.index,
    required this.controller,
  });

  @override
  State<ReelPlayerItem> createState() => _ReelPlayerItemState();
}

class _ReelPlayerItemState extends State<ReelPlayerItem>
    with SingleTickerProviderStateMixin {
  VideoPlayerController? _videoController;
  bool _initialized = false;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
    _initializeController();
  }



  Future<void> _initializeController() async {
    _videoController = await widget.controller.getControllerr(widget.index);
    if (!mounted) return;    //Agar widget screen par nahi hai → function band kar do
    setState(() {
      _initialized = true;  
    });
    // Auto-play if first item
    if (widget.index == 0) {
      _videoController?.play();
    }
  }
// Video controller lao
// Wait karo jab tak ready na ho
// Check karo widget abhi bhi screen par hai ya nahi
// UI update karo (loading se video dikhao)
// Agar pehli reel hai → auto play karo



  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Video Layer
        GestureDetector(
          onTap: () {
            if (_videoController != null && _initialized) {
              if (_videoController!.value.isPlaying) { // Kya video abhi chal raha hai?
                _videoController!.pause();
                _animationController.stop();
              } else {
                _videoController!.play();
                _animationController.repeat();
              }
              setState(() {}); // trigger rebuild to show/hide icon
            }
          },
          child: Container(
            color: Colors.black,
            child: Center(
              child: _initialized && _videoController != null
                  ? AspectRatio(
                      aspectRatio: _videoController!.value.aspectRatio,
                      child: VideoPlayer(_videoController!),
                    )
                  : const CircularProgressIndicator(color: Colors.white),
            ),
          ),
        ),       




             if (_initialized && _videoController != null && !_videoController!.value.isPlaying)
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow,
                size: 60,
                color: Colors.white70,
              ),
            ),
          ),

        // UI Overlay (Gradient for readability)
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8),
                ],
                begin: Alignment.center,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOverlay() {
    return Positioned(
      bottom: 20,
      left: 16,
      right: 16,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Left Side: User Info & Caption
         

          const SizedBox(width: 10),

          // Right Side: Action Buttons
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
            
              
              // Rotating Music Disc
              RotationTransition(
                turns: _animationController,
                child: Container(
                  width: 50,
                  height: 50,
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://ui-avatars.com/api/?name=Music',
                    ), // placeholder
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  
       

}