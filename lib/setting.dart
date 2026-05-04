import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled3/about.dart';
import 'package:untitled3/backup.dart';
import 'package:untitled3/const.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDarkMode = false;
  bool isArabic = true;

  String selectedCurrency = 'دولار';
  String selectedLanguage = 'عربي';
  String selectedLanguage1 = 'English';

  final List<String> currencies = ['الليرة السورية', 'دولار'];
  final List<String> currenciesEn = ['SYP', 'USD'];
  final List<String> languages = ['عربي', 'إنجليزي'];
  final List<String> languagesEn = ['Arabic', 'English'];

  @override
  Widget build(BuildContext context) {
    final backgroundColor =
        isDarkMode ? const Color(0xFF121212) : null;
    final cardColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: cardColor,
        elevation: 0,
        title: Text(
          isArabic ? 'الإعدادات' : 'Settings',
          style: GoogleFonts.cairo(color: textColor),
        ),
        iconTheme: IconThemeData(color: textColor),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            _buildSettingCard(
              icon: Icons.currency_exchange,
              label: isArabic ? 'العملة' : 'Currency',
              child: _buildDropdown(
                value: selectedCurrency,
                items: isArabic ? currencies : currenciesEn,
                onChanged: (val) {
                  setState(() {
                    selectedCurrency = val!;
                  });
                },
              ),
              color: cardColor,
              textColor: textColor,
            ),
            isArabic
                ? _buildSettingCard(
                  icon: Icons.language,
                  label: isArabic ? 'اللغة' : 'Language',
                  child: _buildDropdown(
                    value: selectedLanguage,
                    items: isArabic ? languages : languagesEn,
                    onChanged: (val) {
                      setState(() {
                        selectedLanguage = val!;
                        selectedLanguage = 'عربي';
                        isArabic = val == 'عربي' || val == 'Arabic';
                        l.value = true;
                        // إعادة تعيين العملة بشكل متوافق مع اللغة
                        selectedCurrency = isArabic ? 'دولار' : 'USD';
                      });
                    },
                  ),
                  color: cardColor,
                  textColor: textColor,
                )
                : _buildSettingCard(
                  icon: Icons.language,
                  label: isArabic ? 'اللغة' : 'Language',
                  child: _buildDropdown(
                    value: selectedLanguage1,
                    items: isArabic ? languages : languagesEn,
                    onChanged: (val) {
                      setState(() {
                        selectedLanguage1 = val!;
                        selectedLanguage1 = 'English';
                        isArabic = val == 'عربي' || val == 'Arabic';
                        l.value = false;
                        // إعادة تعيين العملة بشكل متوافق مع اللغة
                        selectedCurrency = isArabic ? 'دولار' : 'USD';
                      });
                    },
                  ),
                  color: cardColor,
                  textColor: textColor,
                ),
            _buildSettingCard(
              icon: Icons.nightlight_round,
              label: isArabic ? 'الوضع الليلي' : 'Dark Mode',
              child: Switch(
                value: isDarkMode,
                onChanged: (val) {
                  setState(() {
                    d.value = !d.value;
                    isDarkMode = val;
                  });
                },
              ),
              color: cardColor,
              textColor: textColor,
            ),
            _buildNavigationButton(
              icon: Icons.info_outline,
              label: isArabic ? 'من نحن' : 'About Us',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutScreen()),
                );
              },
              color: cardColor,
              textColor: textColor,
            ),
            _buildNavigationButton(
              icon: Icons.backup,
              label: isArabic ? 'النسخ الاحتياطي' : 'Backup',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BackupScreen()),
                );
              },
              color: cardColor,
              textColor: textColor,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard({
    required IconData icon,
    required String label,
    required Widget child,
    required Color color,
    required Color textColor,
  }) {
    return Card(
      color: color,
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            Icon(icon, size: 24.sp, color: textColor),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.cairo(fontSize: 16.sp, color: textColor),
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButton<String>(
      value: value,
      dropdownColor: isDarkMode ? const Color(0xFF2A2A2A) : Colors.white,
      style: GoogleFonts.cairo(color: isDarkMode ? Colors.white : Colors.black),
      underline: const SizedBox(),
      onChanged: onChanged,
      items:
          items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
    );
  }

  Widget _buildNavigationButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required Color color,
    required Color textColor,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: color,
        elevation: 2,
        margin: EdgeInsets.symmetric(vertical: 6.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            children: [
              Icon(icon, color: textColor),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.cairo(fontSize: 16.sp, color: textColor),
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16.sp, color: textColor),
            ],
          ),
        ),
      ),
    );
  }
}
