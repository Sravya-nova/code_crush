import 'package:go_router/go_router.dart';
import '../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../features/planner/presentation/screens/setup_wizard_screen.dart';
import '../features/planner/presentation/screens/planner_view_screen.dart';
import '../features/planner/presentation/screens/topic_detail_screen.dart';
import '../features/planner/data/models/topic_model.dart';

/// [AppRouter] handles the navigation flow of the application.
class AppRouter {
  static const String onboarding = '/';
  static const String setupWizard = '/setup-wizard';
  static const String planner = '/planner';
  static const String topicDetail = '/topic-detail';
  
  static final router = GoRouter(
    initialLocation: onboarding,
    routes: [
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: setupWizard,
        builder: (context, state) => const SetupWizardScreen(),
      ),
      GoRoute(
        path: planner,
        builder: (context, state) => const PlannerViewScreen(),
      ),
      GoRoute(
        path: topicDetail,
        builder: (context, state) {
          final topic = state.extra as TopicModel;
          return TopicDetailScreen(topic: topic);
        },
      ),
    ],
  );

  AppRouter._();
}
