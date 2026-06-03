import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/planner_model.dart';
import '../../planner_service.dart';
import '../../data/languages_data.dart';
import '../../data/models/topic_model.dart';

/// Provider for the PlannerService logic
final plannerServiceProvider = Provider<PlannerService>((ref) => PlannerService());

/// Notifier to manage the current active plan
class PlannerNotifier extends Notifier<PlannerModel?> {
  @override
  PlannerModel? build() => null;

  void createPlan({
    required String language,
    required int weeks,
    required int hoursPerDay,
  }) {
    final service = ref.read(plannerServiceProvider);
    final List<TopicModel> selectedLanguageTopics = allLanguagesData[language] ?? pythonTopics;

    state = service.generatePlan(
      language: language,
      availableTopics: selectedLanguageTopics,
      weeks: weeks,
      hoursPerDay: hoursPerDay,
    );
  }

  void toggleTopicCompletion(String topicId) {
    final currentPlan = state;
    if (currentPlan == null) return;

    final updatedTopics = currentPlan.topics.map((topic) {
      if (topic.id == topicId) {
        return topic.copyWith(isCompleted: !topic.isCompleted);
      }
      return topic;
    }).toList();

    state = PlannerModel(
      id: currentPlan.id,
      languageName: currentPlan.languageName,
      totalWeeks: currentPlan.totalWeeks,
      hoursPerDay: currentPlan.hoursPerDay,
      topics: updatedTopics,
      startDate: currentPlan.startDate,
      currentStreak: currentPlan.currentStreak,
      totalXP: currentPlan.totalXP,
    );
  }
}

final plannerProvider = NotifierProvider<PlannerNotifier, PlannerModel?>(PlannerNotifier.new);
