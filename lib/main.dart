import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'repository/task_repository.dart';
import 'cubit/task_cubit.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = TaskRepository();

    return BlocProvider(
      create: (_) => TaskCubit(repository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Taskio',
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFF0D1117),
          primaryColor: const Color(0xFF4ADEDE),
          colorScheme: ColorScheme.fromSwatch().copyWith(
            secondary: const Color(0xFF4ADEDE),
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            elevation: 10,
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.white),
            bodyMedium: TextStyle(color: Colors.white70),
          ),
        ),
        home: const HomePage(),
      ),
    );
  }
}
