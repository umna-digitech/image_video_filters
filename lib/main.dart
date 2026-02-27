import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:my_reel/view/screenUtils_theme/screens/desktop_screen.dart';
import 'package:my_reel/view/screenUtils_theme/screens/mobile_screen.dart';
import 'package:my_reel/view/screenUtils_theme/screens/responsive_layout.dart';
import 'package:my_reel/view/screenUtils_theme/theme.dart';
import 'package:my_reel/view/video_filters/video_player.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      //designSize: const Size(360, 690),
      child: GetMaterialApp(debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
       home:
       VideoPlayerFilters()
       //Responsive_Layout(mobileBody: MobileScreen(), desktopBody: DesktopScreen())
       //ScreenUtilsAndTheme()
       //ReelVideoItem(videoUrl:)),
      ),
    );
  }
}
