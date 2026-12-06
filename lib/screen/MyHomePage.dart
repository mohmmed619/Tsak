import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:not/core/colors/app_colors.dart';
import 'package:not/cubit/task_cubit.dart';
import 'package:not/cubit/task_state.dart';
import 'package:not/model/task_model.dart';
import 'package:not/widgets/TaskDialog.dart';
import 'package:not/widgets/add_task_button.dart';
import 'package:not/widgets/task_app_bar.dart';
import 'package:not/widgets/task_card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Future<void> add() => _showTaskDialog();

  Future<void> update(TaskModel task) => _showTaskDialog(task: task);

  Future<void> _showTaskDialog({TaskModel? task}) async {
    final cubit = context.read<TaskCubit>();
    await showDialog<void>(
      context: context,
      builder: (_) => TaskDialog(
        task: task,
        onSubmit: (title) {
          if (task == null) {
            cubit.addTask(title);
          } else {
            cubit.updateTask(task.id, title);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const TaskAppBar(),
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          return ListView.builder(
            itemCount: state.tasks.length,
            itemBuilder: (context, index) {
              final task = state.tasks[index];
              return InkWell(
                onTap: () => update(task),
                child: TaskCard(
                  title: task.title,
                  date: task.date,
                  isCompleted: task.isCompleted,
                  onCompletedChanged: (value) {
                    if (value != null) {
                      context.read<TaskCubit>().toggleTask(task.id);
                    }
                  },
                  onDelete: () => context.read<TaskCubit>().deleteTask(task.id),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: AddTaskButton(onPressed: add),
    );
  }
}
