import 'package:flutter/material.dart';
import 'package:my_reel/controller/textTheme.dart';

class AppTheme{
  
  static ThemeData lightTheme=ThemeData(
 brightness: Brightness.light,
 textTheme: AppTextTheme.lightTextTheme 
  );

  static ThemeData darkTheme=ThemeData(
    brightness: Brightness.dark,
    textTheme: AppTextTheme.darkTextTheme
  );

}