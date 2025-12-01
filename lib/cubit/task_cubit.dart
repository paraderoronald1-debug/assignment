import 'package:bloc/bloc.dart';
import '../models/task.dart';
import '../repository/task_repository.dart';
import 'package:uuid/uuid.dart';

class TaskCubit extends Cubit<List<Task>> {
  final TaskRepository repository;

  TaskCubit(this.repository) : super([]) {
    loadTasks();
  }

  void loadTasks() async {
    final tasks = await repository.loadTasks();
    emit(tasks);
  }

  void addTask(String title) {
    final newTask = Task(id: const Uuid().v4(), title: title);
    final updated = [...state, newTask];
    repository.saveTasks(updated);
    emit(updated);
  }

  void toggleComplete(String id) {
    final updated = state.map((task) {
      if (task.id == id) task.isCompleted = !task.isCompleted;
      return task;
    }).toList();
    repository.saveTasks(updated);
    emit(updated);
  }

  void deleteTask(String id) {
    final updated = state.where((task) => task.id != id).toList();
    repository.saveTasks(updated);
    emit(updated);
  }
}
