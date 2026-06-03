enum Difficulty {
  beginner,
  intermediate,
  advanced,
}

class ResourceLink {
  final String title;
  final String url;

  const ResourceLink({required this.title, required this.url});
}

/// [TopicModel] represents a coding topic within a learning path.
class TopicModel {
  final String id;
  final String title;
  final String description;
  final Difficulty difficulty;
  final bool isCompleted;
  final int? assignedWeek;
  final List<ResourceLink> resources;

  TopicModel({
    required this.id,
    required this.title,
    this.description = '',
    required this.difficulty,
    this.isCompleted = false,
    this.assignedWeek,
    this.resources = const [],
  });

  TopicModel copyWith({
    String? id,
    String? title,
    String? description,
    Difficulty? difficulty,
    bool? isCompleted,
    int? assignedWeek,
    List<ResourceLink>? resources,
  }) {
    return TopicModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      isCompleted: isCompleted ?? this.isCompleted,
      assignedWeek: assignedWeek ?? this.assignedWeek,
      resources: resources ?? this.resources,
    );
  }
}
