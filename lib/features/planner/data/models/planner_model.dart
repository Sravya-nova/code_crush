import 'topic_model.dart';

class PlannerModel {
  final String id;
  final String languageName;
  final int totalWeeks;
  final int hoursPerDay;
  final List<TopicModel> topics;
  final DateTime startDate;
  final int currentStreak;
  final int totalXP;

  PlannerModel({
    required this.id,
    required this.languageName,
    required this.totalWeeks,
    required this.hoursPerDay,
    required this.topics,
    required this.startDate,
    this.currentStreak = 0,
    this.totalXP = 0,
  });

  double get progress {
    if (topics.isEmpty) return 0.0;
    final completed = topics.where((t) => t.isCompleted).length;
    return completed / topics.length;
  }
}
