import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../main.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentStep = 0;
  String selectedLanguage = 'English';
  String selectedLanguageCode = 'en';
  String selectedRegion = 'Malaysia';
  String selectedCurrency = 'RM';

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

  Future<void> saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('language', selectedLanguage);
    await prefs.setString('language_code', selectedLanguageCode);
    await prefs.setString('region', selectedRegion);
    await prefs.setString('currency', selectedCurrency);
    await prefs.setBool('onboarding_completed', true);
    
    if (mounted) {
      // Update locale immediately before navigating
      final newLocale = Locale(selectedLanguageCode);
      MyApp.setLocale(context, newLocale);
      
      // Small delay to ensure locale is set
      await Future.delayed(const Duration(milliseconds: 100));
      
      Navigator.pushReplacementNamed(context, '/main');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      body: SafeArea(
        child: Column(
          children: [
            // Progress Indicator
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: currentStep >= 0 
                            ? const Color(0xFF1A1A1A)
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: currentStep >= 1 
                            ? const Color(0xFF1A1A1A)
                            : Colors.grey[300],
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: currentStep == 0 
                  ? _buildLanguageSelection()
                  : _buildRegionSelection(),
            ),

            // Bottom Buttons
            Padding(
              padding: const EdgeInsets.all(24),
              child: Row(
                children: [
                  if (currentStep > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            currentStep--;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: const BorderSide(color: Color(0xFF1A1A1A)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Back",
                          style: GoogleFonts.montserrat(
                            color: const Color(0xFF1A1A1A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  if (currentStep > 0) const SizedBox(width: 12),
                  Expanded(
                    flex: currentStep == 0 ? 1 : 2,
                    child: ElevatedButton(
                      onPressed: () {
                        if (currentStep == 0) {
                          setState(() {
                            currentStep++;
                          });
                        } else {
                          saveSettings();
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1A1A),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        currentStep == 0 ? "Next" : "Get Started",
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSelection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Choose Your Language",
            style: GoogleFonts.montserrat(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Select your preferred language for the app",
            style: GoogleFonts.montserrat(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 32),
          ...languages.map((language) {
            bool isSelected = selectedLanguage == language['name'];
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedLanguage = language['name']!;
                  selectedLanguageCode = language['code']!;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(20),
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
                      style: const TextStyle(fontSize: 32),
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
        ],
      ),
    );
  }

  Widget _buildRegionSelection() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Select Your Region",
            style: GoogleFonts.montserrat(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Choose your country for currency format",
            style: GoogleFonts.montserrat(
              fontSize: 14,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 32),
          ...regions.map((region) {
            bool isSelected = selectedRegion == region['name'];
            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedRegion = region['name']!;
                  selectedCurrency = region['symbol']!;
                });
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(20),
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
                      style: const TextStyle(fontSize: 32),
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
    );
  }
}