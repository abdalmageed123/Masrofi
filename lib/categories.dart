import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Map<String, String>> categories = [
    {"icon": "🍔", "name": "طعام"},
    {"icon": "🚗", "name": "مواصلات"},
    {"icon": "🛍️", "name": "تسوق"},
  ];

  final TextEditingController _controller = TextEditingController();

  void _addCategory() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('إضافة تصنيف'),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(hintText: 'اسم التصنيف'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (_controller.text.isNotEmpty) {
                setState(() { ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تمت الاضافة'),backgroundColor: Colors.redAccent,),);
             
                  categories.add({"icon": "📁", "name": _controller.text});
                  _controller.clear();
                });
              }
              Navigator.pop(context);
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  void _editCategory(int index) {
    _controller.text = categories[index]['name']!;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تعديل التصنيف'),
        content: TextField(
          controller: _controller,
          decoration: const InputDecoration(hintText: 'اسم جديد'),
        ),
        actions: [
          TextButton(
            onPressed: () { ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تم التعديل'),backgroundColor: Colors.redAccent,),);
             
              setState(() {
                categories[index]['name'] = _controller.text;
                _controller.clear();
              });
              Navigator.pop(context);
            },
            child: const Text('تحديث'),
          ),
        ],
      ),
    );
  }

  void _deleteCategory(int index) {
    setState(() { ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text('تم الحذف'),backgroundColor: Colors.redAccent,),);
             
      categories.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة التصنيفات'),
      ),
      floatingActionButton: FloatingActionButton(backgroundColor: Color(0xFF31D0AA),
        onPressed: _addCategory,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: ListView.builder(
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final cat = categories[index];
            return Card(
              child: ListTile(
                leading: Text(cat['icon']!, style: TextStyle(fontSize: 24.sp)),
                title: Text(cat['name']!, style: GoogleFonts.cairo(fontSize: 18.sp)),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () => _editCategory(index),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteCategory(index),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
