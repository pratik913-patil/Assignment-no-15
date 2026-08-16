import 'package:flutter/material.dart';

class StatusMessage extends StatelessWidget {
  final int completedTasks;

  const StatusMessage({
    super.key,
    required this.completedTasks,
  });

  @override
  Widget build(BuildContext context) {
    String message;
    IconData icon;

    if (completedTasks == 0) {
      message = 'No tasks completed';
      icon = Icons.flag_outlined;
    } else if (completedTasks <= 4) {
      message = 'Good Start!';
      icon = Icons.thumb_up_alt_outlined;
    } else {
      message = 'Excellent!';
      icon = Icons.emoji_events_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFEADDFF),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: const Color(0xFF6750A4),
            size: 21,
          ),
          const SizedBox(width: 8),
          Text(
            message,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4F378B),
            ),
          ),
        ],
      ),
    );
  }
}
