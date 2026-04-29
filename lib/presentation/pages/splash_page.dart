// lib/presentation/pages/splash_page.dart

// lib/presentation/pages/splash_page.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:magnetofusion/core/theme/app_theme.dart';
import 'package:magnetofusion/presentation/pages/dashboard_page.dart';
import 'package:magnetofusion/presentation/providers/sensor_provider.dart';

/// SplashPage performs sensor detection and onboarding with transparency.
class SplashPage extends ConsumerStatefulWidget {
  const SplashPage({super.key});

  @override
  ConsumerState<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends ConsumerState<SplashPage> {
  final pageController = PageController();
  final pageIndexNotifier = ValueNotifier<int>(0);

  @override
  void dispose() {
    pageController.dispose();
    pageIndexNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fusionModeAsync = ref.watch(fusionModeProvider);

    return Scaffold(
      backgroundColor: AppColors.bgDeep,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('MagnetoFusion', style: AppTypography.titleLarge),
              const SizedBox(height: AppSpacing.md),
              Expanded(
                child: PageView(
                  controller: pageController,
                  onPageChanged: (index) => pageIndexNotifier.value = index,
                  children: const [
                    _OnboardingSlide(
                      title: 'Fusion de capteurs IMU',
                      body: 'L’application détecte automatiquement l’accéléromètre, le gyroscope et le magnétomètre.',
                    ),
                    _OnboardingSlide(
                      title: 'Mode adapté au Samsung A07',
                      body: 'Sur A07, le mode ACCEL+GPS fournit l’inclinaison et le cap GPS en mouvement.',
                    ),
                    _OnboardingSlide(
                      title: 'Interface ergonomique',
                      body: 'Visualisation claire du mode actif, des valeurs en degrés et des états capteurs.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              ValueListenableBuilder<int>(
                valueListenable: pageIndexNotifier,
                builder: (context, pageIndex, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      3,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        width: pageIndex == index ? 18 : 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: pageIndex == index ? AppColors.accentCyan : AppColors.textMuted,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              Center(
                child: fusionModeAsync.when(
                  data: (mode) => ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentCyan,
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => DashboardPage(initialMode: mode),
                        ),
                      );
                    },
                    child: const Text('Démarrer', style: TextStyle(color: Colors.black)),
                  ),
                  loading: () => const CircularProgressIndicator(color: AppColors.accentCyan),
                  error: (error, _) => Column(
                    children: [
                      Text('Erreur de détection', style: AppTypography.headlineMedium),
                      const SizedBox(height: AppSpacing.sm),
                      Text(error.toString(), style: AppTypography.bodyRegular),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  final String title;
  final String body;

  const _OnboardingSlide({
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTypography.headlineMedium),
        const SizedBox(height: AppSpacing.md),
        Text(body, style: AppTypography.bodyRegular),
      ],
    );
  }
}
