import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import '../theme/spar_theme.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  final List<_OnboardPage> _pages = [
    _OnboardPage(
      lottieUrl: 'https://assets9.lottiefiles.com/packages/lf20_DMgKk1.json',
      title: 'LIVRAISON EXPRESS',
      subtitle: 'Nous livrons dans les meilleurs délais et conditions',
    ),
    _OnboardPage(
      lottieUrl: 'https://assets4.lottiefiles.com/packages/lf20_kuhijlvx.json',
      title: 'ÉCONOMIQUE',
      subtitle: 'Économisez plus d\'argent avec notre application',
    ),
    _OnboardPage(
      lottieUrl: 'https://assets3.lottiefiles.com/packages/lf20_rovf9gzu.json',
      title: 'FIDÉLITÉ',
      subtitle: 'Coupons de réduction quotidiens',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SparTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (i) => setState(() => _currentPage = i),
                itemCount: _pages.length,
                itemBuilder: (_, i) => _OnboardPageWidget(page: _pages[i]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () => Get.off(() => const LoginScreen()),
                    child: Text('Passer',
                        style: GoogleFonts.manrope(
                            color: SparTheme.green,
                            fontWeight: FontWeight.w600)),
                  ),
                  SmoothPageIndicator(
                    controller: _controller,
                    count: _pages.length,
                    effect: ExpandingDotsEffect(
                      activeDotColor: SparTheme.green,
                      dotColor: SparTheme.border,
                      dotHeight: 8,
                      dotWidth: 8,
                      expansionFactor: 2.5,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      if (_currentPage < _pages.length - 1) {
                        _controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                        Get.off(() => const LoginScreen());
                      }
                    },
                    child: Text(
                      _currentPage == _pages.length - 1 ? 'GO ▶' : '▶',
                      style: GoogleFonts.manrope(
                          color: SparTheme.green,
                          fontWeight: FontWeight.w700),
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
}

class _OnboardPage {
  final String lottieUrl;
  final String title;
  final String subtitle;
  const _OnboardPage({
    required this.lottieUrl,
    required this.title,
    required this.subtitle,
  });
}

class _OnboardPageWidget extends StatelessWidget {
  final _OnboardPage page;
  const _OnboardPageWidget({required this.page});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.network(
            page.lottieUrl,
            height: 260,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => Container(
              height: 260,
              decoration: BoxDecoration(
                color: SparTheme.green.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.local_shipping_outlined,
                size: 120,
                color: SparTheme.green,
              ),
            ),
          ),
          const SizedBox(height: 40),
          Text(
            page.title,
            style: GoogleFonts.manrope(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: SparTheme.red,
                letterSpacing: 0.5),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            page.subtitle,
            style: GoogleFonts.manrope(
                fontSize: 16,
                color: SparTheme.textGrey,
                height: 1.6),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}