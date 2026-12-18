import 'package:flutter/foundation.dart';

import '../models/task_item.dart';
import '../utils/date_format.dart';

enum TaskFilter { all, pending, done }

/// App-wide task state. Screens listen to it with ListenableBuilder and
/// rebuild automatically whenever tasks, the filter or the search change.
class TaskController extends ChangeNotifier {
  TaskController._() {
    _tasks.addAll(_seed());
  }

  static final TaskController instance = TaskController._();

  final List<TaskItem> _tasks = [];
  TaskFilter _filter = TaskFilter.all;
  String _query = '';
  int _nextId = 100;

  static List<TaskItem> _seed() {
    final now = DateTime.now();
    DateTime at(int days, int hour) =>
        DateTime(now.year, now.month, now.day + days, hour);
    return [
      TaskItem(
        id: '1',
        title: 'Data Structures assignment',
        subject: 'Data Structures',
        due: at(0, 18),
        priority: TaskPriority.high,
        notes: 'Implement a stack and a queue using linked lists.',
      ),
      TaskItem(
        id: '2',
        title: 'Internship T3 submission',
        subject: 'Internship',
        due: at(1, 10),
        priority: TaskPriority.high,
        notes: 'Push code to GitHub, add screenshots to Drive, post on LinkedIn.',
      ),
      TaskItem(
        id: '3',
        title: 'Revise DBMS unit 3',
        subject: 'DBMS',
        due: at(3, 17),
        priority: TaskPriority.medium,
        notes: 'Normalization and transaction management.',
      ),
      TaskItem(
        id: '4',
        title: 'Read ML paper summary',
        subject: 'Machine Learning',
        due: at(7, 20),
        priority: TaskPriority.low,
      ),
    ];
  }

  // ----- read -----
  TaskFilter get filter => _filter;
  String get query => _query;
  List<TaskItem> get all => List.unmodifiable(_tasks);
  int get total => _tasks.length;
  int get completedCount => _tasks.where((t) => t.done).length;
  int get pendingCount => total - completedCount;
  double get completionRate => total == 0 ? 0 : completedCount / total;

  int get dueTodayCount {
    final now = DateTime.now();
    return _tasks.where((t) => !t.done && isSameDay(t.due, now)).length;
  }

  List<TaskItem> get visible {
    final q = _query.trim().toLowerCase();
    final list = _tasks.where((t) {
      final matchesFilter = _filter == TaskFilter.all ||
          (_filter == TaskFilter.pending && !t.done) ||
          (_filter == TaskFilter.done && t.done);
      final matchesQuery = q.isEmpty ||
          t.title.toLowerCase().contains(q) ||
          t.subject.toLowerCase().contains(q);
      return matchesFilter && matchesQuery;
    }).toList();
    list.sort((a, b) => a.due.compareTo(b.due));
    return list;
  }

  List<TaskItem> get upcoming {
    final pending = _tasks.where((t) => !t.done).toList();
    pending.sort((a, b) => a.due.compareTo(b.due));
    return pending.take(3).toList();
  }

  TaskItem? byId(String id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  // ----- write -----
  void setFilter(TaskFilter value) {
    _filter = value;
    notifyListeners();
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  TaskItem add({
    required String title,
    required String subject,
    required DateTime due,
    required TaskPriority priority,
    String notes = '',
  }) {
    final task = TaskItem(
      id: '${_nextId++}',
      title: title,
      subject: subject,
      due: due,
      priority: priority,
      notes: notes,
    );
    _tasks.add(task);
    notifyListeners();
    return task;
  }

  void update(TaskItem task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return;
    _tasks[index] = task;
    notifyListeners();
  }

  void toggleDone(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(done: !_tasks[index].done);
    notifyListeners();
  }

  void remove(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void restore(TaskItem task) {
    if (_tasks.any((t) => t.id == task.id)) return;
    _tasks.add(task);
    notifyListeners();
  }
}
