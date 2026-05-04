import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:untitled3/login.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (index) {
                  setState(() {
                    isLastPage = index == 2;
                  });
                },
                children: [
                  _buildPage(
                    image: 'lib/images/expense1.png',
                    title: 'تابع مصروفك بدقة',
                    desc: 'سجل كل عملية شراء يومية وتعرف على مصاريفك.',
                  ),
                  _buildPage(
                    image: 'lib/images/expense2.png',
                    title: 'نظم دخلك وأهدافك',
                    desc: 'حدد ميزانية شهرية وتابع أهداف الادخار بسهولة.',
                  ),
                  _buildPage(
                    image: 'lib/images/expense3.png',
                    title: 'تقارير سهلة وواضحة',
                    desc: 'احصل على مخططات وتقارير لتساعدك في قراراتك المالية.',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            SmoothPageIndicator(
              controller: _controller,
              count: 3,
              effect: WormEffect(
                dotHeight: 10.h,
                dotWidth: 10.w,
                activeDotColor: Colors.teal,
              ),
            ),
            SizedBox(height: 30.h),
            ElevatedButton(
              onPressed: () {
                if (isLastPage) {
                  // روح للصفحة الرئيسية
                  Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AuthScreen()),
          );
                } else {
                  _controller.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                minimumSize: Size(double.infinity, 50.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
              child: Text(
                isLastPage ? 'ابدأ الآن' : 'التالي',
                style: GoogleFonts.cairo(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage({
    required String image,
    required String title,
    required String desc,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(image, height: 240.h),
        SizedBox(height: 30.h),
        Text(
          title,
          style: GoogleFonts.cairo(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 15.h),
        Text(
          desc,
          textAlign: TextAlign.center,
          style: GoogleFonts.cairo(
            fontSize: 16.sp,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
