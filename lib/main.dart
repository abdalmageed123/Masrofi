import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled3/add.dart';
import 'package:untitled3/categories.dart';
import 'package:untitled3/datelies.dart';
import 'package:untitled3/home.dart';
import 'package:untitled3/homemain.dart';
import 'package:untitled3/login.dart';
import 'package:untitled3/boarding.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:untitled3/report.dart';
import 'package:untitled3/setting.dart';

void main() async {
  await initializeDateFormatting('ar', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 773),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(debugShowCheckedModeBanner: false,themeMode:ThemeMode.dark ,locale: Locale('en'),
          title: 'Flutter Demo',
          theme: ThemeData(
          //  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: OnBoardingScreen(),
        );
      },
    );
  }
}
