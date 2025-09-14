import 'package:flutter/material.dart';

class StudentTaskItem extends StatelessWidget {
  final String title;
  final String course;
  final DateTime dueDate;
  final bool isCompleted;
  final VoidCallback onTap;

  const StudentTaskItem({
    Key? key,
    required this.title,
    required this.course,
    required this.dueDate,
    required this.isCompleted,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isOverdue = !isCompleted && DateTime.now().isAfter(dueDate);
    final isDueSoon = !isCompleted && 
        DateTime.now().add(const Duration(days: 1)).isAfter(dueDate);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Status Icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _getStatusColor(context, isCompleted, isOverdue, isDueSoon)
                      .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  _getStatusIcon(isCompleted, isOverdue),
                  color: _getStatusColor(context, isCompleted, isOverdue, isDueSoon),
                  size: 20,
                ),
              ),
              
              const SizedBox(width: 12),
              
              // Task Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        decoration: isCompleted ? TextDecoration.lineThrough : null,
                        color: isCompleted ? Colors.grey[600] : null,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      course,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 14,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatDueDate(dueDate),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: _getStatusColor(context, isCompleted, isOverdue, isDueSoon),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Status Badge
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(context, isCompleted, isOverdue, isDueSoon)
                      .withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getStatusText(isCompleted, isOverdue, isDueSoon),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: _getStatusColor(context, isCompleted, isOverdue, isDueSoon),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(BuildContext context, bool isCompleted, bool isOverdue, bool isDueSoon) {
    if (isCompleted) {
      return Colors.green;
    } else if (isOverdue) {
      return Colors.red;
    } else if (isDueSoon) {
      return Colors.orange;
    } else {
      return Colors.blue;
    }
  }

  IconData _getStatusIcon(bool isCompleted, bool isOverdue) {
    if (isCompleted) {
      return Icons.check_circle;
    } else if (isOverdue) {
      return Icons.warning;
    } else {
      return Icons.assignment;
    }
  }

  String _getStatusText(bool isCompleted, bool isOverdue, bool isDueSoon) {
    if (isCompleted) {
      return 'Completed';
    } else if (isOverdue) {
      return 'Overdue';
    } else if (isDueSoon) {
      return 'Due Soon';
    } else {
      return 'Pending';
    }
  }

  String _formatDueDate(DateTime dueDate) {
    final now = DateTime.now();
    final difference = dueDate.difference(now).inDays;
    
    if (difference == 0) {
      return 'Due today';
    } else if (difference == 1) {
      return 'Due tomorrow';
    } else if (difference > 1) {
      return 'Due in $difference days';
    } else {
      return 'Due ${-difference} days ago';
    }
  }
}




