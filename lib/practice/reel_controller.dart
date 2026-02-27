import 'dart:core';
import 'package:get/get.dart';
import 'package:my_reel/models/reel_model.dart';
import 'package:video_player/video_player.dart';

class MyReelController extends GetxController {
  final RxList<ReelModel> reel = <ReelModel>[].obs; //UI data
  final Map<int, VideoPlayerController> playableVideos = {}; //Ready controller ko store kare
  final Map<int, Future<VideoPlayerController>> initializedVideos ={}; //Check kare already loading ho raha hai ya nahi

  final List<String> videoUrls = [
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
    "https://media.istockphoto.com/id/1574026016/video/a-chick-of-great-spotted-woodpecker-calls-adult.mp4?s=mp4-640x640-is&k=20&c=Yd46YNLNdH4ZGcGEYKC6pgzo-y0eDWPDzbgDHmgYxpI=",
    "https://media.istockphoto.com/id/1417407348/video/multi-color-leaves-in-kortright-centre-conservation-at-autumn-woodbridge-vaughan-canada.mp4?s=mp4-640x640-is&k=20&c=CLkIO_UaNAqTWIB8ezJAc5wN95_HhRpN6XfVGh7RCmY=",
    "https://media.istockphoto.com/id/1794202784/video/young-woman-working-from-home-on-laptop.mp4?s=mp4-640x640-is&k=20&c=_SzHC0vOa48IsR-ujm6Vp-1g3129nAjpIqJ7wlJPdUU=",
    'https://media.istockphoto.com/id/2027880757/video/embracing-natures-splendor-woman-revels-in-mountain-majesty-she-stands-on-the-summit-of-a.mp4?s=mp4-640x640-is&k=20&c=9WQ3rRQ_t6EAgY0rrY4to885ZRH2fj-2Op2V9MazYUg=',
    'http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
  ];

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadVideos();
  }

  void loadVideos() {
    reel.value = videoUrls.map((url) {
      int index = videoUrls.indexOf(url);  //Matlab yeh bata raha hai ke element list mein kis position par hai.
      return ReelModel(
        videoUrl: url,
        username: 'User$index',
        caption: 'Video $index',
      );
    }).toList();
  }

  // void loadPreVideos(int startIndex, int totalReels) {
  //   print( "\n\n\nPreloading videos from $startIndex to ${startIndex + totalReels}\n\n\n", );
  //   for (int i = startIndex;   i < startIndex + totalReels && i < reel.length;    i++ )
  //   //startIndex + count = 2 + 3 = 5         //List ke size se bahar na chale jao.    //Matlab next index par chala jayega.
  //   //i = 2, 3, 4
  //   { getControllerr(i); }
  // }

  // void reInitializedVideos(int startIndex, int totalReels) {
  //   print("\n\n\nPreloading videos from $startIndex to ${startIndex + totalReels}\n\n\n",);
  //   for (
  //     // int i = startIndex;  i < startIndex + totalReels &&             i < reel.length;       i--
  //     int i = startIndex;
  //     i >= startIndex - totalReels + 1 && i >= 0;
  //     i--
  //   )
  //   //startIndex + totalReels = 2 + 3 = 5         //List ke size se bahar na chale jao.    //Matlab next index par chala jayega.
  //   //i = 2, 3, 4
  //   { getControllerr(i);}
  // }


  Future<VideoPlayerController> getControllerr(int index) {
    if (initializedVideos.containsKey(index)) {
      return initializedVideos[index]!;  //list
    }

    final videoPlayerFuture = initializedController(index);   ///initializedController(3)
    initializedVideos[index] = videoPlayerFuture;  //Future store karo
    return videoPlayerFuture;  
  }
  

  Future<VideoPlayerController> initializedController(int index) async {
    // ✅ 1. Check index safety (Prevents RangeError)
    if (index < 0 || index >= reel.length) {
      throw RangeError('Invalid index: $index');
    }

    final controller = VideoPlayerController.networkUrl(
      Uri.parse(reel[index].videoUrl),
    );

    try {
      await controller.initialize();
      controller.setLooping(true);

      print("✅ Video INITIALIZED at index: $index");

      playableVideos[index] = controller;      //playableVideos = {3: controllerObject} map mai store krdia

      return controller;
    } catch (e) {
      // ❌ If error happens, clean everything
      print('Video initialization EERROR: $e');

      await controller.dispose(); // free memory
      playableVideos.remove(index);
      initializedVideos.remove(index);

      rethrow;
    }
  }


  int _lastIndex = 0;

  void onPageChanged(int index) {
    print("========== CURRENT INDEX: $index ==========");

    _playVideoAt(index);

    // 🔥 SCROLL DOWN
    if (index > _lastIndex) {
      print("===================⬇ Scrolling DOWN================");

      // Initialize next 5
      for (int i = index;   i <= index + 5 && i < reel.length;     i++) {
        if (!playableVideos.containsKey(i)) {
          print("=========Initializing (DOWN) video at index: $i==========");
        //  getControllerr(i);
        }
      }

      // Dispose upper 5
      for (int i = index - 6;      i >= 0;     i--) {
        if (playableVideos.containsKey(i)) {
          print("=======Disposing (UP) video at index: $i=========");
          playableVideos[i]?.dispose();
          playableVideos.remove(i);
          initializedVideos.remove(i);
        }
      }
    }

    // 🔥 SCROLL UP
    else if (index < _lastIndex) {
      print("===============⬆ Scrolling UP=====================");
      // Initialize upper 5
      for (int i = index; i >= index - 5 && i >= 0; i--) {
        if (!playableVideos.containsKey(i)) {
          print(
            "=====================Initializing (UP) video at index: $i==================",
          );
          getControllerr(i);
        }
      }

      // Dispose lower 5
      for (int i = index + 6; i < reel.length; i++) {
        if (playableVideos.containsKey(i)) {
          print(
            "====================Disposing (DOWN) video at index: $i===============",
          );
          playableVideos[i]?.dispose();
          playableVideos.remove(i);
          initializedVideos.remove(i);
        }
      }
    }
    _lastIndex = index;
  }



  // void disposeNextBatch(int startIndex) {
  //   for (int i = startIndex + 5; i < reel.length; i++) {
  //     playableVideos[i]?.dispose();
  //     playableVideos.remove(i);
  //     initializedVideos.remove(i);
  //   }
  // }

  void _playVideoAt(int index) {
    // If controller is ready, play. If loading, wait then play.
    getControllerr(index).then((controller) {
      controller.play();
    });
  }

  void _pauseVideoAt(int index) {
    playableVideos[index]?.pause();
  }




  void playController(int index) {
    _playVideoAt(index);
  }

  void pauseController(int index) {
    _pauseVideoAt(index);
  }

  void toggleLike(int index) {
    reel[index].isLiked = !reel[index].isLiked;
    reel.refresh();
  }

  @override
  void onClose() {
    for (var controller in playableVideos.values) {
      controller.dispose();
    }
    super.onClose();
  }

    void disposePreviousBatch(int startIndex) {
        print("---- Disposing Previous Batch ----");

    for (int i = 0; i < startIndex && i < reel.length; i++) {
      playableVideos[i]?.dispose();
      playableVideos.remove(i);
      initializedVideos.remove(i);
    }

      print("---- Previous Batch Dispose Completed ----");

  }
}
