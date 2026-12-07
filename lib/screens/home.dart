import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:not/cubit/add_not/task_cubit.dart';
import 'package:not/cubit/add_not/task_state.dart';
import 'package:not/functions/delete_show.dart';
import 'package:not/functions/function_to_home.dart';
import 'package:not/models/task_model.dart';
import 'package:not/widgets/add_task_button.dart';
import 'package:not/widgets/empty_tasks_state.dart';
import 'package:not/widgets/splash_logo.dart';
import 'package:not/widgets/splash_title.dart';
import 'package:not/widgets/task_card.dart';
import 'package:not/widgets/task_filter_bar.dart';
import 'package:not/widgets/task_summary_card.dart';
import 'package:not/widgets/task_search_field.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedFilter = 0;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        final tasks = state.tasks;
        final visibleTasks = filterTasks(
          tasks,
          _selectedFilter,
          searchQuery: _searchQuery,
        );
        final completedCount = completedTasks(tasks);
        final progress = taskProgress(tasks);

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SplashTitle(title: 'My Task'),
                SplashLogo(size: 40),
              ],
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              children: [
                TaskSummaryCard(
                  completedCount: completedCount,
                  totalCount: tasks.length,
                  progress: progress,
                ),
                const SizedBox(height: 16),
                TaskSearchField(
                  onChanged: (query) => setState(() => _searchQuery = query),
                ),
                const SizedBox(height: 16),
                TaskFilterBar(
                  selectedFilter: _selectedFilter,
                  onFilterChanged: (filter) {
                    setState(() => _selectedFilter = filter);
                  },
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: _buildTaskList(
                    visibleTasks,
                    hasTasks: tasks.isNotEmpty,
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: AddTaskButton(onPressed: () => addTask(context)),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTaskList(List<TaskModel> tasks, {required bool hasTasks}) {
    if (tasks.isEmpty && !hasTasks) {
      return EmptyTasksState(onAddTask: () => addTask(context));
    }

    if (tasks.isEmpty) {
      return const Center(
        child: Text(
          'No matching tasks',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) => _buildTaskCard(tasks[index]),
    );
  }

  Widget _buildTaskCard(TaskModel task) {
    return TaskCard(
      task: task,
      onToggle: () => context.read<TaskCubit>().toggleTask(task.id),
      onDelete: () => _confirmDelete(task),
    );
  }

  Future<void> _confirmDelete(TaskModel task) async {
    final confirmed = await showDeleteTaskDialog(context, task.title);
    if (confirmed == true && mounted) {
      context.read<TaskCubit>().deleteTask(task.id);
    }
  }
}
