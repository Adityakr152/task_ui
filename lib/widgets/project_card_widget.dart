import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../models/project_model.dart';

class ProjectCardWidget extends StatelessWidget {
  final ProjectModel project;
  const ProjectCardWidget({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.purpleLight, borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.apartment, color: AppColors.purple, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(project.name, style: AppTextStyles.subHeading),
                const SizedBox(height: 4),
                Row(children: [
                  Text('Project ID: ${project.projectId}', style: AppTextStyles.labelBlue),
                  const SizedBox(width: 4),
                  const Icon(Icons.copy, size: 14, color: AppColors.primary),
                ]),
                const SizedBox(height: 2),
                Text('Site Address: ${project.siteAddress}', style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.green, width: 1),
            ),
            child: Row(children: [
              Text(project.status, style: const TextStyle(fontSize: 11, color: AppColors.green, fontWeight: FontWeight.w600)),
              const SizedBox(width: 2),
              const Icon(Icons.keyboard_arrow_down, size: 14, color: AppColors.green),
            ]),
          ),
        ],
      ),
    );
  }
}