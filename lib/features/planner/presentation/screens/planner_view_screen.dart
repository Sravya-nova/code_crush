import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/custom_card.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_colors.dart';
import '../providers/planner_provider.dart';

class PlannerViewScreen extends ConsumerWidget {
  const PlannerViewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(plannerProvider);

    if (plan == null) {
      return const AppScaffold(
        body: Center(child: Text('No active plan found.')),
      );
    }

    return AppScaffold(
      appBarTitle: Text('${plan.languageName} Plan'),
      body: Column(
        children: [
          const SizedBox(height: AppSizes.p16),
          // Progress Summary Card
          CustomCard(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Overall Progress', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('${(plan.progress * 100).toStringAsFixed(0)}%'),
                  ],
                ),
                const SizedBox(height: AppSizes.p8),
                LinearProgressIndicator(
                  value: plan.progress,
                  backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSizes.r8),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSizes.p16),
          Expanded(
            child: ListView.builder(
              itemCount: plan.totalWeeks,
              itemBuilder: (context, index) {
                final weekNum = index + 1;
                final weekTopics = plan.topics.where((t) => t.assignedWeek == weekNum).toList();

                if (weekTopics.isEmpty) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: AppSizes.p8),
                      child: Text('Week $weekNum', style: Theme.of(context).textTheme.titleMedium),
                    ),
                    ...weekTopics.map((topic) => Card(
                      margin: const EdgeInsets.only(bottom: AppSizes.p8),
                      child: ListTile(
                        onTap: () {
                          context.push('/topic-detail', extra: topic);
                        },
                        leading: Icon(
                          topic.isCompleted ? Icons.check_circle : Icons.circle_outlined,
                          color: topic.isCompleted ? AppColors.success : AppColors.primary,
                        ),
                        title: Text(topic.title),
                        subtitle: Text('Difficulty: ${topic.difficulty.name}'),
                        trailing: Checkbox(
                          value: topic.isCompleted,
                          onChanged: (_) {
                            ref.read(plannerProvider.notifier).toggleTopicCompletion(topic.id);
                          },
                        ),
                      ),
                    )),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
