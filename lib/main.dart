import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nuraetask/Theme/appTheme.dart';
import 'package:nuraetask/View/Screens/MessageScreen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Nurae Mobility Task',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme(context),
          home: MessageScreen(),
        );
      },
    );
  }
}
