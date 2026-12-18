enum TaskPriority { low, medium, high }

const List<String> kSubjects = [
  'Data Structures',
  'DBMS',
  'Machine Learning',
  'Internship',
  'Other',
];

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.subject,
    required this.due,
    required this.priority,
    this.done = false,
    this.notes = '',
  });

  final String id;
  final String title;
  final String subject;
  final DateTime due;
  final TaskPriority priority;
  final bool done;
  final String notes;

  TaskItem copyWith({
    String? title,
    String? subject,
    DateTime? due,
    TaskPriority? priority,
    bool? done,
    String? notes,
  }) {
    return TaskItem(
      id: id,
      title: title ?? this.title,
      subject: subject ?? this.subject,
      due: due ?? this.due,
      priority: priority ?? this.priority,
      done: done ?? this.done,
      notes: notes ?? this.notes,
    );
  }
}
