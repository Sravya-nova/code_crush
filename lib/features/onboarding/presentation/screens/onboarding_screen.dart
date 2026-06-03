import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_colors.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          // "3D" Icon Animation
          Container(
            padding: const EdgeInsets.all(AppSizes.p24),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.1),
            ),
            child: const Icon(
              Icons.code_rounded,
              size: 100,
              color: AppColors.primary,
            ),
          )
              .animate(onPlay: (controller) => controller.repeat())
              .shimmer(duration: 2.seconds, color: Colors.white30)
              .rotate(begin: -0.05, end: 0.05, duration: 2.seconds, curve: Curves.easeInOut)
              .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 2.seconds, curve: Curves.easeInOut),
          
          const SizedBox(height: AppSizes.p32),
          
          Text(
            AppStrings.onboardingTitle,
            style: Theme.of(context).textTheme.headlineLarge,
            textAlign: TextAlign.center,
          ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.2, end: 0),
          
          const SizedBox(height: AppSizes.p16),
          
          Text(
            AppStrings.onboardingSubtitle,
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 400.ms, duration: 800.ms).slideY(begin: 0.2, end: 0),
          
          const Spacer(),
          
          CustomButton(
            text: AppStrings.getStarted,
            onPressed: () {
              context.push('/setup-wizard');
            },
          ).animate().scale(delay: 800.ms, curve: Curves.elasticOut, duration: 1.seconds),

          const SizedBox(height: AppSizes.p48),
        ],
      ),
    );
  }
}
