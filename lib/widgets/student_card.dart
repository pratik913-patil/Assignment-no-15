import 'package:flutter/material.dart';

class StudentCard extends StatelessWidget {
  final int completedTasks;

  const StudentCard({
    super.key,
    required this.completedTasks,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(255, 124, 97, 198),
            Color.fromARGB(255, 213, 190, 247),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 58,
                width: 58,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.75),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_rounded,
                  size: 32,
                  color: Color(0xFF4F378B),
                ),
              ),
              const SizedBox(width: 15),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pratik Aher',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF25232A),
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Flutter Development',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF403A47),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  '$completedTasks',
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF25232A),
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  'Completed Tasks',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF403A47),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
