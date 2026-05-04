import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/edit.dart';

class TransactionDetailsScreen extends StatelessWidget {
  final String type;
  final String name;
  final double amount;
  final String date;
  final String category;

  const TransactionDetailsScreen({
    super.key,
    required this.type,
    required this.name,
    required this.amount,
    required this.date,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    final primaryColor = const Color(0xFF31D0AA);

    return Scaffold(
      appBar: AppBar(title: const Text('تفاصيل العملية')),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          elevation: 4,
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow('النوع:', type),
                _buildRow('التصنيف:', category),

                _buildRow('المبلغ:', "$amount دولار"),
                _buildRow('التاريخ:', date),
                _buildRow('التفاصيل:', name),
                const Spacer(),

                // الأزرار
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => editTransactionScreen(
                                  amount: 20,
                                  name: "فلافل ب10 ومسبحةب7 وعصيرب3",
                                ),
                          ),
                        );
                        // TODO: تعديل العملية;
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('تعديل'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () { ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تم حذف العملية بنجاح'),backgroundColor: Colors.redAccent,),);
             
                        Navigator.pop(context);
                        // TODO: حذف العملية
                      },
                      icon: const Icon(Icons.delete),
                      label: const Text('حذف'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.cairo(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.cairo(
                fontSize: 16.sp,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
