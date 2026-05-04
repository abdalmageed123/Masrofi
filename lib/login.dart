import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/loding.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool isLogin = true;

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF31D0AA);
    final bgColor = const Color(0xFFF9F9F9);

    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 40.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // شعار أو أيقونة
              Icon(Icons.wallet_rounded, size: 90.sp, color: primaryColor),
              SizedBox(height: 16.h),
        
              // عنوان الصفحة
              Text(
                isLogin ? 'تسجيل الدخول' : 'إنشاء حساب',
                style: GoogleFonts.cairo(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 32.h),
        
              // حقل الإيميل
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.email),
                  hintText: 'البريد الإلكتروني',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
              ),
              SizedBox(height: 20.h),
        
              // حقل كلمة المرور
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock),
                  hintText: 'كلمة المرور',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                ),
              ),
              SizedBox(height: 30.h),
        
              // زر الدخول / التسجيل
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                  onPressed: () {
                     ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تم تسجيل الدخول بنجاح'),backgroundColor: Colors.redAccent,),);
             
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>MyDelayedActionPage()));
           
                    // TODO: تسجيل الدخول أو إنشاء حساب
                  },
                  child: Text(
                    isLogin ? 'دخول' : 'تسجيل',
                    style: GoogleFonts.cairo(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
        
              SizedBox(height: 16.h),
        
              // زر تبديل بين تسجيل / دخول
              TextButton(
                onPressed: () {
                  setState(() => isLogin = !isLogin);
                },
                child: Text(
                  isLogin ? 'ما عندك حساب؟ أنشئ واحد الآن' : 'عندك حساب؟ سجّل الدخول',
                  style: GoogleFonts.cairo(
                    fontSize: 14.sp,
                    color:primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
