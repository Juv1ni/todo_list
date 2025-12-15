import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';
import '../widgets/task_tile.dart';
import '../widgets/empty_state.dart';
import '../core/app_routes.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final controller = TaskController();

  @override
  void initState() {
    super.initState();
    controller.load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Tarefas')),
          floatingActionButton: FloatingActionButton(
            onPressed: () async {
              final added = await Navigator.pushNamed(context, AppRoutes.add);
              if (added == true) controller.load();
            },
            child: const Icon(Icons.add),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: controller.loading
                ? const Center(child: CircularProgressIndicator())
                : controller.items.isEmpty
                ? const EmptyState()
                : ListView.separated(
                    itemCount: controller.items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, i) {
                      final t = controller.items[i];
                      return TaskTile(
                        task: t,
                        onToggle: () => controller.toggle(t),
                        onDelete: () => controller.remove(t.id!),
                      );
                    },
                  ),
          ),
        );
      },
    );
  }
}
