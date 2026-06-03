import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_strings.dart';
import '../models/visit_model.dart';

class VisitInfoRowWidget extends StatelessWidget {
  final VisitModel visit;
  const VisitInfoRowWidget({super.key, required this.visit});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          _item(Icons.calendar_today, AppStrings.visitDate, visit.visitDate, AppColors.primary),
          _divider(),
          _item(Icons.person_outline, AppStrings.capturedBy, visit.capturedBy, AppColors.textPrimary),
          _divider(),
          _item(Icons.construction, AppStrings.workStage, visit.workStage, AppColors.purple),
          _divider(),
          _item(Icons.home_outlined, AppStrings.areaRoom, visit.areaRoom, AppColors.textPrimary),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String label, String value, Color iconColor) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 9, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Row(children: [
            Icon(icon, size: 13, color: iconColor),
            const SizedBox(width: 3),
            Flexible(child: Text(value, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textPrimary), overflow: TextOverflow.ellipsis)),
          ]),
        ],
      ),
    );
  }

  Widget _divider() => Container(height: 30, width: 1, color: AppColors.border, margin: const EdgeInsets.symmetric(horizontal: 4));
}