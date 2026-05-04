import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('عن التطبيق'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '🧾 مصروفي هو تطبيق بسيط يساعدك على تتبع مصاريفك اليومية وإدارة دخلك بشكل احترافي.',
              style: GoogleFonts.cairo(fontSize: 16.sp),
            ),
            SizedBox(height: 20.h),
            Text('👨‍💻 المطور: عبد المجيد', style: GoogleFonts.cairo(fontSize: 16.sp)),
            Text('📧 التواصل: abdelmajid@email.com', style: GoogleFonts.cairo(fontSize: 16.sp)),
            Text('📱 النسخة: 1.0.0', style: GoogleFonts.cairo(fontSize: 16.sp)),
          ],
        ),
      ),
    );
  }
}
