import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/task_cubit.dart';
import '../widgets/task_item.dart';
import 'add_task_page.dart';
import '../models/task.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TaskCubit>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('CyberTasks'),
        backgroundColor: Colors.transparent,
      ),
      body: BlocBuilder<TaskCubit, List<Task>>(builder: (context, tasks) {
        if (tasks.isEmpty) {
          return const Center(
            child: Text(
              'No tasks yet.',
              style: TextStyle(
                  color: Colors.white54,
                  fontSize: 18,
                  fontWeight: FontWeight.w400),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.only(top: 16),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return TaskItem(
              task: task,
              onToggle: () => cubit.toggleComplete(task.id),
              onDelete: () {
                final deletedTask = task;
                cubit.deleteTask(task.id);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('Task deleted'),
                    action: SnackBarAction(
                      label: 'Undo',
                      onPressed: () => cubit.addTask(deletedTask.title),
                    ),
                  ),
                );
              },
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context, MaterialPageRoute(builder: (_) => const AddTaskPage()));
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.cyanAccent.shade400,
        child: Icon(Icons.add, size: 32),
      ),
    );
  }
}
