import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:video_player/video_player.dart';
import 'package:video_trimmer/video_trimmer.dart';

class VideoPlayerFilters extends StatefulWidget {
  const VideoPlayerFilters({super.key});

  @override
  State<VideoPlayerFilters> createState() => _VideoPlayerFiltersState();
}

class _VideoPlayerFiltersState extends State<VideoPlayerFilters> {
  late VideoPlayerController controller;
  final Trimmer trimmer = Trimmer();
  double brightnessValue = 0;
  var startValue = 0.0.obs;
  var endValue = 0.0.obs;

  @override
  void initState() {
    // TODO: implement initState
    controller = VideoPlayerController.network(
      //'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      //'https://www.pexels.com/video/woman-counting-money-on-the-couch-6699598/mp4'
      'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerMeltdowns.mp4'
    );
    controller.initialize().then((_) {
      setState(() {});
    });
    super.initState();
  }

  Color defaultColor = Colors.red;
  var myColors = [Colors.red, Colors.blue, Colors.green, Colors.yellow];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ColorFiltered(
          colorFilter: ColorFilter.mode(
            defaultColor.withOpacity(0.5),
            BlendMode.overlay,
          ),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  controller.value.isInitialized
                      ? AspectRatio(
                          aspectRatio: controller.value.aspectRatio,
                          child: ColorFiltered(
                            colorFilter: ColorFilter.matrix([
                              1,
                              0,
                              0,
                              0,
                              brightnessValue,
                              0,
                              1,
                              0,
                              0,
                              brightnessValue,
                              0,
                              0,
                              1,
                              0,
                              brightnessValue,
                              0,
                              0,
                              0,
                              1,
                              0,
                            ]),
                            child: VideoPlayer(controller),
                          ),
                          //)
                        )
                      : VideoProgressIndicator(
                          controller,
                          allowScrubbing: true,
                          colors: VideoProgressColors(
                            playedColor: Colors.red,
                            bufferedColor: Colors.grey,
                          ),
                        ),
                  Row(
                    children: [
                      ...myColors.map(
                        (e) => Padding(
                          padding: EdgeInsets.all(5),
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                defaultColor = e;
                              });
                            },
                            child: Container(width: 20, height: 20, color: e),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
        
              Slider(
                value: brightnessValue,
                min: -100,
                max: 100,
                onChanged: (value) {
                  setState(() {
                    brightnessValue = value;
                  });
                },
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Duration current = controller.value.position;
                      controller.seekTo(current - Duration(seconds: 2));
                    },
                    icon: Icon(Icons.arrow_back),
                  ),
                  IconButton(
                    onPressed: () async {
                      if (controller.value.isPlaying) {
                        await controller.pause();
                      } else {
                        controller.play();
                      }
                      setState(() {});
                    },
                    icon: Icon(
                      controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Duration current = controller.value.position;
                      controller.seekTo(current + Duration(seconds: 2));
                    },
                    icon: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
