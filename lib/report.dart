import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dataMap = <String, double>{
      "🍔 طعام": 150,
      "🚗 مواصلات": 50,
      "🛍️ تسوق": 100,
    };

    final totalIncome = 2000.0;
    final totalExpense = 300.0;
    final net = totalIncome - totalExpense;

    return Scaffold(
      appBar: AppBar(
        title: const Text('التقارير'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '📅 تقارير شهر يونيو',
              style: GoogleFonts.cairo(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20.h),

            // Pie Chart
            Center(
              child: PieChart(
                dataMap: dataMap,
                chartRadius: 150.r,
                animationDuration: const Duration(milliseconds: 800),
                chartType: ChartType.ring,
                chartValuesOptions: const ChartValuesOptions(
                  showChartValuesInPercentage: true,
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // المعلومات النصية
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              child: Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  children: [
                    _infoRow('💰 الدخل:', '$totalIncome دولار'),
                    _infoRow('💸 المصروف:', '$totalExpense دولار'),
                    _infoRow('🧮 الصافي:', '$net دولار'),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: GoogleFonts.cairo(fontSize: 16.sp)),
          Text(value, style: GoogleFonts.cairo(fontSize: 16.sp, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
