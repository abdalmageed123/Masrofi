import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/add.dart';
import 'package:untitled3/datelies.dart';
import 'package:untitled3/login.dart';

class HomeScreen extends StatefulWidget {
  final bool b;

  HomeScreen({super.key, this.b = true});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String s = '1700';
  String s1 = '300';
  List<Widget> op = [
    Card(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      child: ListTile(
        leading: Text("🍔", style: TextStyle(fontSize: 20)),
        title: Text('مصروف: طعام'),
        subtitle: Text('8 يونيو 2025'),
        trailing: Text('- 20 دولار', style: TextStyle(color: Colors.red)),
      ),
    ),
    Card(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      child: ListTile(
        leading: Text("🚗", style: TextStyle(fontSize: 20)),
        title: Text('مصروف: مواصلات'),
        subtitle: Text('3 يونيو 2025'),
        trailing: Text('- 10 دولار', style: TextStyle(color: Colors.red)),
      ),
    ),
    Card(
      margin: EdgeInsets.symmetric(vertical: 8.h),
      child: ListTile(
        leading: Text("🛍️", style: TextStyle(fontSize: 20)),
        title: Text('مصروف:تسوق'),
        subtitle: Text('4 مايو 2025'),
        trailing: Text('- 40 دولار', style: TextStyle(color: Colors.red)),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF31D0AA);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'مصروفي',
          style: GoogleFonts.cairo(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تم تسجيل الخروج'),backgroundColor: Colors.redAccent,),);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AuthScreen()),
              );
              // TODO: تسجيل خروج من Firebase
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // كرت الرصيد والمصروف
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'الرصيد الحالي:',
                    style: GoogleFonts.cairo(fontSize: 16.sp),
                  ),
                  Text(
                    '$s دولار',
                    style: GoogleFonts.cairo(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'مصاريف هذا الشهر:',
                    style: GoogleFonts.cairo(fontSize: 16.sp),
                  ),
                  Text(
                    '$s1 دولار',
                    style: GoogleFonts.cairo(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),

            // عنوان العمليات
            Text(
              'العمليات الأخيرة',
              style: GoogleFonts.cairo(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8.h),

            // قائمة العمليات
            Expanded(
              child: ListView.builder(
                itemBuilder:
                    (context, i) => InkWell(
                      onTap: () {
                        i == 0
                            ? Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => TransactionDetailsScreen(
                                      type: 'مصروف',
                                      category: "طعام",
                                      amount: 20,
                                      name: "فلافل ب10 ومسبحةب7 وعصيرب3",
                                      date: "8 2025 يونيو",
                                    ),
                              ),
                            )
                            : Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => TransactionDetailsScreen(
                                      type: 'مصروف',
                                      category: "تسوق",
                                      amount: 40,
                                      name: "بيت للموبايل ب10 وحقيبة ظهر ب30",
                                      date: "4 2025 يونيو",
                                    ),
                              ),
                            );

                        Timer(Duration(seconds: 2), () {
                          if (i == 1) {
                            setState(() {
                              op.removeAt(i);
                            });
                          }
                          if (i == 0) {
                            setState(() {
                              op.removeAt(i);
                              op.add(
                                Card(
                                  margin: EdgeInsets.symmetric(vertical: 8.h),
                                  child: ListTile(
                                    leading: Text(
                                      "🍔",
                                      style: TextStyle(fontSize: 20),
                                    ),
                                    title: Text('مصروف: طعام'),
                                    subtitle: Text('8 يونيو 2025'),
                                    trailing: Text(
                                      '- 22 دولار',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ),
                              );
                              s1 = "302";
                            });
                          }
                        });
                      },
                      child: op[i],
                    ),
                itemCount: op.length,
              ),
            ),
          ],
        ),
      ),

      // زر الإضافة
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        child: const Icon(Icons.add),
        onPressed: () {
          print("10");

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTransactionScreen()),
          );
          Timer(Duration(seconds: 2), () {
            setState(() {
              s = "1800";
              op.add(
                Card(
                  child: ListTile(
                    leading: Text("💵", style: TextStyle(fontSize: 20)),
                    title: Text("دخل:حوالة"),
                    subtitle: Text('10 يونيو 2025'),
                    trailing: Text(
                      '- 100 دولار',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
              );
              print(op.length);
            });
          });
        },
      ),
    );
  }
}
