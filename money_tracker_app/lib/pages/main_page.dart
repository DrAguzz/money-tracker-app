import 'package:flutter/material.dart';
import './home_page.dart';
import './statistic_page.dart';
import './transaction_page.dart';
import '../utils/app_localizations.dart';

class MainPage extends StatefulWidget {
  MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  
  final GlobalKey<HomePageState> homePageKey = GlobalKey<HomePageState>();
  final GlobalKey<StatisticsPageState> statisticsPageKey = GlobalKey<StatisticsPageState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homePageKey.currentState?.setOnTransactionChanged(() {
        statisticsPageKey.currentState?.loadTransactions();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final List<Widget> pages = [
      HomePage(key: homePageKey),
      const TransactionPage(),
      StatisticsPage(key: statisticsPageKey),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        toolbarHeight: 0,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      extendBody: true,
      floatingActionButton: _buildFloatingLogo(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavBar(localizations),
    );
  }

  Widget _buildFloatingLogo() {
    bool isSelected = _currentIndex == 0;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = 0;
        });
      },
      child: Container(
        width: 70,
        height: 70,
        margin: const EdgeInsets.only(top: 0),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: isSelected 
                ? [const Color.fromARGB(255, 255, 255, 255), const Color.fromARGB(255, 119, 119, 119)]
                : [Colors.white, const Color(0xFFF5F5F5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected 
                  ? Colors.black.withOpacity(0.35)
                  : Colors.black.withOpacity(0.08),
              blurRadius: isSelected ? 25 : 15,
              offset: const Offset(0, 8),
              spreadRadius: isSelected ? 2 : 0,
            ),
            BoxShadow(
              color: Colors.white.withOpacity(0.9),
              blurRadius: 5,
              offset: const Offset(0, -2),
            ),
          ],
          border: Border.all(
            color: isSelected 
                ? Colors.white.withOpacity(0.15)
                : const Color(0xFF1A1A1A).withOpacity(0.1),
            width: 3,
          ),
        ),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 200),
          scale: isSelected ? 1.0 : 0.95,
          child: ClipOval(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.account_balance_wallet_rounded,
                    color: isSelected ? Colors.white : const Color(0xFF1A1A1A),
                    size: 32,
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(AppLocalizations localizations) {
    return Container(
      height: 86,
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 30,
            offset: const Offset(0, 10),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 25,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: Stack(
          children: [
            // Gradient overlay untuk aesthetic
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.white,
                      const Color(0xFFF7F8FC).withOpacity(0.3),
                    ],
                  ),
                ),
              ),
            ),
            // Navigation Items
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Left: Add Button
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.add_circle_outline_rounded,
                    activeIcon: Icons.add_circle_rounded,
                    label: localizations.add,
                    index: 1,
                  ),
                ),
                
                // Center: Space untuk floating button
                const SizedBox(width: 90),
                
                // Right: Statistics Button
                Expanded(
                  child: _buildNavItem(
                    icon: Icons.insert_chart_outlined_rounded,
                    activeIcon: Icons.insert_chart_rounded,
                    label: localizations.stats,
                    index: 2,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    bool isSelected = _currentIndex == index;
    
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () async {
          if (index == 1) {
            // Navigate to Transaction Page
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const TransactionPage()),
            );
            
            if (result == true) {
              homePageKey.currentState?.loadTransactions();
              statisticsPageKey.currentState?.loadTransactions();
            }
          } else {
            setState(() {
              _currentIndex = index;
            });
            
            if (index == 2) {
              statisticsPageKey.currentState?.loadTransactions();
            }
          }
        },
        borderRadius: BorderRadius.circular(30),
        splashColor: Colors.black.withOpacity(0.05),
        highlightColor: Colors.black.withOpacity(0.03),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOutCubic,
                padding: EdgeInsets.all(isSelected ? 10 : 8),
                decoration: BoxDecoration(
                  gradient: isSelected 
                      ? LinearGradient(
                          colors: [
                            const Color(0xFF1A1A1A).withOpacity(0.12),
                            const Color(0xFF000000).withOpacity(0.08),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        )
                      : null,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: isSelected 
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Icon(
                  isSelected ? activeIcon : icon,
                  color: isSelected 
                      ? const Color(0xFF1A1A1A)
                      : Colors.grey[500],
                  size: isSelected ? 28 : 26,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOutCubic,
                style: TextStyle(
                  color: isSelected 
                      ? const Color(0xFF1A1A1A)
                      : Colors.grey[600],
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: isSelected ? 12 : 11,
                  letterSpacing: 0.5,
                  height: 1.2,
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Roboto',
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