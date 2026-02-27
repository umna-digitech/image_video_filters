import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../models/reel_model.dart';

class ReelsController extends GetxController {
  final RxList<ReelModel> reels = <ReelModel>[].obs;
  // Map to store initialized controllers
  final Map<int, VideoPlayerController> playableVideoControllers = {};
  // Map to store initialization futures to prevent duplicate initialization
  final Map<int, Future<VideoPlayerController>> _initializationFutures = {};

  final List<String> _videoUrls = [
    "https://media.istockphoto.com/id/1574026016/video/a-chick-of-great-spotted-woodpecker-calls-adult.mp4?s=mp4-640x640-is&k=20&c=Yd46YNLNdH4ZGcGEYKC6pgzo-y0eDWPDzbgDHmgYxpI=",
    "https://media.istockphoto.com/id/1417407348/video/multi-color-leaves-in-kortright-centre-conservation-at-autumn-woodbridge-vaughan-canada.mp4?s=mp4-640x640-is&k=20&c=CLkIO_UaNAqTWIB8ezJAc5wN95_HhRpN6XfVGh7RCmY=",
    "https://media.istockphoto.com/id/1794202784/video/young-woman-working-from-home-on-laptop.mp4?s=mp4-640x640-is&k=20&c=_SzHC0vOa48IsR-ujm6Vp-1g3129nAjpIqJ7wlJPdUU=",
    'https://media.istockphoto.com/id/2027880757/video/embracing-natures-splendor-woman-revels-in-mountain-majesty-she-stands-on-the-summit-of-a.mp4?s=mp4-640x640-is&k=20&c=9WQ3rRQ_t6EAgY0rrY4to885ZRH2fj-2Op2V9MazYUg=',
    'https://media.istockphoto.com/id/1793734048/video/woman-using-laptop-at-home.mp4?s=mp4-640x640-is&k=20&c=gVBKpegurgNPwkbdk0FPfWHhraEh3NBTdHNyHS0_Qes=',
    'https://mazwai.com/videvo_files/video/free/2014-07/small_watermarked/luke_gibson--my_paddle_preview.webm',
    'https://mazwai.com/videvo_files/video/free/2014-05/small_watermarked/christian_cruz--travel_ii_preview.webm',
    'https://media.istockphoto.com/id/1473860079/video/amsterdam-keizersgracht-canal-at-dusk.mp4?s=mp4-640x640-is&k=20&c=1pCuWwBb-FznoZ5-UtM6QRnBGE_sNVebXwvrFk4x8N4=',
    'https://mazwai.com/videvo_files/video/free/2020-07/small_watermarked/200618_Covid%20BLM%20Portraits_04_HD_002_preview.webm',
    'https://mazwai.com/videvo_files/video/free/2014-08/small_watermarked/davide_quatela--people_in_frankfurt_preview.webm',
  ];

  @override
  void onInit() {
    super.onInit();
    _loadReels();
    // Initialize 5 videos first
    _preloadVideos(0, 5);
  }

  void _loadReels() {
    reels.value = _videoUrls.map((url) {
      int index = _videoUrls.indexOf(url);
      return ReelModel(
        videoUrl: url,
        username: 'User ${index + 1}',
        caption: 'Amazing video #${index + 1} from our collection.',
        musicName: 'Original Audio',
        likes: (index + 1) * 150,
        comments: (index + 1) * 20,
        shares: (index + 1) * 5,
      );
    }).toList();
  }





  /// Preloads a batch of videos
  void _preloadVideos(int startIndex, int count) {
    print(
      "\n\n\nPreloading videos from $startIndex to ${startIndex + count}\n\n\n",
    );
    for (int j = startIndex; j < startIndex + count && j < reels.length; j++) {
                              //startIndex + count = 2 + 3 = 5
                              //i = 2, 3, 4
      //getController(i); 
      getController(j);
       // Trigger initialization
    }
  }





  Future<VideoPlayerController> getController(int index) {
    if (_initializationFutures.containsKey(index)) {
      return _initializationFutures[index]!;
    }

    final videoPlayerFuture = _initializeController(index);
    _initializationFutures[index] = videoPlayerFuture;
    return videoPlayerFuture;
  }






  Future<VideoPlayerController> _initializeController(int index) async {
    // Configure video player
    final controller = VideoPlayerController.networkUrl(
      Uri.parse(reels[index].videoUrl),
    );

    // Add to synchronous map for immediate access if needed (will be uninitialized briefly)
    // Place in map before initialization to avoid race conditions
    playableVideoControllers[index] = controller;

    try {
      await controller.initialize();
      await controller.setLooping(true);
    } catch (e) {
      print("Error initializing video at index $index: $e");
      // Clean up if initialization fails
      playableVideoControllers.remove(index);
      _initializationFutures.remove(index);
      rethrow;
    }
    return controller;
  }






  /// Called when the user swipes to a new page
  void onPageChanged(int index) {
    // 1. Play current video
    _playVideoAt(index);

    // 2. Pause previous video
    if (index > 0) {
      _pauseVideoAt(index - 1);
    }

    // 3. Pause next video (if it was pre-playing or just to be safe)
    if (index < reels.length - 1) {
      _pauseVideoAt(index + 1);
    }

    // 4. Initialization Logic
    // "When user reaches on 4th video initialize the next 5 and so on."
    // 4th video is index 3.
    // Logic: If (index + 2) is a multiple of 5, we are at the 4th item of a batch of 5 (indices 3, 8, 13...).
    if ((index + 2) % 5 == 0) {
      // Calculate start of the next batch
      int nextBatchStart = index + 2;
      _preloadVideos(nextBatchStart, 5);
    }
  }














  void _playVideoAt(int index) {
    // If controller is ready, play. If loading, wait then play.
    getController(index).then((controller) {
      controller.play();
    });
  }
  

  void _pauseVideoAt(int index) {
    playableVideoControllers[index]?.pause();
  }


  void playController(int index){
  _playVideoAt(index);
  }

  void pauseController(int index) {
   _pauseVideoAt(index);
  } 

  void toggleLike(int index) {
    reels[index].isLiked = !reels[index].isLiked;
    reels.refresh();
  }

  @override
  void onClose() {
    for (var controller in playableVideoControllers.values) {
      controller.dispose();
    }
    super.onClose();
  }
}