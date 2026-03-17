import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../main.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String currentLanguage = 'English';
  String currentLanguageCode = 'en';
  String currentRegion = 'Malaysia';
  String currentCurrency = 'RM';

  final List<Map<String, String>> languages = [
    {'name': 'English', 'code': 'en', 'flag': '🇬🇧'},
    {'name': 'Bahasa Melayu', 'code': 'ms', 'flag': '🇲🇾'},
    {'name': 'Bahasa Indonesia', 'code': 'id', 'flag': '🇮🇩'},
  ];

  final List<Map<String, String>> regions = [
    {'name': 'Malaysia', 'currency': 'RM', 'symbol': 'RM', 'flag': '🇲🇾'},
    {'name': 'Indonesia', 'currency': 'IDR', 'symbol': 'Rp', 'flag': '🇮🇩'},
    {'name': 'Singapore', 'currency': 'SGD', 'symbol': 'S\$', 'flag': '🇸🇬'},
    {'name': 'Thailand', 'currency': 'THB', 'symbol': '฿', 'flag': '🇹🇭'},
    {'name': 'United States', 'currency': 'USD', 'symbol': '\$', 'flag': '🇺🇸'},
    {'name': 'United Kingdom', 'currency': 'GBP', 'symbol': '£', 'flag': '🇬🇧'},
    {'name': 'European Union', 'currency': 'EUR', 'symbol': '€', 'flag': '🇪🇺'},
    {'name': 'Japan', 'currency': 'JPY', 'symbol': '¥', 'flag': '🇯🇵'},
    {'name': 'China', 'currency': 'CNY', 'symbol': '¥', 'flag': '🇨🇳'},
    {'name': 'Australia', 'currency': 'AUD', 'symbol': 'A\$', 'flag': '🇦🇺'},
  ];

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      currentLanguage = prefs.getString('language') ?? 'English';
      currentLanguageCode = prefs.getString('language_code') ?? 'en';
      currentRegion = prefs.getString('region') ?? 'Malaysia';
      currentCurrency = prefs.getString('currency') ?? 'RM';
    });
  }

  Future<void> changeLanguage(String name, String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', name);
    await prefs.setString('language_code', code);
    
    setState(() {
      currentLanguage = name;
      currentLanguageCode = code;
    });

    // Update app locale
    MyApp.setLocale(context, Locale(code));
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Language changed to $name',
            style: GoogleFonts.montserrat(),
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      
      // Navigate back and force rebuild
      await Future.delayed(const Duration(milliseconds: 500));
      Navigator.pop(context);
      Navigator.pushReplacementNamed(context, '/main');
    }
  }

  Future<void> changeRegion(String region, String currency) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('region', region);
    await prefs.setString('currency', currency);
    
    setState(() {
      currentRegion = region;
      currentCurrency = currency;
    });

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Currency changed to $currency',
            style: GoogleFonts.montserrat(),
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
      
      // Navigate back and force rebuild
      await Future.delayed(const Duration(milliseconds: 500));
      Navigator.pop(context);
      Navigator.pushReplacementNamed(context, '/main');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A1A1A)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Settings',
          style: GoogleFonts.montserrat(
            color: const Color(0xFF1A1A1A),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Language Section
            Text(
              'Language',
              style: GoogleFonts.montserrat(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 16),
            ...languages.map((language) {
              bool isSelected = currentLanguageCode == language['code'];
              return GestureDetector(
                onTap: () => changeLanguage(language['name']!, language['code']!),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected 
                          ? const Color(0xFF1A1A1A)
                          : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isSelected
                            ? Colors.black.withOpacity(0.1)
                            : Colors.black.withOpacity(0.05),
                        blurRadius: isSelected ? 15 : 10,
                        offset: Offset(0, isSelected ? 4 : 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        language['flag']!,
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          language['name']!,
                          style: GoogleFonts.montserrat(
                            fontSize: 16,
                            fontWeight: isSelected 
                                ? FontWeight.bold 
                                : FontWeight.w500,
                            color: const Color(0xFF1A1A1A),
                          ),
                        ),
                      ),
                      if (isSelected)
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFF1A1A1A),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),

            const SizedBox(height: 32),

            // Currency Section
            Text(
              'Currency',
              style: GoogleFonts.montserrat(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 16),
            ...regions.map((region) {
              bool isSelected = currentCurrency == region['symbol'];
              return GestureDetector(
                onTap: () => changeRegion(region['name']!, region['symbol']!),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isSelected 
                          ? const Color(0xFF1A1A1A)
                          : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: isSelected
                            ? Colors.black.withOpacity(0.1)
                            : Colors.black.withOpacity(0.05),
                        blurRadius: isSelected ? 15 : 10,
                        offset: Offset(0, isSelected ? 4 : 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Text(
                        region['flag']!,
                        style: const TextStyle(fontSize: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              region['name']!,
                              style: GoogleFonts.montserrat(
                                fontSize: 16,
                                fontWeight: isSelected 
                                    ? FontWeight.bold 
                                    : FontWeight.w500,
                                color: const Color(0xFF1A1A1A),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${region['currency']} (${region['symbol']})",
                              style: GoogleFonts.montserrat(
                                fontSize: 13,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (isSelected)
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFF1A1A1A),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}