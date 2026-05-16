import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'auth/login_screen.dart';
import 'theme/app_theme.dart';

// Global controllers for theme and language
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);
final ValueNotifier<Locale> localeNotifier = ValueNotifier(const Locale('km', 'KH'));

// Global state for Cart and Wishlist
final ValueNotifier<List<Map<String, dynamic>>> cartNotifier = ValueNotifier([]);
final ValueNotifier<List<Map<String, dynamic>>> wishlistNotifier = ValueNotifier([]);

// Using the design system gradient
const LinearGradient primaryGradient = AppTheme.primaryGradient;

void main() {
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return ValueListenableBuilder<Locale>(
          valueListenable: localeNotifier,
          builder: (context, currentLocale, __) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              themeMode: currentMode,
              locale: currentLocale,
              localizationsDelegates: const [
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale('en', 'US'),
                Locale('km', 'KH'),
              ],
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              home: const VehicleOnboardingScreen(),
            );
          },
        );
      },
    );
  }
}

class VehicleOnboardingScreen extends StatefulWidget {
  const VehicleOnboardingScreen({super.key});

  @override
  State<VehicleOnboardingScreen> createState() => _VehicleOnboardingScreenState();
}

class _VehicleOnboardingScreenState extends State<VehicleOnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Car, Bike, and Moto focused onboarding content (Translated to Khmer)
  final List<Map<String, dynamic>> _rentalCarouselData = [
    {
      'title': 'រថយន្តទំនើប និង SUVs',
      'subtitle': 'ត្រូវការភាពងាយស្រួល ឬកន្លែងធំទូលាយសម្រាប់ដំណើរកម្សាន្ត? ជួលរថយន្តលំដាប់ខ្ពស់ជាមួយនឹងការធានារ៉ាប់រងពេញលេញ។',
      'icon': Icons.directions_car_filled_outlined,
      'category': 'ជួលរថយន្ត',
    },
    {
      'title': 'កង់ក្នុងក្រុងដែលមិនប៉ះពាល់ដល់បរិស្ថាន',
      'subtitle': 'កាត់បន្ថយការស្ទះចរាចរណ៍ និងរក្សាសុខភាព។ ដោះសោរកង់គុណភាពខ្ពស់ដែលចតនៅទូទាំងទីក្រុងភ្លាមៗ។',
      'icon': Icons.directions_bike_outlined,
      'category': 'ជួលកង់',
    },
    {
      'title': 'ម៉ូតូ និងស្កូតឺរហ័សរហួន',
      'subtitle': 'ល្អឥតខ្ចោះសម្រាប់ការធ្វើដំណើររហ័ស។ ធ្វើដំណើរតាមដងផ្លូវក្នុងក្រុងដោយប្រើម៉ូតូអគ្គិសនី ឬម៉ូតូសន្សំសំចៃសាំង។',
      'icon': Icons.moped_outlined,
      'category': 'ជួលម៉ូតូ',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // --- TOP BAR ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildHeaderIcon(Icons.help_outline),
                  TextButton(
                    onPressed: () {
                      _pageController.animateToPage(
                        _rentalCarouselData.length - 1,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: Text(
                      'រំលង',
                      style: TextStyle(
                        color: theme.hintColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),

              // --- HEADER TEXT ---
              const Text(
                'សូមស្វាគមន៍មកកាន់,',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF8E8E93),
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'ស្វែងរកយានជំនិះដ៏ល្អបំផុត',
                style: theme.textTheme.displayLarge,
              ),
              const SizedBox(height: 40),

              // --- SWIPEABLE CAROUSEL CARDS ---
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (int page) {
                    setState(() {
                      _currentPage = page;
                    });
                  },
                  itemCount: _rentalCarouselData.length,
                  itemBuilder: (context, index) {
                    final item = _rentalCarouselData[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 24.0),
                      child: Container(
                        padding: const EdgeInsets.all(32),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 16,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1C1C1E).withOpacity(0.05),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                item['category'],
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1C1C1E),
                                  letterSpacing: 1.0,
                                ),
                              ),
                            ),
                            const SizedBox(height: 32),
                            Container(
                              width: 110,
                              height: 110,
                              decoration: const BoxDecoration(
                                color: Color(0xFFF2F2F7),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                item['icon'],
                                color: const Color(0xFF1C1C1E),
                                size: 54,
                              ),
                            ),
                            const SizedBox(height: 40),
                            Text(
                              item['title'],
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF1C1C1E),
                                  letterSpacing: -0.5),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              item['subtitle'],
                              style: const TextStyle(
                                fontSize: 15,
                                color: Color(0xFF8E8E93),
                                height: 1.4,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // --- PAGE DOTS INDICATORS ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _rentalCarouselData.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    height: 8,
                    width: _currentPage == index ? 24 : 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? theme.primaryColor
                          : theme.dividerColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // --- ACTION BUTTON ---
              GestureDetector(
                onTap: () {
                  if (_currentPage < _rentalCarouselData.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  }
                },
                child: Container(
                  height: 60,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: primaryGradient,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6A11CB).withOpacity(0.3),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    _currentPage == _rentalCarouselData.length - 1
                        ? 'ចាប់ផ្តើម'
                        : 'យានជំនិះបន្ទាប់',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).dividerColor, width: 1.5),
      ),
      child: Icon(icon, color: Theme.of(context).primaryColor, size: 22),
    );
  }
}