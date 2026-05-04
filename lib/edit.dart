import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:untitled3/datelies.dart';

class editTransactionScreen extends StatefulWidget {
  final String name;
  final double amount;
  const editTransactionScreen({
    super.key,
    required this.name,
    required this.amount,
  });

  @override
  State<editTransactionScreen> createState() => _editTransactionScreenState();
}

class _editTransactionScreenState extends State<editTransactionScreen> {
  String type = 'مصروف';
  final nameController = TextEditingController();
  final amountController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  String category = 'طعام';

  final List<String> types = ['مصروف', 'دخل'];
  final List<String> categories = ['طعام', 'مواصلات', 'تسوق', 'رواتب', 'أخرى'];

  @override
  Widget build(BuildContext context) {
    nameController.text = widget.name;
    amountController.text = widget.amount.toString();
    final primaryColor = const Color(0xFF31D0AA);

    return Scaffold(
      appBar: AppBar(title: const Text('تعديل عملية')),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // نوع العملية
              DropdownButtonFormField<String>(
                value: type,
                decoration: const InputDecoration(labelText: 'نوع العملية'),
                items:
                    types
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                onChanged: (val) {
                  setState(() => type = val!);
                },
              ),
              SizedBox(height: 16.h),

              // اسم العملية
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'تفاصيل العملية'),
              ),
              SizedBox(height: 16.h),

              // المبلغ
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'المبلغ'),
              ),
              SizedBox(height: 16.h),

              // اختيار التاريخ
              InkWell(
                onTap: () async {
                  final pickedDate = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                  );
                  if (pickedDate != null) {
                    setState(() => selectedDate = pickedDate);
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    vertical: 14.h,
                    horizontal: 12.w,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Text(
                    '📅 ${DateFormat.yMMMMd('ar_SA').format(selectedDate)}',
                    style: GoogleFonts.cairo(fontSize: 16.sp),
                  ),
                ),
              ),
              SizedBox(height: 16.h),

              // التصنيف
              DropdownButtonFormField<String>(
                value: category,
                decoration: const InputDecoration(labelText: 'التصنيف'),
                items:
                    categories
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                onChanged: (val) {
                  setState(() => category = val!);
                },
              ),
              SizedBox(height: 32.h),

              // زر الحفظ
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                  ),
                  onPressed: () { ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تم تعديل العملية بنجاح'),backgroundColor: Colors.redAccent,),);
             
                 Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => TransactionDetailsScreen(
                                  type: 'مصروف',
                                  category: "طعام",
                                  amount: 22,
                                  name: "خبز ب2 وفلافل ب10 ومسبحةب7 وعصيرب3",
                                  date: "8 2025 يونيو",
                                ),
                          ),
                        );  },
                  child: Text(
                    'تعديل العملية',
                    style: GoogleFonts.cairo(
                      fontSize: 18.sp,
                      color: Colors.white,
                    ),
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
