import 'new_task.dart';
import 'package:flutter/material.dart';
import 'task.dart';

void main() {
  runApp(const SimpleTaskApp());
}

class SimpleTaskApp extends StatelessWidget {
  const SimpleTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SimpleTask',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC2185B),
        ),
        scaffoldBackgroundColor: const Color(0xFFFFF5F8),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFC2185B),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        floatingActionButtonTheme:
            const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFC2185B),
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Tasks are stored in memory only.
  final List<Task> tasks = [];

	// Navigate to the New Task screen and receive the task.
Future<void> addTask() async {
  final Task? task = await Navigator.push<Task>(
    context,
    MaterialPageRoute(
      builder: (context) => const NewTaskPage(),
    ),
  );

  if (task != null && mounted) {
    setState(() {
      tasks.add(task);
    });
  }
}

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  // Display an image when the task list is empty.
  Widget buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images.jpeg',
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'No tasks here.',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFFC2185B),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap + to create your first task.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

// Confirm before deleting a task.
Future<void> deleteTask(Task task) async {
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text('Delete Task'),
        content: Text(
          'Are you sure you want to delete "${task.title}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFC2185B),
              foregroundColor: Colors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      );
    },
  );

  if (confirmed == true && mounted) {
    setState(() {
      tasks.remove(task);
    });
  }
}

  // Display each task using its selected colour.
  Widget buildTaskList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];

        return Card(
          color: task.color,
          elevation: 0,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListTile(
  		onLongPress: () => deleteTask(task),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 12,
            ),
            leading: const Icon(
              Icons.assignment_outlined,
              color: Color(0xFFC2185B),
            ),
            title: Text(
              task.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Deadline: ${formatDate(task.deadline)}',
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SimpleTask',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: tasks.isEmpty
          ? buildEmptyState()
          : buildTaskList(),
      floatingActionButton: FloatingActionButton(
        onPressed: addTask,
        tooltip: 'New Task',
        child: const Icon(Icons.add),
      ),
    );
  }
}