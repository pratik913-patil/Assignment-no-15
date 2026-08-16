import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/student_bloc.dart';
import '../bloc/student_event.dart';
import '../bloc/student_state.dart';
import '../widgets/status_message.dart';
import '../widgets/student_card.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  static const Color primary = Color(0xFF6750A4);
  static const Color background = Color(0xFFFAF7FC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: Colors.deepPurple.shade100,
        elevation: 0,
        centerTitle: true,
        toolbarHeight: 64,
        title: const Text(
          'Student Dashboard',
          style: TextStyle(
            color: Color(0xFF25232A),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: BlocBuilder<StudentBloc, StudentState>(
        builder: (context, state) {
          final completedTasks = state.completedTasks;

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1E9FC),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome back, Pratik!',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF3D3155),
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          "Let's complete your tasks for today.",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6F6B75),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  StudentCard(completedTasks: completedTasks),
                  const SizedBox(height: 22),
                  const Text(
                    'Task Counter',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF25232A),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFE2DFE6),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Text(
                          'Completed Tasks',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF6F6B75),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$completedTasks',
                          style: const TextStyle(
                            fontSize: 46,
                            fontWeight: FontWeight.w800,
                            color: primary,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: () {
                                  context
                                      .read<StudentBloc>()
                                      .add(const AddTask());
                                },
                                icon: const Icon(Icons.add_rounded),
                                label: const Text('Add Task'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: primary,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 13,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: completedTasks > 0
                                    ? () {
                                        context
                                            .read<StudentBloc>()
                                            .add(const RemoveTask());
                                      }
                                    : null,
                                icon: const Icon(Icons.remove_rounded),
                                label: const Text('Remove Task'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: primary,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 13,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: StatusMessage(
                      completedTasks: completedTasks,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Center(
                    child: TextButton.icon(
                      onPressed: completedTasks > 0
                          ? () {
                              context
                                  .read<StudentBloc>()
                                  .add(const ResetTasks());
                            }
                          : null,
                      icon: const Icon(
                        Icons.refresh_rounded,
                        size: 18,
                      ),
                      label: const Text('Reset Tasks'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
