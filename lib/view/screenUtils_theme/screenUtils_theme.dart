import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScreenUtilsAndTheme extends StatefulWidget {
  const ScreenUtilsAndTheme({super.key});

  @override
  State<ScreenUtilsAndTheme> createState() => _ScreenUtilsAndThemeState();
}


class _ScreenUtilsAndThemeState extends State<ScreenUtilsAndTheme> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
        appBar: AppBar(
            backgroundColor: Colors.white,
         title:  Text('ScreenUtils and Theme',style: TextStyle(fontSize: 18.sp),),
        ),        body:  Padding(
          padding:  EdgeInsets.all(8.0.r),
          child: Center(
            child: Column(children:[
              //const Text('ScreenUtils and Theme'),
              TextField(
                  decoration: InputDecoration(
                      labelText: 'Email',labelStyle: TextStyle(fontSize: 16),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0.r),
                      ),
                  ),
              ),
              SizedBox(height:20.h),
              TextField(
                  decoration: InputDecoration(
                      labelText: 'Email',labelStyle: TextStyle(fontSize: 16.sp),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                      ),
                  ),
              ),
              Padding(
                padding:  EdgeInsets.all(8.0.r),
                child: ElevatedButton(onPressed: (){
                  
                }, child: Text('Button',style: TextStyle(fontSize: 12.sp),)),
              ),

             
            ])
          ),
        ),
    );
  }
}