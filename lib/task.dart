import 'package:flutter/material.dart';

// Represents a task stored in the application's state.
class Task {
  final String title;
  final String description;
  final DateTime deadline;
  final Color color;

  const Task({
    required this.title,
    required this.description,
    required this.deadline,
    required this.color,
  });
}