import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';

class RoleSelector extends StatelessWidget {
  final String selectedRole;
  final void Function(String) onRoleChanged;

  const RoleSelector({
    Key? key,
    required this.selectedRole,
    required this.onRoleChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select Role',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _RoleCard(
                role: AppConstants.studentRole,
                title: 'Student',
                icon: Icons.school,
                color: AppTheme.studentColor,
                isSelected: selectedRole == AppConstants.studentRole,
                onTap: () => onRoleChanged(AppConstants.studentRole),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _RoleCard(
                role: AppConstants.facultyRole,
                title: 'Faculty',
                icon: Icons.person,
                color: AppTheme.facultyColor,
                isSelected: selectedRole == AppConstants.facultyRole,
                onTap: () => onRoleChanged(AppConstants.facultyRole),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _RoleCard(
                role: AppConstants.adminRole,
                title: 'Admin',
                icon: Icons.admin_panel_settings,
                color: AppTheme.adminColor,
                isSelected: selectedRole == AppConstants.adminRole,
                onTap: () => onRoleChanged(AppConstants.adminRole),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String role;
  final String title;
  final IconData icon;
  final Color color;
  final bool isSelected;
  final void Function() onTap;

  const _RoleCard({
    required this.role,
    required this.title,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.grey[50],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 32,
              color: isSelected ? color : Colors.grey[600],
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: isSelected ? color : Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
