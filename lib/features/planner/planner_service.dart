import 'data/models/topic_model.dart';
import 'data/models/planner_model.dart';
import 'package:uuid/uuid.dart';

/// [PlannerService] is the core logic engine of Code Crush.
/// It handles the algorithm that distributes topics over a given timeframe.
class PlannerService {
  
  /// Generates a personalized learning plan.
  /// 1. Sorts topics by difficulty.
  /// 2. Distributes them across the available weeks.
  PlannerModel generatePlan({
    required String language,
    required List<TopicModel> availableTopics,
    required int weeks,
    required int hoursPerDay,
  }) {
    // 1. Sort topics by difficulty to ensure foundation is built first
    final sortedTopics = List<TopicModel>.from(availableTopics)
      ..sort((a, b) => a.difficulty.index.compareTo(b.difficulty.index));

    final List<TopicModel> scheduledTopics = [];
    
    // 2. Simple distribution logic:
    // Calculate how many topics per week on average
    int topicsPerWeek = (sortedTopics.length / weeks).ceil();
    
    for (int i = 0; i < sortedTopics.length; i++) {
      int weekAssignment = (i / topicsPerWeek).floor() + 1;
      // Ensure we don't exceed the requested weeks
      if (weekAssignment > weeks) weekAssignment = weeks;
      
      scheduledTopics.add(
        sortedTopics[i].copyWith(assignedWeek: weekAssignment),
      );
    }

    return PlannerModel(
      id: const Uuid().v4(),
      languageName: language,
      totalWeeks: weeks,
      hoursPerDay: hoursPerDay,
      topics: scheduledTopics,
      startDate: DateTime.now(),
    );
  }
}
