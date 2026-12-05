class Task {
  String todo;
  DateTime timestamp;
  bool done;

  Task({
    required this.todo,
    required this.timestamp,
    required this.done,
  });

  // Converts a Task object into a Map for Hive storage
  Map<String, dynamic> toMap() {
    return {
      'todo': todo,
      'timestamp': timestamp,
      'done': done,
    };
  }

  // Creates a Task object from a Hive Map
  factory Task.fromMap(Map<dynamic, dynamic> task) {
    return Task(
      todo: task['todo'],
      timestamp: task['timestamp'],
      done: task['done'],
    );
  }
}