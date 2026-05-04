// import 'dart:nativewrappers/_internal/vm/lib/async_patch.dart';

// import 'package:flutter/material.dart';
// import 'package:untitled3/home.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({super.key});

//   @override
//   State<SplashScreen> createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
//  late Timer _timer;
//   @override
//   void initState() {

//   _timer = Timer(Duration(seconds: 3), (Timer timer) {
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => HomeScreen()),
//       );
//       super.initState();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: CircularProgressIndicator(), // صورة الـ splash
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:untitled3/home.dart';
import 'package:untitled3/homemain.dart';

class MyDelayedActionPage extends StatefulWidget {
  @override
  _MyDelayedActionPageState createState() => _MyDelayedActionPageState();
}

class _MyDelayedActionPageState extends State<MyDelayedActionPage> {
  @override
  void initState() {
    super.initState();

    // تنفيذ أمر بعد 5 ثواني
    Timer(Duration(seconds: 1), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>MainNavigationScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("انتظر قليلاً... 🕒", style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
