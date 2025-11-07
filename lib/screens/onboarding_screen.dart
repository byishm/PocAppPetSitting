import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../theme/colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/image_carousel.dart';
import 'login_bottom_sheet.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: _buildCard(context),
    );
  }

  Widget _buildCard(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    
    return Container(
      width: screenSize.width,
      height: screenSize.height,
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        child: Column(
          children: [
            // Top section with image carousel
            Expanded(
              flex: 3,
              child: Container(
                width: double.infinity,
                color: AppColors.onboardingCardTop,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Image carousel
                    ImageCarousel(
                      imagePaths: const [
                        'assets/images/login_page_background.jpg',
                        'assets/images/cat_and_dog_background.jpg',
                        'assets/images/cat_background.jpg',
                      ],
                      slideDuration: const Duration(seconds: 3),
                      fit: BoxFit.cover,
                    ),
                    // Curved bottom edge
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: CustomPaint(
                        size: Size(
                          MediaQuery.of(context).size.width,
                          40,
                        ),
                        painter: _CurvedEdgePainter(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom section with text and button
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.onboardingCardBottom,
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 30, 24, 0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context)!.findSitterForPet,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: AppColors.onboardingText,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppLocalizations.of(context)!.onboardingDescription,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.onboardingText,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 32),
                      CustomButton(
                        text: AppLocalizations.of(context)!.getStarted,
                        onPressed: () {
                          _showLoginBottomSheet(context);
                        },
                        backgroundColor: AppColors.onboardingButton,
                        width: double.infinity,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLoginBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const LoginBottomSheet(),
    );
  }
}

class _CurvedEdgePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.onboardingCardBottom
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, size.height)
      ..quadraticBezierTo(
        size.width / 2,
        0,
        size.width,
        size.height,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

