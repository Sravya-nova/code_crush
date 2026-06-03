import 'models/topic_model.dart';

final pythonTopics = [
  TopicModel(
    id: 'py1',
    title: 'Variables & Data Types',
    description: 'Learn about integers, strings, lists, and dictionaries in Python.',
    difficulty: Difficulty.beginner,
    resources: [
      ResourceLink(title: 'Python Docs: Data Types', url: 'https://docs.python.org/3/library/stdtypes.html'),
      ResourceLink(title: 'W3Schools: Python Variables', url: 'https://www.w3schools.com/python/python_variables.asp'),
    ],
  ),
  TopicModel(
    id: 'py2',
    title: 'Control Flow',
    description: 'Master if-statements, for-loops, and while-loops.',
    difficulty: Difficulty.beginner,
    resources: [
      ResourceLink(title: 'Python Docs: Control Flow', url: 'https://docs.python.org/3/tutorial/controlflow.html'),
    ],
  ),
  TopicModel(
    id: 'py3',
    title: 'Functions',
    description: 'Learn how to write reusable blocks of code.',
    difficulty: Difficulty.intermediate,
    resources: [
      ResourceLink(title: 'Real Python: Defining Functions', url: 'https://realpython.com/defining-your-own-python-function/'),
    ],
  ),
];

final dartTopics = [
  TopicModel(
    id: 'dart1',
    title: 'Introduction to Dart',
    description: 'Foundations of Dart language and syntax.',
    difficulty: Difficulty.beginner,
    resources: [
      ResourceLink(title: 'Dart Dev: Language Tour', url: 'https://dart.dev/guides/language/language-tour'),
    ],
  ),
  TopicModel(
    id: 'dart2',
    title: 'Asynchronous Programming',
    description: 'Understand Futures, async, and await.',
    difficulty: Difficulty.advanced,
    resources: [
      ResourceLink(title: 'Dart Dev: Asynchrony', url: 'https://dart.dev/codelabs/async-await'),
    ],
  ),
];

final jsTopics = [
  TopicModel(
    id: 'js1',
    title: 'ES6+ Features',
    description: 'Arrow functions, destructuring, and template literals.',
    difficulty: Difficulty.intermediate,
    resources: [
      ResourceLink(title: 'MDN: JavaScript Guide', url: 'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Guide'),
    ],
  ),
];

final kotlinTopics = [
  TopicModel(
    id: 'kt1',
    title: 'Kotlin Coroutines',
    description: 'Mastering asynchronous code in Kotlin.',
    difficulty: Difficulty.advanced,
    resources: [
      ResourceLink(title: 'Kotlin Docs: Coroutines', url: 'https://kotlinlang.org/docs/coroutines-overview.html'),
    ],
  ),
];

final Map<String, List<TopicModel>> allLanguagesData = {
  'Python': pythonTopics,
  'Dart': dartTopics,
  'JavaScript': jsTopics,
  'Kotlin': kotlinTopics,
};
