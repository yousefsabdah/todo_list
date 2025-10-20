import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final String title;
  final int icon;
  final String color;
  final List<Map<String, dynamic>>? todos;

  const Task({
    required this.title,
    required this.color,
    required this.icon,
    this.todos,
  });

  /// ✅ Corrected spelling and improved typing
  Task copyWith ({
    String? title,
    int? icon,
    String? color,
    List<Map<String, dynamic>>? todos,
  }) {
    return Task(
      title: title ?? this.title,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      todos: todos ?? this.todos,
    );
  }

  /// ✅ Safe deserialization
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      title: json['title'],
      icon: json['icon'],
      color: json['color'],
      todos: json['todos'] != null
          ? List<Map<String, dynamic>>.from(json['todos'])
          : [],
    );
  }

  /// ✅ Correct serialization
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'icon': icon,
      'color': color,
      'todos': todos ?? [],
    };
  }

  @override
  List<Object?> get props => [title, icon, color];
}
