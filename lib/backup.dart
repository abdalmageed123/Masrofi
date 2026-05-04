import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class BackupScreen extends StatelessWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('النسخ الاحتياطي'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.cloud_upload),
              label: Text(
                'حفظ نسخة احتياطية',
                style: GoogleFonts.cairo(fontSize: 16.sp),
              ),
              onPressed: () {
                // سيتم لاحقًا ربطها بوظيفة الحفظ
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('🚧 سيتم تنفيذ الحفظ لاحقًا')),
                );
              },
            ),
            SizedBox(height: 20.h),
            ElevatedButton.icon(
              icon: const Icon(Icons.restore),
              label: Text(
                'استرجاع نسخة احتياطية',
                style: GoogleFonts.cairo(fontSize: 16.sp),
              ),
              onPressed: () {
                // سيتم لاحقًا ربطها بوظيفة الاسترجاع
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('🚧 سيتم تنفيذ الاسترجاع لاحقًا')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
