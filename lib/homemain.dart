import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/categories.dart';
import 'package:untitled3/const.dart';
import 'package:untitled3/home.dart';
import 'package:untitled3/report.dart';
import 'package:untitled3/setting.dart';



class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    const CategoriesScreen(),
    const ReportsScreen(),
    const SettingsScreen(),
  ];

 

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(valueListenable: d,
      builder: (context, value, child) => ValueListenableBuilder<bool>(valueListenable: l,
        builder: (context, value, child)=> Scaffold(
         
          body: _screens[_selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            selectedItemColor: Color(0xFF31D0AA),
            unselectedItemColor: Colors.grey,
            selectedLabelStyle: GoogleFonts.cairo(),
            unselectedLabelStyle: GoogleFonts.cairo(),
            onTap: (index) => setState(() => _selectedIndex = index),
            items: [
              BottomNavigationBarItem(  backgroundColor: d.value==true? Colors.black:Colors.white,
                icon: const Icon(Icons.home),
                label: 'الرئيسية',
              ),
               BottomNavigationBarItem(backgroundColor: d.value==true? Colors.black:Colors.white,
                icon: Icon(Icons.category),
                label: 'التصنيفات',
              ),
               BottomNavigationBarItem(backgroundColor: d.value==true? Colors.black:Colors.white,
                icon: Icon(Icons.bar_chart),
                label: 'التقارير',
              ),
              BottomNavigationBarItem(backgroundColor: d.value==true? Colors.black:Colors.white,
                icon:  Icon(Icons.settings),
                label: l.value==true?'setting':  'الإعدادات',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
