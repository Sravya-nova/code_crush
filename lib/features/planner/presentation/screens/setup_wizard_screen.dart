import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/planner_provider.dart';

class SetupWizardScreen extends ConsumerStatefulWidget {
  const SetupWizardScreen({super.key});

  @override
  ConsumerState<SetupWizardScreen> createState() => _SetupWizardScreenState();
}

class _SetupWizardScreenState extends ConsumerState<SetupWizardScreen> {
  String _selectedLanguage = 'Python';
  double _weeks = 4;
  double _hoursPerDay = 2;

  final List<String> _languages = ['Python', 'Dart', 'JavaScript', 'Kotlin'];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppScaffold(
      appBarTitle: const Text('Create Your Plan'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSizes.p24),
          Text('Which language do you want to master?', style: textTheme.titleLarge)
              .animate().fadeIn().slideX(begin: -0.1),
          const SizedBox(height: AppSizes.p16),
          
          // Language Picker
          SizedBox(
            height: 110,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _languages.length,
              separatorBuilder: (context, index) => const SizedBox(width: AppSizes.p12),
              itemBuilder: (context, index) {
                final lang = _languages[index];
                final isSelected = _selectedLanguage == lang;
                return GestureDetector(
                  onTap: () => setState(() => _selectedLanguage = lang),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 110,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(AppSizes.r12),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        else
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                      ],
                      border: Border.all(
                        color: isSelected ? AppColors.primary : AppColors.divider,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.code,
                          color: isSelected ? Colors.white : AppColors.textPrimary,
                        ).animate(target: isSelected ? 1 : 0).scale(begin: const Offset(1, 1), end: const Offset(1.2, 1.2)),
                        const SizedBox(height: AppSizes.p8),
                        Text(
                          lang,
                          style: TextStyle(
                            color: isSelected ? Colors.white : AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(delay: (index * 100).ms).scale(begin: const Offset(0.8, 0.8));
              },
            ),
          ),
          
          const SizedBox(height: AppSizes.p32),
          
          // Weeks Slider
          Text('How many weeks?', style: textTheme.titleLarge)
              .animate().fadeIn(delay: 400.ms).slideX(begin: -0.1),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _weeks,
                  activeColor: AppColors.primary,
                  min: 1,
                  max: 12,
                  divisions: 11,
                  label: '${_weeks.round()} weeks',
                  onChanged: (val) => setState(() => _weeks = val),
                ),
              ),
              Text('${_weeks.round()} weeks', style: textTheme.bodyLarge),
            ],
          ).animate().fadeIn(delay: 500.ms),

          const SizedBox(height: AppSizes.p24),

          // Hours Slider
          Text('Daily commitment (hours)?', style: textTheme.titleLarge)
              .animate().fadeIn(delay: 600.ms).slideX(begin: -0.1),
          Row(
            children: [
              Expanded(
                child: Slider(
                  value: _hoursPerDay,
                  activeColor: AppColors.secondary,
                  min: 1,
                  max: 8,
                  divisions: 7,
                  label: '${_hoursPerDay.round()} hours',
                  onChanged: (val) => setState(() => _hoursPerDay = val),
                ),
              ),
              Text('${_hoursPerDay.round()} hours', style: textTheme.bodyLarge),
            ],
          ).animate().fadeIn(delay: 700.ms),

          const Spacer(),
          
          CustomButton(
            text: 'Generate My Crush Plan',
            onPressed: () {
              ref.read(plannerProvider.notifier).createPlan(
                language: _selectedLanguage,
                weeks: _weeks.round(),
                hoursPerDay: _hoursPerDay.round(),
              );
              context.push('/planner');
            },
          ).animate().fadeIn(delay: 900.ms).shimmer(delay: 1.5.seconds, duration: 1.seconds),
          const SizedBox(height: AppSizes.p24),
        ],
      ),
    );
  }
}
