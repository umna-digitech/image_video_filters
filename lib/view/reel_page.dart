import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:my_reel/controller/reel_controller.dart';
import 'package:video_player/video_player.dart';
import '../../models/reel_model.dart';

class ReelPage extends StatefulWidget {
  const ReelPage({super.key});

  @override
  State<ReelPage> createState() => _ReelPageState();
}

class _ReelPageState extends State<ReelPage> {
  final ReelsController controller = Get.put(ReelsController());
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
        if (controller.reels.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        return PageView.builder(
          scrollDirection: Axis.vertical,
          controller: _pageController,
          itemCount: controller.reels.length,
          onPageChanged: (index) {
            controller.onPageChanged(index);
          },
          itemBuilder: (context, index) {
            return ReelPlayerItem(
              reel: controller.reels[index],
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
  final ReelsController controller;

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
    _videoController = await widget.controller.getController(widget.index);
    if (!mounted) return;
    setState(() {
      _initialized = true;
    });
    // Auto-play if first item
    if (widget.index == 0) {
      _videoController?.play();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    // Don't dispose video controller here as it's managed by ReelsController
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
              if (_videoController!.value.isPlaying) {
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

        // Play/Pause Icon Overlay
        if (_initialized &&
            _videoController != null &&
            !_videoController!.value.isPlaying)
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

        // Info & Actions
        //_buildOverlay(),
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
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage(widget.reel.profileUrl),
                      backgroundColor: Colors.grey[800],
                    ),
                    const SizedBox(width: 10),
                    Text(
                      widget.reel.username,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.verified,
                      color: Colors.blueAccent,
                      size: 16,
                    ),
                    const SizedBox(width: 10),
                    // Follow button placeholder
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Follow',
                        style: TextStyle(color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  widget.reel.caption,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.music_note, color: Colors.white, size: 14),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        widget.reel.musicName,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // Right Side: Action Buttons
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildActionItem(
                icon: widget.reel.isLiked
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: widget.reel.isLiked ? Colors.red : Colors.white,
                label: _formatNumber(widget.reel.likes),
                onTap: () => widget.controller.toggleLike(widget.index),
              ),
              const SizedBox(height: 20),
              _buildActionItem(
                icon: Icons.comment_rounded,
                label: _formatNumber(widget.reel.comments),
                onTap: () {},
              ),
              const SizedBox(height: 20),
              _buildActionItem(
                icon: Icons.share_rounded, // or any tailored share icon
                label: _formatNumber(widget.reel.shares), // 'Share' or number
                onTap: () {},
              ),
              const SizedBox(height: 20),
              const Icon(Icons.more_vert, color: Colors.white),
              const SizedBox(height: 20),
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

  Widget _buildActionItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color color = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}k';
    }
    return number.toString();
  }
}